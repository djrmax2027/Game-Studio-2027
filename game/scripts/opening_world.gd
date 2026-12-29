extends Node3D
## Builds a small playable campsite blockout using primitive geometry.
## This is an early greybox scene; final art and assets will replace these shapes.

var message_label: Label
var objective_label: Label
var hint_label: Label
var opening_trigger: Area3D
var active_touch_actions: Dictionary = {}


func _input(event: InputEvent) -> void:
	# Read raw multi-touch events; do not depend on mobile mouse emulation.
	if event is InputEventScreenTouch:
		if event.pressed:
			var action := _touch_action_at(event.position)
			if action != "":
				active_touch_actions[event.index] = action
				if action == "toggle_flashlight":
					_toggle_flashlight()
				elif action == "interact":
					_try_interact()
				else:
					_set_player_touch_action(action, true)
				get_viewport().set_input_as_handled()
		else:
			if active_touch_actions.has(event.index):
				var action: String = active_touch_actions[event.index]
				active_touch_actions.erase(event.index)
				if action != "toggle_flashlight" and action != "interact":
					_set_player_touch_action(action, false)
				get_viewport().set_input_as_handled()

func _set_player_touch_action(action: String, pressed: bool) -> void:
	var player := get_node_or_null("Player")
	if player != null and player.has_method("set_touch_action"):
		player.call("set_touch_action", action, pressed)

func _touch_action_at(position: Vector2) -> String:
	var viewport_size := get_viewport().get_visible_rect().size
	var zones := [
		{"action":"move_forward", "x":112.0, "y":0.77, "size":Vector2(74, 74), "right":false},
		{"action":"move_back", "x":112.0, "y":0.91, "size":Vector2(74, 74), "right":false},
		{"action":"move_left", "x":42.0, "y":0.84, "size":Vector2(74, 74), "right":false},
		{"action":"move_right", "x":182.0, "y":0.84, "size":Vector2(74, 74), "right":false},
		{"action":"sprint", "x":70.0, "y":0.68, "size":Vector2(116, 58), "right":false},
		{"action":"toggle_flashlight", "x":60.0, "y":0.79, "size":Vector2(90, 70), "right":true},
		{"action":"interact", "x":70.0, "y":0.91, "size":Vector2(126, 66), "right":true}
	]
	for zone in zones:
		var center_x: float = viewport_size.x - zone.x if zone.right else zone.x
		var center := Vector2(center_x, zone.y * viewport_size.y)
		var size: Vector2 = zone.size
		if Rect2(center - size * 0.5, size).has_point(position):
			return zone.action
	return ""

func _ready() -> void:
	_build_environment()
	_build_tent()
	_build_campsite()
	_build_forest_edge()
	_build_ui()
	_create_opening_trigger()
	_show_message("Você acorda assustado. O acampamento está silencioso...", 5.0)
	objective_label.text = "OBJETIVO  •  Saia da barraca e descubra o que aconteceu."

func _is_mobile_target() -> bool:
	return OS.has_feature("android") or OS.has_feature("ios") or DisplayServer.is_touchscreen_available()

func _build_environment() -> void:
	var env := WorldEnvironment.new()
	var environment := Environment.new()
	environment.background_mode = Environment.BG_SKY
	var sky := Sky.new()
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = Color(0.008, 0.014, 0.035)
	sky_material.sky_horizon_color = Color(0.035, 0.045, 0.07)
	sky_material.ground_bottom_color = Color(0.008, 0.012, 0.018)
	sky_material.ground_horizon_color = Color(0.025, 0.03, 0.04)
	sky.sky_material = sky_material
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.18, 0.2, 0.27)
	environment.ambient_light_energy = 0.35
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	env.environment = environment
	add_child(env)

	var moon := DirectionalLight3D.new()
	moon.rotation = Vector3(deg_to_rad(-48), deg_to_rad(-28), 0)
	moon.light_color = Color(0.48, 0.56, 0.78)
	moon.light_energy = 0.22
	moon.shadow_enabled = true
	add_child(moon)

	_add_box("Ground", Vector3(0, -0.35, -5), Vector3(64, 0.6, 64), Color(0.075, 0.085, 0.065), true)

