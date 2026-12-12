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

var frames=PackedFloat64Array()
var last=0
func frame():
	var now=Time.get_ticks_usec()
	if last:frames.append((now-last)*.001)
	last=now
func report():
	var sum=0.0
	var over=0
	var severe=0
	for ms in frames:
		sum+=ms
		if ms>20:over+=1
		if ms>50:severe+=1
	frames.sort()
	var n=frames.size()
	print("N=",n," ms=",sum," Hz=",1000*n/sum," p50=",frames[n>>1]," p95=",frames[int(.95*n)]," p99=",frames[int(.99*n)]," max=",frames[n-1]," >20=",over," >50=",severe)
	print("viewport ",tree.root.get_texture().get_size()," draw ",Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)," prim ",Performance.get_monitor(Performance.RENDER_TOTAL_PRIMITIVES_IN_FRAME))

func qa():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	print(g.mode)
	if g.mode=="title":await send("DSS")
	await send("PDS")
	check(g.hops==0 and g.cell==Vector2i(3,5),"retry")
	await send("D")
	check(g.hops==0,"boundary")
	await send("1S")
	check(g.painted[33]==1 and g.done==0,"wrong red")
	await send("2S")
	check(g.painted[33]==2 and g.done==1,"overprint")
	await send("3S")
	check(g.painted[33]==2 and g.done==1,"seal")
	await send("LLLLL")
	check(g.left==4 and g.cell.x==0,"sealed and blank travel")
	await send("RR")
	check(g.left==4,"repeating wrong ink is free")
	await send("UURR")
	check(g.left==0 and g.ink==0,"empty")
	await send("L")
	check(g.left==0 and g.cell.x==3,"dry travel")
	await send("L")
	for seq in ["12","21","13","31","23","32"]:
		await send(seq)
		check(g.ink=={"12":4,"21":4,"13":6,"31":6,"23":5,"32":5}[seq] and g.left==5,"mix "+seq)
	await send("11")
	check(g.ink==1,"same primary")
	await send("2S2")
	check(g.ink==2,"reset")
	await send("M")
	check(not AudioServer.is_bus_mute(0),"audio on")
	await send("M")
	check(AudioServer.is_bus_mute(0),"audio off")
	await send("PDDSS")
	check(g.mode=="settings" and not g.muted,"pause settings")
	await send("SP")
	check(g.mode=="pause" and g.muted,"back")
	await send("S","pad")
	await send("3R","pad")
	check(g.cell.x==3 and g.ink==5,"controller")
	await send("2L","mouse")
	check(g.cell.x==2 and g.ink==2,"mouse")
	await send("1R","touch")
	check(g.cell.x==3 and g.ink==1,"touch")
	await send("PDDDS")
	check(g.mode=="title","home")
	print("failures ",failures)

func key():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	print("boot ",g.mode,g.best,g.muted)
	check(g.mode=="title" and g.muted,"boot")
	if failures:return
	for kind in ["key"]:
		await send("DS", "key")
		await send("S",kind)
		for i in 5:
			check(g.mode=="play" and g.level==i and g.done==0,"start "+g.NAMES[i])
			if failures:return
			var route=ROUTES[i]
			for j in route.length():
				await send(route[j],kind)
				if kind=="key" and j==int(route.length()*.58):await shot("playing-"+g.NAMES[i])
				if g.mode=="reveal":break
			check(g.mode=="reveal" and g.painted==g.target and g.park.get_node(g.PRIZES[i]).visible,kind+" "+g.NAMES[i]+" hops "+str(g.hops)+" cells "+str(g.done)+" stars "+str(g.stars))
			if failures:
				print(g.mode,g.level,g.hops,g.cell,g.ink,g.left,g.done,g.total)
				return
			while g.reveal<2.72:await tree.process_frame
			if kind=="key":await shot("reveal-"+g.NAMES[i])
			while g.mode=="reveal":await tree.process_frame
			if kind=="key" and i==4:await shot("results")
			await send("S",kind)
		check(g.mode=="select","finish "+kind)
		await send("P","key")
	print("failures ",failures," best ",g.best)

