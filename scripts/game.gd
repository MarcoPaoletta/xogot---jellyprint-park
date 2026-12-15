extends Node3D

const BOARDS = [
 [
  "..YY..",
  ".YYYY.",
  "YYYYYY",
  "YYYYYY",
  ".YYYY.",
  "..YY.."
 ],
 [
  "...BB..",
  "..BBBB.",
  "BYYBYYB",
  "BBYYYYY",
  "BYYBYYB",
  "..BBBB.",
  "...BB.."
 ],
 [
  "...RR...",
  "..RRRR..",
  ".RROORR.",
  ".RROORR.",
  "..RRRR..",
  ".G.GG.G.",
  "..GGGG..",
  "...GG..."
 ],
 [
  ".PP...PP.",
  "PRRP.PRRP",
  "PRRRPRRRP",
  "PRRRRRRRP",
  ".PRRRRRP.",
  "..PRRRP..",
  "...PRP...",
  "....P....",
  "........."
 ],
 [
  "O........O",
  "OO......OO",
  "OPO....OPO",
  "OOOOOOOOOO",
  "OYYOOOOYYO",
  "OYPYYYYPYO",
  ".OYYYYYYO.",
  "..OOPPOO..",
  "...OYYO...",
  "....OO...."
 ]
]
const NAMES = ["Sun","Fish","Flower","Heart","Fox"]
const PRIZES = ["Swings","Slide","Seesaw","Ladder","Carousel"]
const LIMITS = [[38,58],[50,76],[60,90],[82,110],[123,165]]
const PALETTE = ["fff0dc","ff3555","ffcf13","1da8ff","ff7928","77cf31","ab58ef"]
const INKS = ["Dry","Red","Yellow","Blue","Orange","Green","Purple"]
const BASE = Vector3(0,9.5,8.92)
const SAVE = "user://postcards.cfg"
var mode = "title"
var back = "title"
var level = 0
var n = 6
var park
var grid
var hero
var wells = []
var target = []
var painted = []
var paints = []
const IDLE_END = 1.35
const CAPACITY = 5
var skin: StandardMaterial3D
var fade: Tween
var best = [0,0,0,0,0]
var total = 0
var done = 0
var hops = 0
var ink = 0
var left = 0
var previous = 0
var cell = Vector2i.ZERO
var origin = Vector3.ZERO
var destination = Vector3.ZERO
var dip = 0
var motion = 0.0
var duration = 0.0
var elapsed = 0.0
var splash = 2.0
var reveal = 0.0
var stars = 0
var choice = 0
var muted = true
var press = Vector2.ZERO
var finger = -2
var pending = ""
var tip = ""
var tip_time = 0.0
var guides = true
var detail
var party
var ride_scale = [1.15,1.15,.73,.87,1.0]
var fresh = false
var reveal_from = Vector3.ZERO
@onready var camera = $CameraRig/Lens
@onready var hud = $HUD

func _ready():
	# Compatibility combines direct light and ambient fill in sRGB.
	# Keep the white jelly and cream tiles below clipping on WebGL.
	if RenderingServer.get_current_rendering_method()=="gl_compatibility":
		$Sunshine.light_energy=.28
		$Afternoon.environment.ambient_light_energy=.24
		$Afternoon.environment.adjustment_enabled=false
	var cfg = ConfigFile.new()
	if cfg.load(SAVE)==OK:
		for i in 5: best[i]=clampi(int(cfg.get_value("stars",NAMES[i],0)),0,3)
	AudioServer.set_bus_mute(0,true)
	$Waltz.play()
	for c in PALETTE:
		var paint = $Sun/Grid/T0_0/Porcelain.material_override.duplicate()
		paint.albedo_color = Color(c)
		paint.roughness = .37
		paints.append(paint)
	skin = $Sun/Park/Jelly/Body.material_override.duplicate()
	for i in 5:
		setup(i)
	setup(0)
	menu("title")

func menu(state):
	mode=state
	choice=0
	pending=""
	finger=-2
	hud.queue_redraw()