func _build_tent() -> void:
	var canvas := Color(0.16, 0.19, 0.13)
	_add_box("TentFloor", Vector3(0, 0.03, 0.5), Vector3(3.1, 0.12, 5.8), Color(0.09, 0.1, 0.075), true)
	_add_box("TentLeftWall", Vector3(-1.48, 0.95, 0.5), Vector3(0.12, 1.9, 5.7), canvas, true)
	_add_box("TentRightWall", Vector3(1.48, 0.95, 0.5), Vector3(0.12, 1.9, 5.7), canvas, true)
	_add_box("TentBackWall", Vector3(0, 0.95, 3.34), Vector3(3.0, 1.9, 0.12), canvas, true)
	_add_box_rotated("TentRoofLeft", Vector3(-0.73, 1.78, 0.5), Vector3(2.1, 0.12, 5.8), canvas, Vector3(0, 0, deg_to_rad(42)), true)
	_add_box_rotated("TentRoofRight", Vector3(0.73, 1.78, 0.5), Vector3(2.1, 0.12, 5.8), canvas, Vector3(0, 0, deg_to_rad(-42)), true)
	_add_box("TentFrontLeft", Vector3(-1.12, 0.9, -2.34), Vector3(0.72, 1.8, 0.12), canvas, true)
	_add_box("TentFrontRight", Vector3(1.12, 0.9, -2.34), Vector3(0.72, 1.8, 0.12), canvas, true)
	_add_box("SleepingBag", Vector3(-0.55, 0.15, 1.5), Vector3(0.9, 0.18, 1.8), Color(0.25, 0.27, 0.22), false)
	_add_box("BackpackInside", Vector3(0.85, 0.28, 2.3), Vector3(0.48, 0.55, 0.35), Color(0.12, 0.16, 0.12), false)

func _build_campsite() -> void:
	_add_box("CollapsedTent", Vector3(-5.2, 0.32, -6.0), Vector3(3.0, 0.5, 2.6), Color(0.18, 0.13, 0.11), false)
	_add_box_rotated("TornTentFabric", Vector3(-5.0, 0.8, -6.0), Vector3(2.8, 0.08, 2.1), Color(0.22, 0.18, 0.13), Vector3(0.25, 0, 0.2), false)
	_add_box("ScatteredBag", Vector3(3.5, 0.25, -7.0), Vector3(0.7, 0.35, 0.45), Color(0.12, 0.17, 0.13), false)
	_add_box_rotated("ScatteredClothes", Vector3(2.0, 0.08, -5.8), Vector3(0.9, 0.12, 0.65), Color(0.32, 0.16, 0.14), Vector3(0.05, 0.4, 0.2), false)
	_add_box("ExtinguishedFireRing", Vector3(0, 0.08, -8.0), Vector3(1.6, 0.16, 1.6), Color(0.12, 0.11, 0.1), false)
	for i in range(7):
		var angle := TAU * float(i) / 7.0
		_add_box("Firewood_%d" % i, Vector3(cos(angle) * 0.8, 0.14, -8.0 + sin(angle) * 0.8), Vector3(0.65, 0.12, 0.13), Color(0.16, 0.09, 0.055), false, Vector3(0, angle, 0))
	_add_box("FriendKeepsake", Vector3(4.3, 0.09, -4.6), Vector3(0.28, 0.08, 0.28), Color(0.65, 0.43, 0.16), true)
	var keepsake := get_node_or_null("FriendKeepsake")
	if keepsake:
		keepsake.set_meta("interaction_text", "Uma pulseira conhecida. Era do seu amigo. Você precisa descobrir o que aconteceu.")
		keepsake.add_to_group("interactable")
	_add_box("DragMarkA", Vector3(5.8, 0.025, -5.8), Vector3(0.18, 0.035, 2.6), Color(0.035, 0.04, 0.03), false, Vector3(0, 0.55, 0))
	_add_box("DragMarkB", Vector3(6.0, 0.025, -7.2), Vector3(0.16, 0.035, 1.8), Color(0.035, 0.04, 0.03), false, Vector3(0, 0.55, 0))

func _build_forest_edge() -> void:
	for i in range(28):
		var x := float((i * 17) % 31) - 15.0
		var z := -13.0 - float((i * 11) % 24)
		if absf(x) < 2.2 and z > -19.0:
			continue
		var trunk_height := 4.0 + float(i % 4) * 0.8
		_add_cylinder("TreeTrunk_%d" % i, Vector3(x, trunk_height * 0.5, z), 0.22 + float(i % 3) * 0.07, trunk_height, Color(0.09, 0.065, 0.045), true)
		_add_sphere("TreeCanopy_%d" % i, Vector3(x, trunk_height + 1.0, z), 1.4 + float(i % 3) * 0.3, Color(0.025, 0.07, 0.045), false)