func touch():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	print("boot ",g.mode,g.best,g.muted)
	check(g.mode=="title" and g.muted,"boot")
	if failures:return
	for kind in ["touch"]:
		await send("S",kind)
		for i in 5:
			check(g.mode=="play" and g.level==i and g.done==0,"start "+g.NAMES[i])
			if failures:return
			var route=ROUTES[i]
			for j in route.length():
				await send(route[j],kind)
				if kind=="touch" and j==int(route.length()*.58):await shot("playing-"+g.NAMES[i])
				if g.mode=="reveal":break
			check(g.mode=="reveal" and g.painted==g.target and g.park.get_node(g.PRIZES[i]).visible,kind+" "+g.NAMES[i]+" hops "+str(g.hops)+" cells "+str(g.done)+" stars "+str(g.stars))
			if failures:
				print(g.mode,g.level,g.hops,g.cell,g.ink,g.left,g.done,g.total)
				return
			while g.reveal<2.72:await tree.process_frame
			if kind=="touch":await shot("reveal-"+g.NAMES[i])
			while g.mode=="reveal":await tree.process_frame
			if kind=="touch" and i==4:await shot("results")
			await send("S",kind)
		check(g.mode=="select","finish "+kind)
		await send("P","key")
	print("failures ",failures," best ",g.best)

func controller():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	print("boot ",Time.get_datetime_string_from_system(true)," ",g.mode,g.best,g.muted)
	check(g.mode=="title" and g.muted,"boot")
	if failures:return
	tree.process_frame.connect(frame)
	for kind in ["pad"]:
		await send("DS", kind)
		await send("S",kind)
		for i in 5:
			check(g.mode=="play" and g.level==i and g.done==0,"start "+g.NAMES[i])
			if failures:return
			var route=ROUTES[i]
			for j in route.length():
				await send(route[j],kind)

				if g.mode=="reveal":break
			check(g.mode=="reveal" and g.painted==g.target and g.park.get_node(g.PRIZES[i]).visible,kind+" "+g.NAMES[i]+" hops "+str(g.hops)+" cells "+str(g.done)+" stars "+str(g.stars))
			if failures:
				print(g.mode,g.level,g.hops,g.cell,g.ink,g.left,g.done,g.total)
				return
			while g.reveal<2.72:await tree.process_frame

			while g.mode=="reveal":await tree.process_frame

			await send("S",kind)
		check(g.mode=="select","finish "+kind)
		await send("P",kind)
	tree.process_frame.disconnect(frame)
	report()
	print("end ",Time.get_datetime_string_from_system(true)," failures ",failures," best ",g.best)

func pace():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	print("begin ",Time.get_datetime_string_from_system(true)," ",g.mode)
	if g.mode!="title":return
	await tree.create_timer(.5).timeout
	tree.process_frame.connect(frame)
	await send("DS")
	await send("UU"+"S")
	print("board ",g.level)
	await send(ROUTES[g.level].substr(0,42),"touch")
	tree.process_frame.disconnect(frame)
	report()
	print("end ",Time.get_datetime_string_from_system(true))
	await send("PDDDS")

func extra():
	tree=Engine.get_main_loop()
	g=tree.current_scene
	check(g.mode=="title" and g.best==[3,3,3,3,3],"persisted all parks")
	if failures:return
	await send("M")
	await tree.create_timer(.11).timeout
	print("audio bus peak dB ",AudioServer.get_bus_peak_volume_left_db(0,0))
	check(g.get_node("Waltz").playing and AudioServer.get_bus_peak_volume_left_db(0,0)>-70,"music output")
	await send("MDS")
	await shot("choose")
	await send("S")
	await send("P")
	await shot("paused")
	await send("DD S".replace(" ",""))
	await shot("settings")
	await send("DS")
	check(not g.guides,"disable hints")
	await send("S")
	check(g.guides,"enable hints")
	await send("PP")
	for extra in [10,30]:
		await send("S".repeat(extra))
		await send(ROUTES[0])
		check(g.mode=="reveal" and g.stars==(2 if extra==10 else 1) and g.best[0]==3,"lower score preserves best at "+str(g.hops))
		if g.mode!="reveal":return
		while g.mode=="reveal":await tree.process_frame
		await send("DS")
		check(g.hops==0 and g.done==0 and g.level==0,"replay")
	await send("PDDDS")
	print("failures ",failures)

func _run():
	await qa()
	if failures:return
	await key()
	if failures:return
	await touch()
	if failures:return
	await controller()
