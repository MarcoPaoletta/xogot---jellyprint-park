extends RefCounted
const ROUTES = ["2SLULU2RURDD2RURUL2ULULD2LDLD", "3SRUR2ULULL3LLD2RR3DRUUU2RRDR3DUUUL3LULDL2DL3L", "23LRUUL1ULULU1RURUR1DRDDD1L12ULUR1RRD23DDDLL23LLLU", "1UUULU1RURUR1DRUUL13LURRR13DDDLD1LLD13RDLLD13LUUL1UULUU1RDRD13RUULU13LLLDD13DRD", "2ULUUU2LDLUU2LD13R12URURR12DLRRU2DRRD12DRUUU12UUULD13D12DLU2DDDDL2LUR13R12DDLDD12LLULU13RR12LLLUL12LUUUR13U12ULUDD12RRD"]
var g
var tree
var failures=0
func check(ok,label):
	if not ok:failures+=1
	print("PASS " if ok else "FAIL ",label)
func tap(c,kind):
	if kind=="key":
		var e=InputEventKey.new()
		e.keycode={"L":KEY_LEFT,"R":KEY_RIGHT,"U":KEY_UP,"D":KEY_DOWN,"S":KEY_SPACE,"1":KEY_1,"2":KEY_2,"3":KEY_3,"P":KEY_ESCAPE,"M":KEY_M}[c]
		for b in [true,false]:
			e.pressed=b
			tree.root.push_input(e,true)
	elif kind=="pad":
		var e=InputEventJoypadButton.new()
		e.button_index={"L":JOY_BUTTON_DPAD_LEFT,"R":JOY_BUTTON_DPAD_RIGHT,"U":JOY_BUTTON_DPAD_UP,"D":JOY_BUTTON_DPAD_DOWN,"S":JOY_BUTTON_A,"1":JOY_BUTTON_X,"2":JOY_BUTTON_Y,"3":JOY_BUTTON_B,"P":JOY_BUTTON_START}[c]
		for b in [true,false]:
			e.pressed=b
			tree.root.push_input(e,true)
	else:
		var p=Vector2(960,580)
		if g.mode!="play":p=g.hud.button_box(g.choice).get_center()
		elif c in ["1","2","3"]:p=Vector2(790+170*(int(c)-1),986)
		elif c=="P":p=Vector2(960,76)
		var end=p+{"L":Vector2.LEFT,"R":Vector2.RIGHT,"U":Vector2.UP,"D":Vector2.DOWN}.get(c,Vector2.ZERO)*145
		for b in [true,false]:
			var e
			if kind=="mouse":
				e=InputEventMouseButton.new()
				e.button_index=MOUSE_BUTTON_LEFT
			else:
				e=InputEventScreenTouch.new()
				e.index=0
			e.position=p if b else end
			e.pressed=b
			tree.root.push_input(e,true)
func send(seq,kind="key"):
	for c in seq:
		tap(c,kind)
		await tree.process_frame
		while g.duration>0 and g.mode=="play":await tree.process_frame
func shot(id):
	await RenderingServer.frame_post_draw
	var im=tree.root.get_texture().get_image()
	var err=im.save_png(ProjectSettings.globalize_path("res://docs/records/evidence/"+id+".png"))
	print("capture ",id," ",im.get_size()," ",err)

func _run():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	var original=g.best.duplicate()
	check(g.mode=="title" and g.skin.albedo_color==Color.WHITE,"white title")
	for level in 5:
		await send("DS"+"D".repeat(level)+"S")
		check(g.mode=="play" and g.level==level and g.skin.albedo_color==Color.WHITE,"white start "+str(level))
		var preview=g.park.get_node("Poster/Accents").get_child(level)
		check(preview.visible and preview.scene_file_path==g.detail.scene_file_path,"easel matches "+str(level))
		await shot("v2-"+g.NAMES[level])
		if level==0:
			await send("1SS")
			check(g.left==4,"repeat wrong color free")
			await send("2SS")
			check(g.left==4 and g.done==1,"correct once and stay sealed")
			await send("1SLLL")
			check(g.left==4 and g.cell.x==0,"sealed and blank travel")
			await send("PDS")
			await send("1")
			var white=g.skin.albedo_color.g
			for step in "SLULU":
				await send(step)
				await tree.create_timer(.21).timeout
				var tint=g.skin.albedo_color
				print(g.left," left ",tint)
				check(tint.g>white,"fading")
				white=tint.g
				if g.left==2:await shot("v2-fading")
			check(g.left==0 and g.ink==0 and g.skin.albedo_color==Color.WHITE,"dry white")
		if level==1:
			await send("3S","touch")
			check(g.left==4 and g.done==1,"blue fish stamp")
		if level==4:
			check(g.detail.get_child_count()==5,"only fox eyes glints and nose")
			await send(ROUTES[4].substr(0,78),"touch")
			await shot("v2-fox-progress")
			var pet=g.park.get_node("Crowd/Corgi/AnimationPlayer")
			var low=2.0
			var high=0.0
			for j in 40:
				await tree.create_timer(.09).timeout
				low=minf(low,pet.current_animation_position)
				high=maxf(high,pet.current_animation_position)
			print("idle range ",low," ",high)
			check(low<.1 and high>1.25 and high<1.4,"idle ping pong")
		await send("PDDDS")
	check(g.best==original,"player records intact")
	print("failures ",failures)