func _build_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := ColorRect.new()
	panel.color = Color(0.015, 0.02, 0.025, 0.62)
	panel.anchor_left = 0.025
	panel.anchor_top = 0.025
	panel.anchor_right = 0.975
	panel.anchor_bottom = 0.19
	layer.add_child(panel)

	message_label = Label.new()
	message_label.anchor_left = 0.045
	message_label.anchor_top = 0.045
	message_label.anchor_right = 0.955
	message_label.anchor_bottom = 0.105
	message_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	message_label.add_theme_font_size_override("font_size", 22)
	message_label.add_theme_color_override("font_color", Color(0.92, 0.91, 0.84))
	layer.add_child(message_label)

	objective_label = Label.new()
	objective_label.anchor_left = 0.045
	objective_label.anchor_top = 0.115
	objective_label.anchor_right = 0.955
	objective_label.anchor_bottom = 0.17
	objective_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	objective_label.add_theme_font_size_override("font_size", 16)
	objective_label.add_theme_color_override("font_color", Color(0.75, 0.82, 0.72))
	layer.add_child(objective_label)

	hint_label = Label.new()
	hint_label.anchor_left = 0.25
	hint_label.anchor_top = 0.78
	hint_label.anchor_right = 0.75
	hint_label.anchor_bottom = 0.84
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	hint_label.add_theme_font_size_override("font_size", 16)
	hint_label.add_theme_color_override("font_color", Color(0.95, 0.9, 0.75))
	layer.add_child(hint_label)

	if _is_mobile_target():
		hint_label.text = "Arraste a área livre à direita para olhar"
		_build_touch_controls(layer)
	else:
		hint_label.text = "WASD mover  •  Mouse olhar  •  Shift correr  •  F lanterna  •  E examinar"

func _build_touch_controls(layer: CanvasLayer) -> void:
	var controls := Control.new()
	controls.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	controls.mouse_filter = Control.MOUSE_FILTER_PASS
	layer.add_child(controls)

	# Direction pad on the lower-left; buttons can be held together with a look swipe.
	_add_touch_button(controls, "▲", "move_forward", false, Vector2(112, 0.77), Vector2(62, 62))
	_add_touch_button(controls, "▼", "move_back", false, Vector2(112, 0.91), Vector2(62, 62))
	_add_touch_button(controls, "◀", "move_left", false, Vector2(42, 0.84), Vector2(62, 62))
	_add_touch_button(controls, "▶", "move_right", false, Vector2(182, 0.84), Vector2(62, 62))
	_add_touch_button(controls, "CORRER", "sprint", false, Vector2(70, 0.68), Vector2(104, 46))

	# Action buttons on the lower-right. The open area above them is reserved for camera swipes.
	_add_touch_button(controls, "LUZ", "toggle_flashlight", true, Vector2(60, 0.79), Vector2(78, 58))
	_add_touch_button(controls, "EXAMINAR", "interact", true, Vector2(70, 0.91), Vector2(112, 54))

func _add_touch_button(parent: Control, caption: String, action: String, right_side: bool, position: Vector2, button_size: Vector2) -> void:
	var button := Button.new()
	button.text = caption
	button.anchor_top = position.y
	button.anchor_bottom = position.y
	button.offset_top = -button_size.y * 0.5
	button.offset_bottom = button_size.y * 0.5
	if right_side:
		button.anchor_left = 1.0
		button.anchor_right = 1.0
		button.offset_left = -position.x - button_size.x * 0.5
		button.offset_right = -position.x + button_size.x * 0.5
	else:
		button.anchor_left = 0.0
		button.anchor_right = 0.0
		button.offset_left = position.x - button_size.x * 0.5
		button.offset_right = position.x + button_size.x * 0.5
	button.add_theme_font_size_override("font_size", 16)
	button.add_theme_color_override("font_color", Color(1, 1, 1, 1))
	button.add_theme_stylebox_override("normal", _touch_button_style(Color(0.035, 0.055, 0.045, 0.78)))
	button.add_theme_stylebox_override("pressed", _touch_button_style(Color(0.22, 0.29, 0.19, 0.94)))
	button.add_theme_stylebox_override("hover", _touch_button_style(Color(0.10, 0.15, 0.11, 0.9)))
	button.focus_mode = Control.FOCUS_NONE
	button.mouse_filter = Control.MOUSE_FILTER_IGNORE
	parent.add_child(button)

