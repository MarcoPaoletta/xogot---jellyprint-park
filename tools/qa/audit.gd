extends RefCounted
func _run():
	var tree=Engine.get_main_loop()
	var g=tree.current_scene
	var failures=0
	for i in 5:
		var scene=g.get_child(i)
		var n=6+i
		var grid=scene.get_node("Grid")
		var stage=scene.get_node("Park")
		var size=8.0/n
		var valid=grid.get_child_count()==n*n and g.BOARDS[i].size()==n
		for j in n*n:
			var tile=grid.get_child(j)
			valid=valid and tile.scene_file_path=="res://scenes/Tile.tscn" and g.BOARDS[i][floori(float(j)/n)].length()==n
			var pos=tile.position*size
			valid=valid and absf(pos.x)+size*.5<4.001 and absf(pos.z)+size*.5<4.001
		for id in ["Poster","Jelly","Red","Yellow","Blue","Crowd","Swings","Slide","Seesaw","Ladder","Carousel"]:
			valid=valid and stage.get_node(id).scene_file_path!=""
		print(scene.name," cells ",n*n," pitch ",size," named scene paths & limits ",valid)
		if not valid:failures+=1
	print("camera perspective ",g.camera.projection==Camera3D.PROJECTION_PERSPECTIVE," angle ",g.camera.rotation_degrees)
	print("failures ",failures)
