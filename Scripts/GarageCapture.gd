extends Node

func _ready() -> void:
	var garage := load("res://Scenes/GarageBlockout.tscn").instantiate()
	add_child(garage)
	await get_tree().create_timer(2.0).timeout
	await RenderingServer.frame_post_draw
	var screenshot := get_viewport().get_texture().get_image()
	var result := screenshot.save_png("/tmp/darklane-garage.png")
	if result != OK:
		push_error("Could not save garage screenshot: %s" % result)
		get_tree().quit(1)
		return
	print("SCREENSHOT_SAVED=/tmp/darklane-garage.png SIZE=%sx%s" % [screenshot.get_width(), screenshot.get_height()])
	get_tree().quit()
