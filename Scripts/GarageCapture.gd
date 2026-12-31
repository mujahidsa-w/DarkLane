extends Node

func _ready() -> void:
	var packed_scene: PackedScene = load("res://Scenes/GarageBlockout.tscn") as PackedScene
	if packed_scene == null:
		push_error("Could not load garage scene for screenshot.")
		get_tree().quit(1)
		return
	var garage: Node3D = packed_scene.instantiate() as Node3D
	add_child(garage)
	await get_tree().create_timer(2.0).timeout
	await RenderingServer.frame_post_draw
	var screenshot: Image = get_viewport().get_texture().get_image()
	var result: Error = screenshot.save_png("/tmp/darklane-garage.png")
	if result != OK:
		push_error("Could not save garage screenshot: %s" % result)
		get_tree().quit(1)
		return
	print("SCREENSHOT_SAVED=/tmp/darklane-garage.png SIZE=%sx%s" % [screenshot.get_width(), screenshot.get_height()])
	get_tree().quit()