func setup(index):
	level=index
	for id in NAMES: get_node(id).visible=id==NAMES[level]
	var scene=get_node(NAMES[level])
	park=scene.get_node("Park")
	detail=scene.get_node("Detail")
	detail.visible=false
	party=park.get_node("Confetti")
	party.visible=false
	$Sunshine.light_color=Color(["fff1da","e4faff","ffebdf","ffdcdc","ffe5be"][level])
	$Afternoon.environment.ambient_light_color=Color(["fff5ff","dffaff","fff4dc","ffe3ff","ffeede"][level])
	grid=scene.get_node("Grid")
	hero=park.get_node("Jelly")
	for part in hero.get_children():
		if part.name=="Body" or part.name.begins_with("Foot") or part.name.begins_with("Flipper"):
			part.material_override=skin
	for art in park.get_node("Poster/Accents").get_children():
		art.visible=art.scene_file_path==detail.scene_file_path
	wells=[park.get_node("Red"),park.get_node("Yellow"),park.get_node("Blue")]
	for i in 3:
		for part in wells[i].get_children():
			if part.name.begins_with("Paint") or part.name.begins_with("Bubble") or part.name=="Pool":
				part.material_override=paints[i+1]
	for i in 5:
		var ride=park.get_node(PRIZES[i])
		ride.visible=best[i]>0 or i<2
		ride.scale=Vector3.ONE*ride_scale[i]*(.72 if best[i]==0 else 1.0)
	for pet in park.get_node("Crowd").get_children():
		pet.rotation.x=-.28
		var player=pet.get_node("AnimationPlayer")
		player.play("clip")
		player.pause()
		player.seek(pet.get_index()*.18,true)
	n=6+level
	target.clear()
	painted.clear()
	total=0
	done=0
	hops=0
	previous=0
	ink=0
	left=0
	duration=0
	reveal=0
	splash=2
	tip_time=0
	cell=Vector2i(n/2,n-1)
	camera.position=BASE
	camera.rotation_degrees.x=-45.75
	hero.position=point(cell)
	hero.rotation.x=-.47
	hero.rotation.y=0
	hero.visible=true
	park.get_node("Splash").visible=false
	for i in 100:
		var px=park.get_node("Poster").get_child(4+i)
		px.visible=i<n*n
		if not px.visible:continue
		var row=i/n
		var col=i%n
		var goal=".RYBOGP".find(BOARDS[level][row][col])
		target.append(goal)
		painted.append(0)
		if goal:total+=1
		px.position=Vector3((col-(n-1)*.5)*1.66/n,1.55+((n-1)*.5-row)*1.66/n,.14)
		px.scale=Vector3.ONE*10.5/n
		px.material_override=paints[goal]
		var tile=grid.get_child(i)
		tile.get_node("Porcelain").material_override=paints[0]
		tile.get_node("Guide").material_override=paints[goal]
		tile.get_node("Guide").visible=goal!=0 and guides
		tile.position.y=0
	color_hero(true)
	menu("play")

func point(c):
	return Vector3((c.x+.5)*8/n-4,0,(c.y+.5)*8/n-4)

func ink_tint() -> Color:
	# Keep a recognizable trace of the hue on the last stamp.
	return Color.WHITE.lerp(Color(PALETTE[ink]),pow(float(left)/CAPACITY,.75))

func color_hero(immediate=false):
	if fade:fade.kill()
	if immediate:
		skin.albedo_color=ink_tint()
	else:
		fade=create_tween()
		fade.tween_property(skin,"albedo_color",ink_tint(),.15).set_trans(Tween.TRANS_SINE)

func note(message):
	tip=message
	tip_time=1.6
	hud.queue_redraw()

func hop(step,fountain=0):
	var next=cell+step
	if not Rect2i(0,0,n,n).has_point(next):return
	hops+=1
	origin=point(cell)
	cell=next
	dip=fountain
	destination=point(cell)
	if dip:destination=wells[dip-1].position+Vector3.UP*1.13
	motion=0
	duration=.58 if dip else .26
	hud.queue_redraw()

func stamp():
	var idx=cell.y*n+cell.x
	if left==0:
		note("Pick a fountain")
		return
	var goal=target[idx]
	if not goal or painted[idx]==goal or painted[idx]==ink:
		return
	painted[idx]=ink
	var tile=grid.get_child(idx)
	tile.get_node("Porcelain").material_override=paints[ink]
	tile.get_node("Guide").visible=goal!=ink
	if goal==ink:
		done+=1
		if float(done)/total>=.55:
			detail.visible=true
			for accent in detail.get_children():
				var col=clampi(floori((accent.position.x+4)*n/8),0,n-1)
				var row=clampi(floori((accent.position.z+4)*n/8),0,n-1)
				accent.visible=painted[row*n+col]==target[row*n+col]
	else:note("Try "+INKS[goal].to_lower()+" here")
	left-=1
	burst(hero.position,ink)
	if left==0:
		ink=0
	color_hero()
	if done==total:finish()

func burst(where,c):
	var fx=park.get_node("Splash")
	fx.position=where
	fx.visible=true
	splash=0
	for drop in fx.get_children():drop.material_override=paints[c]
	$Plop.pitch_scale=.88+c*.065+done*.003
	$Plop.play()

