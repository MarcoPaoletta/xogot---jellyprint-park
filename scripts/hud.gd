extends Control

const INK=Color("442e56")
const PAPER=Color("fff8e9")
const LILAC=Color("d7c1ff")
const SHADOW=Color("42204f44")
const CYAN=Color("18aaf6")
const GOLD=Color("ffbf28")
@onready var g=get_parent()
@onready var font=theme.default_font

func pill(box,c,border=4):
	var a=Vector2(box.position.x+box.size.y*.5,box.get_center().y)
	var b=Vector2(box.end.x-box.size.y*.5,a.y)
	if border:
		draw_line(a+Vector2.DOWN*8,b+Vector2.DOWN*8,SHADOW,box.size.y+border*2,true)
		for p in [a,b]:draw_circle(p+Vector2.DOWN*8,box.size.y*.5+border,SHADOW,true,-1,true)
		draw_line(a,b,Color.WHITE,box.size.y+border*2,true)
		for p in [a,b]:draw_circle(p,box.size.y*.5+border,Color.WHITE,true,-1,true)
	draw_line(a,b,c,box.size.y,true)
	for p in [a,b]:draw_circle(p,box.size.y*.5,c,true,-1,true)

func label(txt,x,y,s,c=INK,outline=0):
	var p=Vector2(x-font.get_string_size(txt,HORIZONTAL_ALIGNMENT_LEFT,-1,s).x*.5,y+(font.get_ascent(s)-font.get_descent(s))*.5)
	if outline:
		draw_string_outline(font,p+Vector2.DOWN*7,txt,HORIZONTAL_ALIGNMENT_LEFT,-1,s,outline+1,INK)
		draw_string_outline(font,p,txt,HORIZONTAL_ALIGNMENT_LEFT,-1,s,outline,Color.WHITE)
	draw_string(font,p,txt,HORIZONTAL_ALIGNMENT_LEFT,-1,s,c)

func orb(p,r,c):
	draw_circle(p+Vector2.DOWN*4,r+4,SHADOW,true,-1,true)
	draw_circle(p,r+3,Color.WHITE,true,-1,true)
	draw_circle(p,r,c.darkened(.19),true,-1,true)
	draw_circle(p+Vector2.UP*3,r*.92,c,true,-1,true)
	draw_circle(p+Vector2(-.35,-.51)*r,r*.16,Color("ffffffcd"),true,-1,true)

func star(p,r,c):
	var pts=PackedVector2Array()
	for i in 10:pts.append(p+Vector2.UP.rotated(i*PI/5)*r*(1.0 if i%2==0 else .52))
	draw_colored_polygon(pts,c)

func button_box(i):
	var y={"title":492,"pause":384,"settings":466,"select":304,"results":550}[g.mode]
	return Rect2(682,y+i*103,556,83)

func _draw():
	if g.mode=="reveal":return
	if g.mode=="play":
		play_hud()
		return
	draw_rect(Rect2(0,0,1920,1080),Color("38194c55"))
	var heading={"title":"Jellyprint","select":"Choose a park","pause":"Picnic break","settings":"Settings","results":g.NAMES[g.level]+" complete!"}[g.mode]
	if g.mode=="title":
		label(heading,960,213,158,Color("ec4477"),14)
		label("PARK",960,357,110,Color("008fbd"),11)
		for d in [-1,1]:
			star(Vector2(960+225*d,350),42,GOLD)
			orb(Vector2(960+292*d,311),21,CYAN)
	elif g.mode=="results":
		label(heading,960,193,91,INK,9)
		for i in 3:star(Vector2(814+i*146,340),68,GOLD if i<g.stars else PAPER)
		pill(Rect2(634,433,652,69),PAPER)
		label("%d hops   ·   %s %s"%[g.hops,g.PRIZES[g.level],"unlocked" if g.fresh else "open"],960,468,34)
	else:label(heading,960,181,88,INK,9)
	var opts=g.options()
	for i in opts.size():
		var rect=button_box(i)
		var focus=i==g.choice
		pill(rect,GOLD if focus else PAPER,6)
		var park=g.mode=="select" and i<5
		label(opts[i],rect.get_center().x-(86 if park else 0),rect.get_center().y,41)
		if park:
			for j in 3:star(Vector2(1054+j*46,rect.get_center().y),21,INK if j<g.best[i] else Color("dbccbf"))
	var hint="Arrows or swipe to hop   ·   Space or tap to stamp   ·   M for sound"
	if g.mode=="results":hint="Three stars in %d hops   ·   Two stars in %d hops"%g.LIMITS[g.level]
	if g.mode=="settings":hint="Mix two dips in a row     R + Y = Orange     Y + B = Green     B + R = Purple"
	if g.mode=="pause":hint="Five stamps per dip   ·   Follow the dots   ·   Finished tiles stay sealed"
	pill(Rect2(376,951,1168,71),PAPER)
	label(hint,960,986,30)

