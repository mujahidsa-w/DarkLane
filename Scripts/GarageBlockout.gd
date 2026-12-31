extends Node3D

const ORANGE := Color("#ff6a24")
const DARK := Color("#101820")
const CONCRETE := Color("#202a32")
const GLASS := Color(0.12, 0.22, 0.28, 0.82)

func _ready() -> void:
	_build_world()
	_build_car_placeholder()
	_build_camera()
	_build_hud()

func _material(color: Color, metallic: float = 0.0, roughness: float = 0.7) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = metallic
	material.roughness = roughness
	return material

func _box(parent: Node3D, label: String, size: Vector3, position: Vector3, material: Material) -> MeshInstance3D:
	var mesh := BoxMesh.new()
	mesh.size = size
	var instance := MeshInstance3D.new()
	instance.name = label
	instance.mesh = mesh
	instance.position = position
	instance.material_override = material
	parent.add_child(instance)
	return instance

func _build_world() -> void:
	var world_env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color("#172b40")
	sky_material.sky_horizon_color = Color("#e9a16b")
	sky_material.ground_bottom_color = Color("#171c22")
	sky_material.ground_horizon_color = Color("#8a6956")
	sky.sky_material = sky_material
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color("#b5c0ce")
	environment.ambient_light_energy = 0.55
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	world_env.environment = environment
	add_child(world_env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-32.0, -28.0, 0.0)
	sun.light_color = Color("#ffd2a1")
	sun.light_energy = 1.35
	sun.shadow_enabled = true
	add_child(sun)

	_box(self, "GarageFloor_Blockout", Vector3(34, 0.4, 26), Vector3(0, -0.35, 0), _material(CONCRETE))
	_box(self, "DisplayPad", Vector3(12, 0.18, 9), Vector3(0, -0.04, 0), _material(Color("#303b43"), 0.25, 0.48))
	_box(self, "OrangeFloorAccent", Vector3(12.2, 0.04, 0.12), Vector3(0, 0.07, 4.45), _material(ORANGE, 0.15, 0.35))

	for i in range(7):
		var height := 3.5 + float((i * 7) % 5) * 1.15
		var width := 3.0 + float(i % 3) * 1.2
		var depth := 3.5
		var x := -20.0 + float(i) * 6.5
		_box(self, "Skyline_Blockout_%02d" % i, Vector3(width, height, depth), Vector3(x, height * 0.5 - 0.2, -22.0 - float(i % 2) * 3.0), _material(Color("#263747")))
		_box(self, "Building_Light_%02d" % i, Vector3(width * 0.72, 0.08, 0.08), Vector3(x, height * 0.68, -20.15 - float(i % 2) * 3.0), _material(Color("#d78d57"), 0.1, 0.4))

	for i in range(5):
		_box(self, "GarageColumn_%02d" % i, Vector3(0.45, 5.5, 0.45), Vector3(-13.0 + float(i) * 6.5, 2.55, -7.5), _material(Color("#45515a"), 0.35, 0.45))

func _build_car_placeholder() -> void:
	var car := Node3D.new()
	car.name = "HeroCar_Graybox_NOT_FINAL"
	add_child(car)
	var body_mat := _material(Color("#b8c2ca"), 0.72, 0.28)
	var glass_mat := _material(GLASS, 0.25, 0.18)
	var tire_mat := _material(Color("#101215"), 0.05, 0.9)
	_box(car, "Body_Blockout", Vector3(4.3, 0.72, 1.9), Vector3(0, 0.92, 0), body_mat)
	_box(car, "Cabin_Blockout", Vector3(2.25, 0.88, 1.55), Vector3(-0.15, 1.66, 0), glass_mat)
	_box(car, "Front_Bumper", Vector3(0.18, 0.28, 1.85), Vector3(2.18, 0.72, 0), _material(ORANGE, 0.3, 0.3))
	for x in [-1.35, 1.35]:
		for z in [-1.02, 1.02]:
			var wheel := MeshInstance3D.new()
			wheel.name = "Wheel_Blockout"
			var cylinder := CylinderMesh.new()
			cylinder.top_radius = 0.43
			cylinder.bottom_radius = 0.43
			cylinder.height = 0.28
			wheel.mesh = cylinder
			wheel.rotation_degrees.z = 90
			wheel.position = Vector3(x, 0.48, z)
			wheel.material_override = tire_mat
			car.add_child(wheel)
	_box(car, "Rear_Light", Vector3(0.08, 0.16, 1.4), Vector3(-2.18, 0.95, 0), _material(Color("#a52f27"), 0.1, 0.3))

func _build_camera() -> void:
	var camera := Camera3D.new()
	camera.name = "GarageShowcaseCamera"
	camera.position = Vector3(8.8, 5.1, 10.8)
	camera.fov = 46.0
	camera.current = true
	add_child(camera)
	camera.look_at(Vector3(0, 1.0, 0), Vector3.UP)

func _build_hud() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var root := Control.new()
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	layer.add_child(root)

	var title := Label.new()
	title.text = "DARKLANE  /  GARAGE"
	title.position = Vector2(34, 26)
	title.add_theme_font_size_override("font_size", 22)
	title.add_theme_color_override("font_color", Color.WHITE)
	root.add_child(title)

	var note := Label.new()
	note.text = "3D BLOCKOUT  •  PLACEHOLDER VEHICLE  •  NOT FINAL ART"
	note.position = Vector2(36, 58)
	note.add_theme_font_size_override("font_size", 11)
	note.add_theme_color_override("font_color", Color("#ffb17d"))
	root.add_child(note)

	var back := Button.new()
	back.text = "BACK TO MENU"
	back.position = Vector2(34, 96)
	back.custom_minimum_size = Vector2(150, 44)
	back.add_theme_color_override("font_color", Color.WHITE)
	var style := StyleBoxFlat.new()
	style.bg_color = DARK
	style.border_color = ORANGE
	style.set_border_width_all(1)
	style.set_corner_radius_all(4)
	back.add_theme_stylebox_override("normal", style)
	back.add_theme_stylebox_override("hover", style)
	back.pressed.connect(func(): get_tree().change_scene_to_file("res://Scenes/MainMenu.tscn"))
	root.add_child(back)