func finish():
	stars=3 if hops<=LIMITS[level][0] else (2 if hops<=LIMITS[level][1] else 1)
	fresh=best[level]==0
	reveal_from=camera.position
	party.visible=true
	best[level]=maxi(best[level],stars)
	var cfg=ConfigFile.new()
	for i in 5:cfg.set_value("stars",NAMES[i],best[i])
	cfg.save(SAVE)
	park.get_node(PRIZES[level]).visible=true
	$Cheers.play()
	menu("reveal")

func animate_hop(dt):
	var old=motion/duration
	motion+=dt
	var t=minf(motion/duration,1)
	var u=clampf((t-.13)/.87,0,1)
	var f=1-absf(2*t-1) if dip else u
	hero.position=origin.lerp(destination,f)+Vector3.UP*(2.4 if dip else .63)*4*f*(1-f)
	hero.rotation.y=lerpf(hero.rotation.y,clampf((destination.x-origin.x)*.33,-.6,.6),.18)
	if dip and old<.5 and t>=.5:
		ink=dip
		if previous and previous!=dip:
			ink={3:4, 4:6, 5:5}[previous+dip]
			previous=0
		else:previous=dip
		left=CAPACITY
		color_hero()
		burst(destination,ink)
		note(INKS[ink]+"  ·  5 drops")
	if t>=1:
		duration=0
		if not dip:
			tip_time=0
			previous=0
			stamp()
		hud.queue_redraw()
	return .16*sin(f*PI)-.22*exp(-pow((t-.12)*15,2))-.21*pow(t,9)

func _process(dt):
	if mode in ["pause","settings"]:return
	elapsed+=dt
	if tip_time>0:
		tip_time-=dt
		if tip_time<=0:hud.queue_redraw()
	var stretch=.037*sin(elapsed*4)
	if duration>0:stretch=animate_hop(dt)
	elif pending!="" and mode=="play":
		var key=pending
		pending=""
		act(key)
	var size_factor=minf(1.19,8.6/n)
	hero.scale=Vector3(1-stretch*.6,1+stretch,1-stretch*.6)*size_factor
	if mode in ["title","select"]:
		hero.position=Vector3(-3.86,.21+.25*absf(sin(elapsed*2.4)),2.58)
		hero.scale*=1.61
		hero.rotation.y=.32
	if mode=="reveal":
		reveal+=dt
		var t=smoothstep(.12,2.1,reveal)
		camera.position=reveal_from.lerp(Vector3(0,13.42,-1.2),t)
		park.get_node(PRIZES[level]).scale=Vector3.ONE*ride_scale[level]*smoothstep(0,.4,reveal)
		for flake in party.get_children():
			var i=flake.get_index()
			var age=fmod(reveal+i*.13,2.25)
			flake.position=Vector3((4.2+sin(i*3.7)*1.45)*(-1 if i%2 else 1),.15+sin(age*PI/2.25)*4.5,-4.5+age*4)
			flake.rotation=Vector3(age*6,i,age*4+i)
		party.visible=reveal<3.2
		camera.rotation_degrees.x=lerpf(-45.75,-89.95,t)
		hero.scale*=maxf(.001,1-t*2)
		if reveal>3.95:menu("results")
	elif mode!="results":
		camera.position=camera.position.lerp(BASE+Vector3(hero.position.x*.085,0,hero.position.z*.08) if not dip or not duration else BASE,1-exp(-dt*4))
	hero.rotation.y=lerpf(hero.rotation.y,0,dt*4)
	for pet in park.get_node("Crowd").get_children():
		var phase=elapsed*4+pet.get_index()*1.37
		pet.position.y=.17+(.56*absf(sin(phase*1.6)) if reveal>0 else 0.0)
		pet.rotation.z=sin(phase)*.07 if reveal>0 else 0.0
		pet.rotation.x=-.28-.68*smoothstep(.1,2.1,reveal)
		var player=pet.get_node("AnimationPlayer")
		# The imported clip starts traveling at 1.4 seconds.
		var cycle=elapsed*.82+pet.get_index()*.39
		player.seek(pingpong(cycle,IDLE_END),true)
	if best[4]:park.get_node("Carousel").rotation.y=elapsed*.71
	if best[2]:park.get_node("Seesaw").rotation.z=.15*sin(elapsed*2.5)
	for well in wells:
		for j in 3:
			well.get_child(well.get_child_count()-1-j).position.y=1.43-.12*j+.094*sin(elapsed*5+j*2)
	if splash<.4:
		splash+=dt
		var fx=park.get_node("Splash")
		var t=minf(1,splash/.4)
		for drop in fx.get_children():
			var a=drop.get_index()*2.4
			drop.position=Vector3(cos(a)*(.31+.56*t),.09+sin(t*PI)*(.22+.24*absf(cos(a*3))),sin(a)*(.31+.56*t))
			drop.scale=Vector3(.14,.24,.14)*(1.001-t)
		fx.visible=t<1