func play_hud():
	var c=Color(g.PALETTE[g.ink])
	pill(Rect2(49,52,414,98),LILAC,6)
	orb(Vector2(106,101),56,g.ink_tint())
	for i in g.CAPACITY:orb(Vector2(205+i*53,101),21,c if i<g.left else PAPER)
	pill(Rect2(59,159,292,50),PAPER)
	label("%d hops   ·   %d / %d"%[g.hops,g.done,g.total],205,184,26)
	orb(Vector2(960,76),39,LILAC)
	for x in [946,965]:draw_rect(Rect2(x,61,10,30),INK)
	var p=Vector2(1746,167)
	draw_circle(p+Vector2.DOWN*9,141,SHADOW,true,-1,true)
	draw_circle(p,142,Color.WHITE,true,-1,true)
	draw_circle(p,135,PAPER,true,-1,true)
	draw_arc(p,126,0,TAU,120,Color("e8d9d0"),14,true)
	if g.done:draw_arc(p,126,-PI/2,-PI/2+TAU*g.done/g.total,120,CYAN,14,true)
	var w=160.0/g.n
	for i in g.n*g.n:
		var corner=p-Vector2.ONE*80+Vector2(i%g.n,i/g.n)*w
		draw_rect(Rect2(corner,Vector2.ONE*(w+.35)),Color(g.PALETTE[g.target[i]]))
		if i==g.cell.y*g.n+g.cell.x:draw_rect(Rect2(corner+Vector2.ONE*2,Vector2.ONE*(w-4)),INK,false,2)
	draw_accents(p)
	pill(Rect2(703,909,514,152),LILAC,7)
	for i in 3:
		var center=Vector2(790+170*i,986)
		orb(center,61,Color(g.PALETTE[i+1]))
		label(str(i+1),center.x,center.y+4,40,INK)
	var msg=g.tip if g.tip_time>0 else ("Choose paint   1 / 2 / 3" if not g.left else g.INKS[g.ink]+"   ·   "+str(g.left)+" left")
	pill(Rect2(81,948,465,68),PAPER)
	label(msg,313,982,30)
	var y=982
	for recipe in [[1,3,6],[2,3,5],[1,2,4]]:
		if not g.target.has(recipe[2]):continue
		pill(Rect2(1374,y-34,465,68),PAPER)
		for i in 3:orb(Vector2(1456+i*150,y),22,Color(g.PALETTE[recipe[i]]))
		label("+",1531,y,32)
		label("=",1681,y,32)
		y-=88

func draw_accents(center: Vector2):
	# Project the same artwork used on the easel, even before the mural is filled.
	for part in g.detail.get_children():
		var color=part.material_override.albedo_color
		var pos=center+Vector2(part.position.x,part.position.z)*20
		var bounds=part.get_aabb()
		if part.mesh is SphereMesh:
			draw_set_transform(pos,0,Vector2(part.scale.x,part.scale.z))
			draw_circle(Vector2.ZERO,10,color,true,-1,true)
			draw_set_transform(Vector2.ZERO)
		else:
			var points=PackedVector2Array()
			for i in 8:
				var v=part.transform*bounds.get_endpoint(i)
				points.append(center+Vector2(v.x,v.z)*20)
			var hull=Geometry2D.convex_hull(points)
			hull.resize(hull.size()-1)
			draw_colored_polygon(hull,color)
