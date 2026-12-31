extends Control

const BG := Color("#080b10")
const PANEL := Color("#111821")
const ORANGE := Color("#ff6a24")
const MUTED := Color("#9aa6b2")

func _ready() -> void:
	_build_interface()

func _build_interface() -> void:
	var viewport_width := get_viewport_rect().size.x
	var compact := viewport_width < 760.0
	var side_margin := 24 if compact else 72

	var background := ColorRect.new()
	background.color = BG
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(background)

	var glow := ColorRect.new()
	glow.color = Color(0.22, 0.075, 0.025, 0.22)
	glow.anchor_left = 0.58
	glow.anchor_top = 0.0
	glow.anchor_right = 1.0
	glow.anchor_bottom = 1.0
	glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(glow)

	var safe := MarginContainer.new()
	safe.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	safe.add_theme_constant_override("margin_left", side_margin)
	safe.add_theme_constant_override("margin_top", 28 if compact else 48)
	safe.add_theme_constant_override("margin_right", side_margin)
	safe.add_theme_constant_override("margin_bottom", 28 if compact else 48)
	add_child(safe)

	var layout := VBoxContainer.new()
	layout.add_theme_constant_override("separation", 22 if compact else 28)
	safe.add_child(layout)

	var top := HBoxContainer.new()
	layout.add_child(top)
	var brand := Label.new()
	brand.text = "DARKLANE"
	brand.add_theme_font_size_override("font_size", 27 if compact else 34)
	brand.add_theme_color_override("font_color", Color.WHITE)
	top.add_child(brand)
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	top.add_child(spacer)
	if not compact:
		var status := Label.new()
		status.text = "GULF MOTOR WORLD   •   PRE-ALPHA"
		status.add_theme_font_size_override("font_size", 13)
		status.add_theme_color_override("font_color", MUTED)
		top.add_child(status)

	var content := VBoxContainer.new()
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.alignment = BoxContainer.ALIGNMENT_CENTER
	content.add_theme_constant_override("separation", 16)
	layout.add_child(content)

	var eyebrow := Label.new()
	eyebrow.text = "YOUR CITY. YOUR RULES."
	eyebrow.add_theme_font_size_override("font_size", 13 if compact else 16)
	eyebrow.add_theme_color_override("font_color", ORANGE)
	content.add_child(eyebrow)

	var headline := Label.new()
	headline.text = "OWN THE\nSTREETS."
	headline.add_theme_font_size_override("font_size", 48 if compact else 76)
	headline.add_theme_color_override("font_color", Color.WHITE)
	content.add_child(headline)

	var description := Label.new()
	description.text = "Build your name. Tune your ride. Leave your mark."
	description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	description.add_theme_font_size_override("font_size", 15 if compact else 20)
	description.add_theme_color_override("font_color", MUTED)
	content.add_child(description)

	var actions: Container = VBoxContainer.new() if compact else HBoxContainer.new()
	actions.add_theme_constant_override("separation", 12)
	content.add_child(actions)
	_add_action(actions, "ENTER WORLD", true)
	_add_action(actions, "GARAGE", false)

	var footer := HBoxContainer.new()
	layout.add_child(footer)
	var version := Label.new()
	version.text = "DARKLANE  /  DEVELOPMENT BUILD"
	version.add_theme_font_size_override("font_size", 10 if compact else 12)
	version.add_theme_color_override("font_color", MUTED)
	footer.add_child(version)
	var footer_spacer := Control.new()
	footer_spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	footer.add_child(footer_spacer)
	var region := Label.new()
	region.text = "MIDDLE EAST"
	region.add_theme_font_size_override("font_size", 10 if compact else 12)
	region.add_theme_color_override("font_color", ORANGE)
	footer.add_child(region)

func _add_action(parent: Container, caption: String, primary: bool) -> void:
	var button := Button.new()
	button.text = caption
	button.custom_minimum_size = Vector2(210, 54)
	button.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	button.add_theme_font_size_override("font_size", 15)
	var normal := StyleBoxFlat.new()
	normal.bg_color = ORANGE if primary else PANEL
	normal.border_color = ORANGE
	normal.set_border_width_all(1)
	normal.set_corner_radius_all(5)
	button.add_theme_stylebox_override("normal", normal)
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("#ff8248") if primary else Color("#202d3a")
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_color_override("font_color", Color.WHITE)
	button.pressed.connect(_open_garage)
	parent.add_child(button)

func _open_garage() -> void:
	var result: Error = get_tree().change_scene_to_file("res://Scenes/GarageBlockout.tscn")
	if result != OK:
		push_error("Could not open the DARKLANE garage scene.")