func options():
	match mode:
		"title":return ["Play","Choose park","Settings"]
		"select":return NAMES+["Back"]
		"pause":return ["Resume","Retry","Settings","Home"]
		"settings":return ["Sound   "+("Off" if muted else "On"),"Tile hints   "+("On" if guides else "Off"),"Back"]
		"results":return ["Next park" if level<4 else "All parks","Replay","Home"]
	return []

func toggle_sound():
	muted=not muted
	AudioServer.set_bus_mute(0,muted)
	if not muted:$Plop.play()
	hud.queue_redraw()

func choose():
	match options()[choice]:
		"Play":
			var next=best.find(0)
			setup(maxi(next,0))
		"Choose park","All parks":menu("select")
		"Settings":
			back=mode
			menu("settings")
		"Home":setup(0); menu("title")
		"Resume":menu("play")
		"Retry","Replay":setup(level)
		"Next park":setup(level+1)
		"Back":menu(back if mode=="settings" else "title")
		_:
			if mode=="select":setup(choice)
			elif choice==0:toggle_sound()
			else:
				guides=not guides
				for i in n*n:
					grid.get_child(i).get_node("Guide").visible=target[i]!=painted[i] and (guides or painted[i]!=0)
				hud.queue_redraw()

func act(key):
	if key=="mute":toggle_sound();return
	if mode=="reveal":return
	if key=="pause":
		match mode:
			"play":menu("pause")
			"pause":menu("play")
			"settings":menu(back)
			"select","results":setup(0);menu("title")
		return
	if mode!="play":
		if key=="go":choose();return
		if key in ["up","left","down","right"]:
			choice=posmod(choice+(-1 if key in ["up","left"] else 1),options().size())
			hud.queue_redraw()
		return
	if duration>0:
		pending=key
		return
	match key:
		"up":hop(Vector2i.UP)
		"down":hop(Vector2i.DOWN)
		"left":hop(Vector2i.LEFT)
		"right":hop(Vector2i.RIGHT)
		"go":hop(Vector2i.ZERO)
		"1","2","3":hop(Vector2i.ZERO,int(key))

func pointer(pos,down,id):
	if down:
		if finger!=-2:return
		finger=id
		press=pos
		return
	if finger!=id:return
	finger=-2
	var diff=pos-press
	if mode=="play":
		if diff.length()>35:
			if absf(diff.x)>absf(diff.y):act("right" if diff.x>0 else "left")
			else:act("down" if diff.y>0 else "up")
			return
		if pos.distance_to(Vector2(960,76))<58:act("pause");return
		for i in 3:
			if pos.distance_to(Vector2(790+i*170,986))<78 or pos.distance_to(camera.unproject_position(wells[i].position+Vector3.UP*.65))<81:
				act(str(i+1))
				return
		act("go")
	elif mode!="reveal":
		for i in options().size():
			if hud.button_box(i).has_point(pos):
				choice=i
				choose()
				return

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		var map={KEY_W:"up",KEY_UP:"up",KEY_S:"down",KEY_DOWN:"down",KEY_A:"left",KEY_LEFT:"left",KEY_D:"right",KEY_RIGHT:"right",KEY_1:"1",KEY_2:"2",KEY_3:"3",KEY_ENTER:"go",KEY_SPACE:"go",KEY_ESCAPE:"pause",KEY_P:"pause",KEY_M:"mute"}
		if map.has(event.keycode):act(map[event.keycode])
	elif event is InputEventJoypadButton and event.pressed:
		var map={JOY_BUTTON_DPAD_UP:"up",JOY_BUTTON_DPAD_DOWN:"down",JOY_BUTTON_DPAD_LEFT:"left",JOY_BUTTON_DPAD_RIGHT:"right",JOY_BUTTON_X:"1",JOY_BUTTON_Y:"2",JOY_BUTTON_B:"3",JOY_BUTTON_A:"go",JOY_BUTTON_START:"pause"}
		if map.has(event.button_index):act(map[event.button_index])
	elif event is InputEventScreenTouch and event.device!=-1:
		pointer(event.position,event.pressed,event.index)
	elif event is InputEventMouseButton and event.device!=-1 and event.button_index==MOUSE_BUTTON_LEFT:
		pointer(event.position,event.pressed,-1)
