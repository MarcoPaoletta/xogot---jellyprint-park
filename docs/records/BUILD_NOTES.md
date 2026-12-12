## Video moments
- 20:58:33 · xo doctor, list and editor state confirmed Godot 4.8.0. --version unsupported.
- 20:58:45 · xo editor screenshot docs/records/evidence/editor.png
- 20:58:45 · xo eval print(Engine.get_version_info())
- 20:58:55 · xo editor screenshot docs/records/evidence/editor.png
- 20:58:56 · xo eval --file .codex/measure
- 20:58:57 · xo script --help
- 20:59:07 · xo scene create --help
- 20:59:07 · xo eval var a=load("res://assets/gobkit/animals-1/Corgi.glb").instantiate()
print(a.get_tree_string_pretty())
a.free()
- 20:59:53 · xo scene create --path
- 20:59:55 · xo editor screenshot docs/records/evidence/editor.png
- 20:59:56 · xo eval var a=load("res://assets/gobkit/animals-1/Corgi.glb").instantiate()
for m in a.find_children("*","Node3D",true,false): print(m.name,m.transform)
a.free()
- 21:00:55 · xo editor state
- 21:03:04 · xo scene close · Close empty Park before composing instances
- 21:03:27 · xo eval --file · Author hero, tiles, fountains, crowd and garden props
- 21:03:50 · xo eval --file · Save native cast and props
- 21:05:07 · xo eval --file · Install gameplay and interface scripts
- 21:05:10 · xo eval --file · Compose five plazas, camera, lighting and score
- 21:05:21 · xo project run · Preview park layout
- 21:05:35 · xo editor screenshot · Capture layout
- 21:06:57 · xo project stop · Stop empty preview
- 21:07:05 · xo project run · Run composed Main explicitly
- 21:07:53 · xo editor screenshot · Capture stage
- 21:09:01 · xo project stop · Stop staging preview
- 21:10:56 · xo eval --file · Install gameplay and interface scripts
- 21:10:59 · xo eval --file · Compose five plazas, camera, lighting and score
- 21:11:02 · xo project run · Launch interactive game
- 21:11:13 · xo editor screenshot · Capture title
- 21:11:29 · xo game eval · Play with Enter, yellow dip, bounce and four arrows
- 21:11:35 · xo editor screenshot · Capture playable
