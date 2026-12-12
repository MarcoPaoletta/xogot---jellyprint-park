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