func _touch_button_style(fill: Color) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = Color(0.72, 0.78, 0.68, 0.65)
	style.set_border_width_all(1)
	style.set_corner_radius_all(14)
	style.content_margin_left = 8
	style.content_margin_right = 8
	style.content_margin_top = 6
	style.content_margin_bottom = 6
	return style

func _toggle_flashlight() -> void:
	var player := get_node_or_null("Player")
	if player == null:
		return
	var light := player.get_node_or_null("Camera3D/Flashlight") as SpotLight3D
	if light != null:
		light.visible = not light.visible

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		_try_interact()

func _create_opening_trigger() -> void:
	opening_trigger = Area3D.new()
	opening_trigger.name = "TentExitTrigger"
	opening_trigger.position = Vector3(0, 1.0, -3.2)
	var shape := BoxShape3D.new()
	shape.size = Vector3(2.4, 2.0, 1.5)
	var collision := CollisionShape3D.new()
	collision.shape = shape
	opening_trigger.add_child(collision)
	opening_trigger.body_entered.connect(_on_tent_exit_entered)
	add_child(opening_trigger)

func _on_tent_exit_entered(body: Node3D) -> void:
	if body.name == "Player":
		objective_label.text = "OBJETIVO  •  Investigue o acampamento. Procure pistas."
		_show_message("Ninguém responde. As barracas estão destruídas... Onde estão todos?", 6.0)

func _add_box(node_name: String, pos: Vector3, size: Vector3, color: Color, collision: bool, rot: Vector3 = Vector3.ZERO) -> void:
	_add_box_rotated(node_name, pos, size, color, rot, collision)

func _add_box_rotated(node_name: String, pos: Vector3, size: Vector3, color: Color, rot: Vector3, collision: bool) -> void:
	var root: Node3D = StaticBody3D.new() if collision else Node3D.new()
	root.name = node_name
	root.position = pos
	root.rotation = rot
	add_child(root)
	var mesh_instance := MeshInstance3D.new()
	var mesh := BoxMesh.new()
	mesh.size = size
	mesh_instance.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = 1.0
	mesh_instance.material_override = material
	root.add_child(mesh_instance)
	if collision:
		var shape_node := CollisionShape3D.new()
		var shape := BoxShape3D.new()
		shape.size = size
		shape_node.shape = shape
		root.add_child(shape_node)

func _add_cylinder(node_name: String, pos: Vector3, radius: float, height: float, color: Color, collision: bool) -> void:
	var root: Node3D = StaticBody3D.new() if collision else Node3D.new()
	root.name = node_name
	root.position = pos
	add_child(root)
	var mesh_instance := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius
	mesh.bottom_radius = radius * 1.25
	mesh.height = height
	mesh_instance.mesh = mesh
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 1.0
	mesh_instance.material_override = mat
	root.add_child(mesh_instance)
	if collision:
		var shape_node := CollisionShape3D.new()
		var shape := CylinderShape3D.new()
		shape.radius = radius
		shape.height = height
		shape_node.shape = shape
		root.add_child(shape_node)

func _add_sphere(node_name: String, pos: Vector3, radius: float, color: Color, collision: bool) -> void:
	var root: Node3D = StaticBody3D.new() if collision else Node3D.new()
	root.name = node_name
	root.position = pos
	add_child(root)
	var mesh_instance := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = radius
	mesh.height = radius * 2.0
	mesh_instance.mesh = mesh
	var mat := StandardMaterial3D.new()
	mat.albedo_color = color
	mat.roughness = 1.0
	mesh_instance.material_override = mat
	root.add_child(mesh_instance)
	if collision:
		var shape_node := CollisionShape3D.new()
		var shape := SphereShape3D.new()
		shape.radius = radius
		shape_node.shape = shape
		root.add_child(shape_node)

func _show_message(message: String, duration: float) -> void:
	message_label.text = message
	await get_tree().create_timer(duration).timeout
	if is_instance_valid(message_label) and message_label.text == message:
		message_label.text = ""

func _try_interact() -> void:
	var camera := get_node_or_null("Player/Camera3D") as Camera3D
	if camera == null:
		return
	var from := camera.global_position
	var to := from + (-camera.global_transform.basis.z * 3.0)
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_node("Player").get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return
	var target := hit.collider as Node
	if target != null and target.is_in_group("interactable"):
		var text := str(target.get_meta("interaction_text", "Você encontrou uma pista."))
		message_label.text = text
		objective_label.text = "OBJETIVO  •  Continue investigando o acampamento."
