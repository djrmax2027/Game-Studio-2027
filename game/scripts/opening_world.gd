extends Node3D
## Builds a small playable campsite blockout using primitive geometry.
## This is an early greybox scene; final art and assets will replace these shapes.

const PLAYER_GROUP := "player"

var message_label: Label
var objective_label: Label
var hint_label: Label
var map_label: Label
var opening_trigger: Area3D
var bracelet_found := false
var _pbr_texture_cache: Dictionary = {}
var _forest_tree_scene: PackedScene
var _forest_rainforest_scene: PackedScene
var _forest_fern_scene: PackedScene
var clues_found := 0
var curupira_shown := false
var corpse_zone: Area3D
var forest_map_points: Array[Vector3] = []

class TrailMiniMap extends Control:
	const WORLD_LEFT := -95.0
	const WORLD_RIGHT := 95.0
	const WORLD_TOP := 12.0
	const WORLD_BOTTOM := -150.0
	const CLUES := [
		Vector3(4.2, 0.0, -10.5),
		Vector3(-4.1, 0.0, -15.5),
		Vector3(5.8, 0.0, -23.0),
		Vector3(-3.0, 0.0, -31.0),
		Vector3(2.5, 0.0, -43.0)
	]
	var world: Node3D

	func _process(_delta: float) -> void:
		queue_redraw()

	func _map_point(area: Rect2, world_position: Vector3) -> Vector2:
		var px := inverse_lerp(WORLD_LEFT, WORLD_RIGHT, world_position.x)
		var pz := inverse_lerp(WORLD_TOP, WORLD_BOTTOM, world_position.z)
		return Vector2(area.position.x + px * area.size.x, area.position.y + pz * area.size.y)

	func _draw() -> void:
		var area := Rect2(Vector2(3, 3), size - Vector2(6, 6))
		draw_rect(area, Color(0.018, 0.035, 0.027, 0.98), true)
		for x in range(-90, 91, 15):
			var p1 := _map_point(area, Vector3(float(x), 0, WORLD_TOP))
			var p2 := _map_point(area, Vector3(float(x), 0, WORLD_BOTTOM))
			draw_line(p1, p2, Color(0.20, 0.28, 0.20, 0.22), 1.0)
		for z in range(-150, 13, 15):
			var p1 := _map_point(area, Vector3(WORLD_LEFT, 0, float(z)))
			var p2 := _map_point(area, Vector3(WORLD_RIGHT, 0, float(z)))
			draw_line(p1, p2, Color(0.20, 0.28, 0.20, 0.22), 1.0)

		if world != null:
			var forest_points: Array = world.get("forest_map_points")
			for tree_position in forest_points:
				var tree_pos: Vector3 = tree_position
				if tree_pos.x >= WORLD_LEFT and tree_pos.x <= WORLD_RIGHT and tree_pos.z <= WORLD_TOP and tree_pos.z >= WORLD_BOTTOM:
					draw_circle(_map_point(area, tree_pos), 1.35, Color(0.13, 0.34, 0.17, 0.88))

			var trail := PackedVector2Array()
			for p in [Vector3(0,0,1), Vector3(4.2,0,-10.5), Vector3(-4.1,0,-15.5), Vector3(5.8,0,-23), Vector3(-3,0,-31), Vector3(2.5,0,-43), Vector3(8,0,-60)]:
				trail.append(_map_point(area, p))
			draw_polyline(trail, Color(0.82, 0.67, 0.34, 0.92), 2.0)

			draw_circle(_map_point(area, Vector3(0, 0, -8)), 4.0, Color(0.96, 0.68, 0.19))
			var found := int(world.get("clues_found"))
			for i in range(CLUES.size()):
				var clue_color := Color(0.78, 0.76, 0.34) if i < found else Color(0.88, 0.35, 0.16)
				draw_circle(_map_point(area, CLUES[i]), 3.1, clue_color)
				draw_string(ThemeDB.fallback_font, _map_point(area, CLUES[i]) + Vector2(4, -3), str(i + 1), HORIZONTAL_ALIGNMENT_LEFT, -1, 8, Color(0.95, 0.92, 0.78))

			draw_circle(_map_point(area, Vector3(2.5, 0, -43)), 5.0, Color(0.72, 0.12, 0.08, 0.55))
			var player := world.get_node_or_null("Player") as Node3D
			if player:
				var player_pos := _map_point(area, player.global_position)
				# The map's vertical axis is inverted relative to world Z.
				# Use body yaw (not camera pitch) for a stable heading arrow.
				var forward := -player.global_transform.basis.z
				var direction := Vector2(-forward.x, -forward.z).normalized()
				if direction.length_squared() < 0.001:
					direction = Vector2.UP
				var side := Vector2(-direction.y, direction.x)
				var tip := player_pos + direction * 10.0
				var shoulder_left := player_pos + direction * 1.0 + side * 5.2
				var shoulder_right := player_pos + direction * 1.0 - side * 5.2
				var tail_left := player_pos - direction * 7.0 + side * 2.2
				var tail_right := player_pos - direction * 7.0 - side * 2.2
				draw_circle(player_pos, 8.0, Color(0.0, 0.0, 0.0, 0.72))
				draw_colored_polygon(PackedVector2Array([tip, shoulder_left, tail_left, tail_right, shoulder_right]), Color(0.04, 0.82, 1.0, 1.0))
				draw_polyline(PackedVector2Array([tip, shoulder_left, tail_left, tail_right, shoulder_right, tip]), Color(0.82, 0.97, 1.0, 1.0), 1.4)
				draw_circle(player_pos, 2.2, Color(0.02, 0.10, 0.13, 1.0))
				draw_string(ThemeDB.fallback_font, Vector2(area.position.x + area.size.x * 0.5 - 3.0, area.position.y + 12.0), "N", HORIZONTAL_ALIGNMENT_CENTER, -1, 10, Color(0.88, 0.94, 0.84))
		draw_rect(area, Color(0.48, 0.58, 0.42, 0.92), false, 1.0)


func _ready() -> void:
	_build_environment()
	_build_tent()
	_build_campsite()
	_build_forest_edge()
	_build_story_trail()
	_build_ui()
	_create_opening_trigger()
	_create_corpse_zone()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	_show_message("Você acorda assustado. O acampamento está silencioso...", 5.0)
	objective_label.text = "OBJETIVO  •  Saia da barraca e descubra o que aconteceu."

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
	environment.ambient_light_color = Color(0.34, 0.37, 0.46)
	environment.ambient_light_energy = 0.82
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	GraphicsQuality.apply_environment(environment)
	env.environment = environment
	add_child(env)

	var moon := DirectionalLight3D.new()
	moon.rotation = Vector3(deg_to_rad(-48), deg_to_rad(-28), 0)
	moon.light_color = Color(0.48, 0.56, 0.78)
	moon.light_energy = 0.42
	moon.shadow_enabled = true
	moon.shadow_bias = 0.075
	moon.shadow_normal_bias = 2.0
	moon.directional_shadow_max_distance = 95.0
	moon.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
	moon.directional_shadow_blend_splits = true
	add_child(moon)

	_add_box("Ground", Vector3(0, -0.35, -70), Vector3(200, 0.6, 190), Color(0.13, 0.15, 0.11), true)
	var ground_mesh := get_node_or_null("Ground/MeshInstance3D") as MeshInstance3D
	if ground_mesh:
		var ground_material := _make_pbr_material("forest_ground", 42.0)
		if ground_material == null:
			ground_material = _make_ground_fallback_material()
		ground_mesh.material_override = ground_material
	_build_ground_layers()

func _build_tent() -> void:
	var canvas := Color(0.16, 0.19, 0.13)
	_add_box("TentFloor", Vector3(0, 0.03, 0.5), Vector3(3.1, 0.12, 5.8), Color(0.15, 0.17, 0.12), true)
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
	# Load the real environment meshes before populating the scene. Never let a
	# missing import silently pass as a successful "realism" build.
	_forest_tree_scene = load("res://assets/polyhaven/models/forest_oak/forest_oak.glb") as PackedScene
	_forest_rainforest_scene = load("res://assets/polyhaven/models/jungle_rainforest_tree/jungle_rainforest_tree.glb") as PackedScene
	_forest_fern_scene = load("res://assets/polyhaven/models/tree_fern/tree_fern.glb") as PackedScene
	if _forest_tree_scene == null and _forest_rainforest_scene == null:
		push_error("VISUAL ASSET FAILURE: no imported tree mesh is available.")
	if _forest_fern_scene == null:
		push_error("VISUAL ASSET FAILURE: imported tree fern mesh is unavailable.")

	# Large playable forest: a wide clearing and multiple dense tree belts.
	var rng := RandomNumberGenerator.new()
	rng.seed = 80421
	for i in range(150):
		var x := rng.randf_range(-88.0, 88.0)
		var z := rng.randf_range(-145.0, -12.0)
		# Keep a winding investigation corridor readable, not an empty straight tunnel.
		if absf(x) < 8.5 and z > -54.0:
			continue
		var height := rng.randf_range(6.0, 10.0)
		var radius := rng.randf_range(0.28, 0.52)
		var bark := Color(0.105, 0.073, 0.049).lerp(Color(0.22, 0.15, 0.095), rng.randf() * 0.75)
		var tree_position := Vector3(x, 0.0, z)
		forest_map_points.append(tree_position)
		_add_realistic_forest_tree(i, tree_position, height, radius, bark, rng)

	# Fewer, fuller clumps reduce tiny draw calls while retaining forest cover.
	for i in range(180):
		var x := rng.randf_range(-86.0, 86.0)
		var z := rng.randf_range(-143.0, -8.0)
		if absf(x) < 7.0 and z > -54.0:
			continue
		_add_realistic_forest_fern("ForestFern_%03d" % i, Vector3(x, -0.02, z), rng)

	_add_polyhaven_stumps(rng)
	for i in range(105):
		var x := rng.randf_range(-82.0, 82.0)
		var z := rng.randf_range(-140.0, -10.0)
		_add_forest_rock("ForestRock_%03d" % i, Vector3(x, 0.02, z), rng)
	for i in range(190):
		var debris_position := Vector3(rng.randf_range(-48.0, 48.0), 0.025, rng.randf_range(-110.0, -7.0))
		if absf(debris_position.x) < 5.0 and debris_position.z > -48.0:
			continue
		_build_forest_debris("ForestDebris_%03d" % i, debris_position, rng)


func _build_story_trail() -> void:
	_build_phone_prop("FriendPhone", Vector3(4.2, 0.08, -10.5))
	_set_clue("FriendPhone", 1, "O celular de um dos seus amigos. A tela está rachada. A última mensagem diz: 'não siga as luzes'.")
	_build_jacket_prop("FriendJacket", Vector3(-4.1, 0.08, -15.5))
	_set_clue("FriendJacket", 2, "A jaqueta de um amigo está rasgada e coberta de barro. Há marcas de arrasto no chão.")
	_build_camera_prop("FriendCamera", Vector3(5.8, 0.13, -23.0))
	_set_clue("FriendCamera", 3, "A câmera ainda funciona. A última foto mostra dois olhos brilhando entre as árvores.")
	_build_backpack_prop("FriendBackpack", Vector3(-3.0, 0.08, -31.0))
	_set_clue("FriendBackpack", 4, "Dentro da mochila há um mapa rabiscado. Um X marca uma clareira próxima.")
	_build_corpse(Vector3(2.5, 0.0, -43.0))


func _make_prop_material(color: Color, roughness: float = 0.85, metallic: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.roughness = roughness
	material.metallic = metallic
	return material


func _prop_part(parent: Node3D, part_name: String, dimensions: Vector3, position: Vector3, material: Material, rotation: Vector3 = Vector3.ZERO) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = part_name
	var mesh := BoxMesh.new()
	mesh.size = dimensions
	part.mesh = mesh
	part.position = position
	part.rotation = rotation
	part.material_override = material
	parent.add_child(part)
	return part


func _build_phone_prop(node_name: String, position: Vector3) -> void:
	var root := StaticBody3D.new()
	root.name = node_name
	root.position = position
	root.rotation = Vector3(deg_to_rad(8), deg_to_rad(24), deg_to_rad(82))
	add_child(root)
	_prop_part(root, "MetalFrame", Vector3(0.115, 0.22, 0.012), Vector3.ZERO, _make_prop_material(Color(0.018, 0.022, 0.025), 0.28, 0.72))
	_prop_part(root, "DarkGlass", Vector3(0.101, 0.202, 0.004), Vector3(0, 0, -0.009), _make_prop_material(Color(0.012, 0.025, 0.032), 0.12, 0.18))
	_prop_part(root, "DimScreen", Vector3(0.082, 0.16, 0.002), Vector3(0, 0, -0.012), _make_prop_material(Color(0.12, 0.19, 0.20), 0.2))
	_prop_part(root, "CrackedGlass", Vector3(0.002, 0.09, 0.002), Vector3(0.025, 0.03, -0.015), _make_prop_material(Color(0.55, 0.65, 0.68), 0.15), Vector3(0, 0, 0.42))
	var shape := BoxShape3D.new()
	shape.size = Vector3(0.14, 0.25, 0.04)
	var collision := CollisionShape3D.new()
	collision.shape = shape
	root.add_child(collision)


func _build_backpack_prop(node_name: String, position: Vector3) -> void:
	var root := StaticBody3D.new()
	root.name = node_name
	root.position = position
	root.rotation = Vector3(deg_to_rad(12), deg_to_rad(-28), deg_to_rad(78))
	add_child(root)
	var fabric := _make_prop_material(Color(0.075, 0.13, 0.085), 0.98)
	var dark := _make_prop_material(Color(0.035, 0.065, 0.045), 1.0)
	var trim := _make_prop_material(Color(0.19, 0.16, 0.095), 0.9)
	var metal := _make_prop_material(Color(0.22, 0.23, 0.20), 0.32, 0.7)
	var pack_shell := MeshInstance3D.new()
	var pack_mesh := CapsuleMesh.new()
	pack_mesh.radius = 0.27
	pack_mesh.height = 0.78
	pack_shell.mesh = pack_mesh
	pack_shell.scale = Vector3(1.08, 1.0, 0.62)
	pack_shell.position = Vector3(0, 0.36, 0)
	pack_shell.material_override = fabric
	root.add_child(pack_shell)
	_prop_part(root, "TopLid", Vector3(0.54, 0.16, 0.36), Vector3(0, 0.72, -0.01), dark)
	_prop_part(root, "FrontPocket", Vector3(0.43, 0.27, 0.12), Vector3(0, 0.30, -0.22), dark)
	_prop_part(root, "PocketFlap", Vector3(0.45, 0.09, 0.14), Vector3(0, 0.47, -0.23), trim)
	_prop_part(root, "SidePocketLeft", Vector3(0.13, 0.25, 0.22), Vector3(-0.31, 0.25, 0.02), dark)
	_prop_part(root, "SidePocketRight", Vector3(0.13, 0.25, 0.22), Vector3(0.31, 0.25, 0.02), dark)
	for side in [-1.0, 1.0]:
		_prop_part(root, "ShoulderStrap_%s" % str(side), Vector3(0.12, 0.52, 0.075), Vector3(side * 0.2, 0.32, 0.19), trim, Vector3(0, 0, side * 0.18))
		_prop_part(root, "Buckle_%s" % str(side), Vector3(0.09, 0.045, 0.025), Vector3(side * 0.2, 0.15, 0.235), metal)
	_prop_part(root, "Zipper", Vector3(0.018, 0.42, 0.012), Vector3(0.18, 0.38, -0.286), metal)
	_prop_part(root, "CarryHandle", Vector3(0.22, 0.045, 0.07), Vector3(0, 0.82, 0.02), dark)
	var shape := BoxShape3D.new()
	shape.size = Vector3(0.7, 0.95, 0.52)
	var collision := CollisionShape3D.new()
	collision.shape = shape
	collision.position.y = 0.38
	root.add_child(collision)


func _build_camera_prop(node_name: String, position: Vector3) -> void:
	var root := StaticBody3D.new()
	root.name = node_name
	root.position = position
	root.rotation = Vector3(deg_to_rad(12), deg_to_rad(36), deg_to_rad(18))
	add_child(root)
	var body_mat := _make_prop_material(Color(0.045, 0.052, 0.055), 0.52)
	var rubber := _make_prop_material(Color(0.012, 0.015, 0.016), 0.92)
	_prop_part(root, "CameraBody", Vector3(0.34, 0.23, 0.16), Vector3.ZERO, body_mat)
	_prop_part(root, "Grip", Vector3(0.11, 0.19, 0.17), Vector3(-0.13, 0, 0), rubber)
	var lens := MeshInstance3D.new()
	var lens_mesh := CylinderMesh.new()
	lens_mesh.top_radius = 0.085
	lens_mesh.bottom_radius = 0.10
	lens_mesh.height = 0.11
	lens.mesh = lens_mesh
	lens.position = Vector3(0.04, 0, -0.13)
	lens.rotation.x = deg_to_rad(90)
	lens.material_override = rubber
	root.add_child(lens)
	_prop_part(root, "Viewfinder", Vector3(0.12, 0.055, 0.08), Vector3(0.05, 0.15, 0), rubber)
	_prop_part(root, "ShutterButton", Vector3(0.045, 0.025, 0.04), Vector3(0.12, 0.13, 0.03), _make_prop_material(Color(0.35, 0.08, 0.045), 0.4, 0.2))
	var shape := BoxShape3D.new()
	shape.size = Vector3(0.42, 0.3, 0.3)
	var collision := CollisionShape3D.new()
	collision.shape = shape
	root.add_child(collision)


func _build_jacket_prop(node_name: String, position: Vector3) -> void:
	var root := Node3D.new()
	root.name = node_name
	root.position = position
	root.rotation = Vector3(deg_to_rad(8), deg_to_rad(18), deg_to_rad(76))
	add_child(root)
	var cloth := _make_prop_material(Color(0.18, 0.055, 0.032), 1.0)
	var sleeve := _make_prop_material(Color(0.12, 0.038, 0.025), 1.0)
	_prop_part(root, "JacketTorso", Vector3(0.48, 0.58, 0.19), Vector3(0, 0.28, 0), cloth)
	_prop_part(root, "LeftSleeve", Vector3(0.18, 0.48, 0.17), Vector3(-0.31, 0.22, -0.01), sleeve, Vector3(0, 0, deg_to_rad(-42)))
	_prop_part(root, "RightSleeve", Vector3(0.18, 0.45, 0.17), Vector3(0.31, 0.20, 0.02), sleeve, Vector3(0, 0, deg_to_rad(48)))
	_prop_part(root, "Collar", Vector3(0.24, 0.10, 0.21), Vector3(0, 0.57, 0), sleeve)
	_prop_part(root, "Zipper", Vector3(0.012, 0.40, 0.012), Vector3(0, 0.28, -0.103), _make_prop_material(Color(0.25, 0.23, 0.18), 0.35, 0.6))
	_prop_part(root, "ChestPocket", Vector3(0.14, 0.13, 0.025), Vector3(0.12, 0.39, -0.11), sleeve)
	root.add_to_group("interactable")


func _build_forest_debris(node_name: String, position: Vector3, rng: RandomNumberGenerator) -> void:
	var root := Node3D.new()
	root.name = node_name
	root.position = position
	root.rotation.y = rng.randf_range(0.0, TAU)
	add_child(root)
	var wood := _make_prop_material(Color(0.105, 0.068, 0.038), 1.0)
	for branch in range(rng.randi_range(2, 4)):
		var twig := MeshInstance3D.new()
		var mesh := CylinderMesh.new()
		mesh.top_radius = 0.008
		mesh.bottom_radius = rng.randf_range(0.025, 0.055)
		mesh.height = rng.randf_range(0.45, 1.5)
		mesh.radial_segments = 5
		twig.mesh = mesh
		twig.position = Vector3(rng.randf_range(-0.5, 0.5), 0.04, rng.randf_range(-0.5, 0.5))
		twig.rotation = Vector3(deg_to_rad(82), rng.randf_range(0, TAU), deg_to_rad(rng.randf_range(-20, 20)))
		twig.material_override = wood
		root.add_child(twig)


func _build_corpse(position: Vector3) -> void:
	var body := StaticBody3D.new()
	body.name = "LostFriendBody"
	body.position = position
	body.rotation.y = 0.8
	add_child(body)
	var skin := _make_prop_material(Color(0.27, 0.19, 0.15), 0.92)
	var shirt := _make_prop_material(Color(0.12, 0.045, 0.035), 1.0)
	var pants := _make_prop_material(Color(0.045, 0.065, 0.055), 1.0)
	var boots := _make_prop_material(Color(0.025, 0.022, 0.018), 0.85)
	var torso := MeshInstance3D.new()
	var torso_mesh := CapsuleMesh.new()
	torso_mesh.radius = 0.27
	torso_mesh.height = 0.82
	torso.mesh = torso_mesh
	torso.position = Vector3(0, 0.34, 0)
	torso.rotation.z = deg_to_rad(82)
	torso.material_override = shirt
	body.add_child(torso)
	var pelvis := MeshInstance3D.new()
	var pelvis_mesh := CapsuleMesh.new()
	pelvis_mesh.radius = 0.23
	pelvis_mesh.height = 0.52
	pelvis.mesh = pelvis_mesh
	pelvis.position = Vector3(-0.42, 0.28, 0)
	pelvis.rotation.z = deg_to_rad(78)
	pelvis.material_override = pants
	body.add_child(pelvis)
	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.19
	head_mesh.height = 0.38
	head.mesh = head_mesh
	head.position = Vector3(0.48, 0.19, 0)
	head.material_override = skin
	body.add_child(head)
	var hair := MeshInstance3D.new()
	var hair_mesh := SphereMesh.new()
	hair_mesh.radius = 0.195
	hair_mesh.height = 0.39
	hair.mesh = hair_mesh
	hair.position = Vector3(0.49, 0.29, 0)
	hair.material_override = _make_prop_material(Color(0.025, 0.018, 0.014), 1.0)
	body.add_child(hair)
	for side in [-1.0, 1.0]:
		var arm := MeshInstance3D.new()
		var arm_mesh := CapsuleMesh.new()
		arm_mesh.radius = 0.085
		arm_mesh.height = 0.64
		arm.mesh = arm_mesh
		arm.position = Vector3(0.03, 0.23, side * 0.34)
		arm.rotation = Vector3(side * deg_to_rad(22), 0, deg_to_rad(68 * side))
		arm.material_override = shirt
		body.add_child(arm)
		var hand := MeshInstance3D.new()
		var hand_mesh := SphereMesh.new()
		hand_mesh.radius = 0.075
		hand.mesh = hand_mesh
		hand.position = Vector3(0.25, 0.12, side * 0.48)
		hand.material_override = skin
		body.add_child(hand)
		var leg := MeshInstance3D.new()
		var leg_mesh := CapsuleMesh.new()
		leg_mesh.radius = 0.11
		leg_mesh.height = 0.72
		leg.mesh = leg_mesh
		leg.position = Vector3(-0.58, 0.22, side * 0.13)
		leg.rotation.z = deg_to_rad(82 + side * 7)
		leg.material_override = pants
		body.add_child(leg)
		var boot := MeshInstance3D.new()
		var boot_mesh := BoxMesh.new()
		boot_mesh.size = Vector3(0.28, 0.14, 0.16)
		boot.mesh = boot_mesh
		boot.position = Vector3(-0.91, 0.11, side * 0.14)
		boot.material_override = boots
		body.add_child(boot)
	var collision := CollisionShape3D.new()
	var shape := SphereShape3D.new()
	shape.radius = 0.95
	collision.shape = shape
	collision.position = Vector3(-0.1, 0.28, 0)
	body.add_child(collision)
	body.add_to_group("interactable")
	body.set_meta("clue_number", 5)
	body.set_meta("interaction_text", "É um dos seus amigos. Você reconhece a pulseira. Há pegadas pequenas ao redor do corpo... e algo observava daqui.")


func _set_clue(node_name: String, clue_number: int, clue_text: String) -> void:
	var clue := get_node_or_null(node_name)
	if clue:
		clue.add_to_group("interactable")
		clue.set_meta("clue_number", clue_number)
		clue.set_meta("interaction_text", clue_text)


func _add_realistic_forest_tree(index: int, base: Vector3, fallback_height: float, radius: float, bark: Color, rng: RandomNumberGenerator) -> void:
	if _forest_tree_scene == null and ResourceLoader.exists("res://assets/polyhaven/models/forest_oak/forest_oak.glb"):
		_forest_tree_scene = load("res://assets/polyhaven/models/forest_oak/forest_oak.glb") as PackedScene
	if _forest_rainforest_scene == null and ResourceLoader.exists("res://assets/polyhaven/models/jungle_rainforest_tree/jungle_rainforest_tree.glb"):
		_forest_rainforest_scene = load("res://assets/polyhaven/models/jungle_rainforest_tree/jungle_rainforest_tree.glb") as PackedScene
	var use_rainforest := _forest_rainforest_scene != null and (index % 2 == 0 or _forest_tree_scene == null)
	var source_scene: PackedScene = _forest_rainforest_scene if use_rainforest else _forest_tree_scene
	if source_scene == null:
		_add_forest_trunk(index, base, fallback_height, radius, bark, rng)
		_add_forest_crown(index, base + Vector3(0.0, fallback_height * 0.72, 0.0), rng)
		_add_forest_roots(index, base, radius, rng)
		return

	var tree_body := StaticBody3D.new()
	tree_body.name = "PhotorealisticForestTree_%02d" % index
	tree_body.position = base
	tree_body.rotation.y = rng.randf_range(0.0, TAU)
	var tree := source_scene.instantiate() as Node3D
	if tree == null:
		tree_body.queue_free()
		return
	# The rainforest GLB is 1.89 m tall; the oak source is 22.46 m.
	# Normalize both real meshes to the designed 6–10 m canopy height.
	var source_height := 1.89 if use_rainforest else 22.46
	var size := fallback_height / source_height * rng.randf_range(0.94, 1.06)
	tree.scale = Vector3.ONE * size
	tree_body.add_child(tree)
	var collision := CollisionShape3D.new()
	var shape := CylinderShape3D.new()
	shape.radius = radius * 1.15
	shape.height = fallback_height * 1.06
	collision.shape = shape
	collision.position.y = fallback_height * 0.53
	tree_body.add_child(collision)
	add_child(tree_body)


func _add_realistic_forest_fern(node_name: String, position: Vector3, rng: RandomNumberGenerator) -> void:
	if _forest_fern_scene == null and ResourceLoader.exists("res://assets/polyhaven/models/tree_fern/tree_fern.glb"):
		_forest_fern_scene = load("res://assets/polyhaven/models/tree_fern/tree_fern.glb") as PackedScene
	if _forest_fern_scene == null:
		_add_undergrowth(node_name, position, rng)
		return
	var fern := _forest_fern_scene.instantiate() as Node3D
	if fern == null:
		_add_undergrowth(node_name, position, rng)
		return
	fern.name = node_name
	fern.position = position
	fern.rotation.y = rng.randf_range(0.0, TAU)
	var size := rng.randf_range(0.48, 0.78)
	fern.scale = Vector3.ONE * size
	add_child(fern)


func _add_polyhaven_stumps(rng: RandomNumberGenerator) -> void:
	# Load the exact format downloaded by the asset pipeline; avoid probing absent files.
	var stump_path := "res://assets/polyhaven/models/forest_stump/forest_stump.gltf"
	if not ResourceLoader.exists(stump_path):
		stump_path = "res://assets/polyhaven/models/forest_stump/forest_stump.glb"
	if not ResourceLoader.exists(stump_path):
		push_warning("Scanned stump asset was not found; continuing with the forest blockout.")
		return
	var stump_scene := load(stump_path) as PackedScene
	if stump_scene == null:
		push_warning("Scanned stump asset could not be imported; continuing with the forest blockout.")
		return
	for i in range(5):
		var stump := stump_scene.instantiate() as Node3D
		stump.name = "ScannedForestStump_%02d" % i
		stump.position = Vector3(rng.randf_range(-82.0, 82.0), 0.0, rng.randf_range(-140.0, -12.0))
		stump.rotation.y = rng.randf_range(0.0, TAU)
		var size := rng.randf_range(0.72, 1.05)
		stump.scale = Vector3.ONE * size
		add_child(stump)


func _add_forest_trunk(index: int, base: Vector3, height: float, radius: float, bark: Color, rng: RandomNumberGenerator) -> void:
	var root := StaticBody3D.new()
	root.name = "ForestTrunk_%d" % index
	root.position = base + Vector3(0.0, height * 0.5, 0.0)
	root.rotation.y = rng.randf_range(-0.12, 0.12)
	add_child(root)
	var trunk := MeshInstance3D.new()
	var mesh := CylinderMesh.new()
	mesh.top_radius = radius * rng.randf_range(0.48, 0.68)
	mesh.bottom_radius = radius * 1.35
	mesh.height = height
	mesh.radial_segments = 9
	trunk.mesh = mesh
	var material := StandardMaterial3D.new()
	material.albedo_color = bark
	material.roughness = 1.0
	material.metallic = 0.0
	_apply_pbr_maps(material, "bark_brown", 2.4)
	trunk.material_override = material
	root.add_child(trunk)
	var collision := CollisionShape3D.new()
	var shape := CylinderShape3D.new()
	shape.radius = radius
	shape.height = height
	collision.shape = shape
	root.add_child(collision)

	# Subtle bark ridges add variation without expensive textures.
	for ridge in range(3):
		var ridge_mesh := MeshInstance3D.new()
		var ridge_shape := CylinderMesh.new()
		ridge_shape.top_radius = radius * 0.12
		ridge_shape.bottom_radius = radius * 0.16
		ridge_shape.height = height * rng.randf_range(0.55, 0.82)
		ridge_shape.radial_segments = 5
		ridge_mesh.mesh = ridge_shape
		ridge_mesh.position = Vector3(rng.randf_range(-radius * 0.55, radius * 0.55), rng.randf_range(-0.05, 0.08), rng.randf_range(-radius * 0.55, radius * 0.55))
		var ridge_mat := StandardMaterial3D.new()
		ridge_mat.albedo_color = bark.darkened(0.24)
		ridge_mat.roughness = 1.0
		ridge_mesh.material_override = ridge_mat
		root.add_child(ridge_mesh)


func _add_forest_crown(index: int, center: Vector3, rng: RandomNumberGenerator) -> void:
	var greens := [
		Color(0.035, 0.105, 0.055),
		Color(0.055, 0.145, 0.072),
		Color(0.075, 0.17, 0.085),
		Color(0.045, 0.12, 0.065)
	]
	for cluster in range(7):
		var crown := MeshInstance3D.new()
		var mesh := SphereMesh.new()
		var scale := rng.randf_range(1.15, 2.0)
		mesh.radius = scale
		mesh.height = scale * 1.65
		mesh.radial_segments = 9
		mesh.rings = 6
		crown.mesh = mesh
		crown.position = center + Vector3(rng.randf_range(-1.45, 1.45), rng.randf_range(-0.65, 1.15), rng.randf_range(-1.35, 1.35))
		crown.scale = Vector3(rng.randf_range(0.85, 1.35), rng.randf_range(0.65, 1.0), rng.randf_range(0.85, 1.3))
		var material := StandardMaterial3D.new()
		material.albedo_color = greens[rng.randi_range(0, greens.size() - 1)]
		material.roughness = 1.0
		material.cull_mode = BaseMaterial3D.CULL_DISABLED
		_apply_pbr_maps(material, "leafy_grass", 1.35)
		crown.material_override = material
		crown.name = "Canopy_%d_%d" % [index, cluster]
		add_child(crown)


func _add_forest_roots(index: int, base: Vector3, radius: float, rng: RandomNumberGenerator) -> void:
	for root_index in range(3):
		var angle := TAU * float(root_index) / 3.0 + rng.randf_range(-0.25, 0.25)
		var length := rng.randf_range(0.75, 1.35)
		var root := MeshInstance3D.new()
		var mesh := CylinderMesh.new()
		mesh.top_radius = radius * 0.12
		mesh.bottom_radius = radius * 0.48
		mesh.height = length
		mesh.radial_segments = 6
		root.mesh = mesh
		root.position = base + Vector3(cos(angle) * length * 0.42, 0.09, sin(angle) * length * 0.42)
		root.rotation = Vector3(0.0, -angle, deg_to_rad(66.0))
		var material := StandardMaterial3D.new()
		material.albedo_color = Color(0.12, 0.075, 0.045)
		material.roughness = 1.0
		root.material_override = material
		root.name = "ExposedRoot_%d_%d" % [index, root_index]
		add_child(root)


func _add_undergrowth(node_name: String, position: Vector3, rng: RandomNumberGenerator) -> void:
	var clump := Node3D.new()
	clump.name = node_name
	clump.position = position
	add_child(clump)
	var leaf_colors := [Color(0.035, 0.105, 0.045), Color(0.06, 0.16, 0.065), Color(0.11, 0.19, 0.075)]
	for leaf in range(4):
		var blade := MeshInstance3D.new()
		var mesh := CylinderMesh.new()
		mesh.bottom_radius = rng.randf_range(0.09, 0.17)
		mesh.top_radius = 0.008
		mesh.height = rng.randf_range(0.28, 0.72)
		mesh.radial_segments = 5
		blade.mesh = mesh
		blade.position = Vector3(rng.randf_range(-0.22, 0.22), mesh.height * 0.42, rng.randf_range(-0.22, 0.22))
		blade.rotation = Vector3(rng.randf_range(-0.32, 0.32), rng.randf_range(0.0, TAU), rng.randf_range(-0.38, 0.38))
		var material := StandardMaterial3D.new()
		material.albedo_color = leaf_colors[rng.randi_range(0, leaf_colors.size() - 1)]
		material.roughness = 1.0
		material.cull_mode = BaseMaterial3D.CULL_DISABLED
		_apply_pbr_maps(material, "leafy_grass", 0.85)
		blade.material_override = material
		clump.add_child(blade)


func _add_forest_rock(node_name: String, position: Vector3, rng: RandomNumberGenerator) -> void:
	var rock := MeshInstance3D.new()
	var mesh := SphereMesh.new()
	mesh.radius = rng.randf_range(0.22, 0.48)
	mesh.height = mesh.radius * 1.15
	mesh.radial_segments = 7
	mesh.rings = 4
	rock.mesh = mesh
	rock.position = position
	rock.scale = Vector3(rng.randf_range(1.0, 1.7), rng.randf_range(0.45, 0.8), rng.randf_range(0.9, 1.5))
	rock.rotation.y = rng.randf_range(0.0, TAU)
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.105, 0.105, 0.095).lerp(Color(0.19, 0.18, 0.15), rng.randf())
	material.roughness = 1.0
	rock.material_override = material
	rock.name = node_name
	add_child(rock)

func _build_ground_layers() -> void:
	# Irregular wet-mud patches break up the single flat green ground surface.
	var rng := RandomNumberGenerator.new()
	rng.seed = 19027
	var mud_material := _make_pbr_material("mud_forest", 2.2)
	var leaf_litter_material := _make_pbr_material("forest_ground", 5.5)
	if leaf_litter_material == null:
		leaf_litter_material = _make_ground_fallback_material()
	for i in range(34):
		var patch := MeshInstance3D.new()
		patch.name = "ForestFloorDetail_%02d" % i
		var plane := PlaneMesh.new()
		plane.size = Vector2(rng.randf_range(3.0, 8.0), rng.randf_range(2.0, 6.0))
		patch.mesh = plane
		patch.position = Vector3(rng.randf_range(-22.0, 22.0), -0.035 + float(i) * 0.0002, rng.randf_range(-52.0, 8.0))
		patch.rotation.y = rng.randf_range(0.0, TAU)
		if i % 3 == 0 and mud_material != null:
			patch.material_override = mud_material
		else:
			patch.material_override = leaf_litter_material
		add_child(patch)


# Fallback is earthy so missing PBR downloads never expose a grey terrain.
func _make_ground_fallback_material() -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.19, 0.145, 0.095, 1.0)
	material.roughness = 1.0
	material.uv1_scale = Vector3(38.0, 38.0, 1.0)
	var noise := FastNoiseLite.new()
	noise.noise_type = FastNoiseLite.TYPE_SIMPLEX
	noise.frequency = 0.045
	noise.fractal_octaves = 4
	var noise_texture := NoiseTexture2D.new()
	noise_texture.noise = noise
	noise_texture.width = 512
	noise_texture.height = 512
	noise_texture.seamless = true
	material.albedo_texture = noise_texture
	material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	return material


func _make_pbr_material(asset_name: String, tiling: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	_apply_pbr_maps(material, asset_name, tiling)
	if material.albedo_texture == null:
		return null
	return material


func _apply_pbr_maps(material: StandardMaterial3D, asset_name: String, tiling: float) -> void:
	var folder := "res://assets/polyhaven/%s/" % asset_name
	var diffuse_path := folder + asset_name + "_diff.jpg"
	var rough_path := folder + asset_name + "_rough.jpg"
	var normal_path := folder + asset_name + "_nor_gl.jpg"
	var diffuse: Texture2D = _cached_pbr_texture(diffuse_path)
	if diffuse == null:
		return
	material.albedo_texture = diffuse
	material.roughness = 1.0
	var rough: Texture2D = _cached_pbr_texture(rough_path)
	if rough:
		material.roughness_texture = rough
	var normal: Texture2D = _cached_pbr_texture(normal_path)
	if normal:
		material.normal_enabled = true
		material.normal_texture = normal
		material.normal_scale = 0.72
	material.uv1_scale = Vector3(tiling, tiling, 1.0)
	material.texture_filter = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC


func _cached_pbr_texture(path: String) -> Texture2D:
	if _pbr_texture_cache.has(path):
		return _pbr_texture_cache[path] as Texture2D
	var texture := load(path) as Texture2D
	_pbr_texture_cache[path] = texture
	return texture


func _build_ui() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var panel := ColorRect.new()
	panel.color = Color(0.015, 0.02, 0.025, 0.62)
	panel.position = Vector2(24, 24)
	panel.size = Vector2(760, 122)
	layer.add_child(panel)

	message_label = Label.new()
	message_label.position = Vector2(42, 35)
	message_label.size = Vector2(720, 48)
	message_label.add_theme_font_size_override("font_size", 22)
	message_label.add_theme_color_override("font_color", Color(0.92, 0.91, 0.84))
	layer.add_child(message_label)

	objective_label = Label.new()
	objective_label.position = Vector2(42, 83)
	objective_label.size = Vector2(720, 28)
	objective_label.add_theme_font_size_override("font_size", 16)
	objective_label.add_theme_color_override("font_color", Color(0.75, 0.82, 0.72))
	layer.add_child(objective_label)

	hint_label = Label.new()
	hint_label.anchor_left = 0.5
	hint_label.anchor_top = 1.0
	hint_label.anchor_right = 0.5
	hint_label.anchor_bottom = 1.0
	hint_label.offset_left = -250
	hint_label.offset_top = -64
	hint_label.offset_right = 250
	hint_label.offset_bottom = -24
	hint_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint_label.add_theme_font_size_override("font_size", 16)
	hint_label.add_theme_color_override("font_color", Color(0.95, 0.9, 0.75))
	layer.add_child(hint_label)

	var map_panel := PanelContainer.new()
	map_panel.name = "TrailMiniMapPanel"
	map_panel.anchor_left = 1.0
	map_panel.anchor_right = 1.0
	map_panel.offset_left = -252
	map_panel.offset_right = -22
	map_panel.offset_top = 24
	map_panel.offset_bottom = 220
	var map_style := StyleBoxFlat.new()
	map_style.bg_color = Color(0.012, 0.022, 0.02, 0.84)
	map_style.border_color = Color(0.38, 0.46, 0.35, 0.8)
	map_style.set_border_width_all(1)
	map_style.set_corner_radius_all(8)
	map_style.content_margin_left = 12.0
	map_style.content_margin_right = 12.0
	map_style.content_margin_top = 9.0
	map_style.content_margin_bottom = 9.0
	map_panel.add_theme_stylebox_override("panel", map_style)
	layer.add_child(map_panel)
	var minimap := TrailMiniMap.new()
	minimap.name = "TrailMiniMap"
	minimap.world = self
	minimap.custom_minimum_size = Vector2(208, 148)
	map_panel.add_child(minimap)
	map_label = Label.new()
	map_label.name = "TrailMiniMapStatus"
	map_label.text = "MAPA DE EXPLORAÇÃO  •  PISTAS 0/5"
	map_label.add_theme_font_size_override("font_size", 11)
	map_label.add_theme_color_override("font_color", Color(0.82, 0.88, 0.77))
	map_panel.add_child(map_label)

	if OS.has_feature("web"):
		hint_label.text = "Toque nos controles • Arraste o lado direito para olhar"
		_build_touch_controls(layer)
	else:
		hint_label.text = "WASD mover  •  Mouse olhar  •  Shift correr  •  F lanterna  •  E examinar"

func _build_touch_controls(layer: CanvasLayer) -> void:
	var controls := Control.new()
	controls.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	controls.mouse_filter = Control.MOUSE_FILTER_PASS
	layer.add_child(controls)

	_add_touch_button(controls, "▲", "move_forward", Vector2(82, -194))
	_add_touch_button(controls, "▼", "move_back", Vector2(82, -66))
	_add_touch_button(controls, "◀", "move_left", Vector2(18, -130))
	_add_touch_button(controls, "▶", "move_right", Vector2(146, -130))
	_add_touch_button(controls, "CORRER", "sprint", Vector2(18, -222), Vector2(104, 48))
	_add_touch_button(controls, "LUZ", "toggle_flashlight", Vector2(-142, -132), Vector2(112, 54), true)
	_add_touch_button(controls, "OLHAR/EXAMINAR", "interact", Vector2(-170, -66), Vector2(140, 54), true)

func _add_touch_button(parent: Control, caption: String, action: String, offset: Vector2, button_size: Vector2 = Vector2(60, 60), right_side: bool = false) -> void:
	var button := Button.new()
	button.text = caption
	button.size = button_size
	button.anchor_top = 1.0
	button.anchor_bottom = 1.0
	if right_side:
		button.anchor_left = 1.0
		button.anchor_right = 1.0
		button.offset_left = offset.x
		button.offset_right = offset.x + button_size.x
	else:
		button.anchor_left = 0.0
		button.anchor_right = 0.0
		button.offset_left = offset.x
		button.offset_right = offset.x + button_size.x
	button.offset_top = offset.y
	button.offset_bottom = offset.y + button_size.y
	button.add_theme_font_size_override("font_size", 16)
	button.modulate = Color(1, 1, 1, 0.88)
	button.button_down.connect(_press_touch_action.bind(action))
	button.button_up.connect(_release_touch_action.bind(action))
	parent.add_child(button)

func _press_touch_action(action: String) -> void:
	Input.action_press(action)

func _release_touch_action(action: String) -> void:
	Input.action_release(action)

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact"):
		_try_interact()

func _create_corpse_zone() -> void:
	corpse_zone = Area3D.new()
	corpse_zone.name = "CurupiraAppearanceTrigger"
	corpse_zone.position = Vector3(2.5, 1.0, -39.0)
	var shape := SphereShape3D.new()
	shape.radius = 7.0
	var collision := CollisionShape3D.new()
	collision.shape = shape
	corpse_zone.add_child(collision)
	corpse_zone.body_entered.connect(_on_corpse_zone_entered)
	add_child(corpse_zone)


func _on_corpse_zone_entered(body: Node3D) -> void:
	if body.name != "Player" or curupira_shown:
		return
	curupira_shown = true
	_show_curupira_figure()
	message_label.text = "Você sente que não está sozinho..."
	objective_label.text = "OBJETIVO  •  Examine o corpo. Depois siga as pegadas para a mata."


func _show_curupira_figure() -> void:
	var figure := Node3D.new()
	figure.name = "CurupiraVulto"
	figure.position = Vector3(6.0, 0.0, -51.0)
	figure.rotation.y = PI
	add_child(figure)
	var shadow_material := StandardMaterial3D.new()
	shadow_material.albedo_color = Color(0.025, 0.012, 0.018)
	shadow_material.roughness = 1.0
	var torso := MeshInstance3D.new()
	var torso_mesh := CapsuleMesh.new()
	torso_mesh.radius = 0.24
	torso_mesh.height = 1.25
	torso.mesh = torso_mesh
	torso.position.y = 1.0
	torso.material_override = shadow_material
	figure.add_child(torso)
	var head := MeshInstance3D.new()
	var head_mesh := SphereMesh.new()
	head_mesh.radius = 0.23
	head_mesh.height = 0.46
	head.mesh = head_mesh
	head.position.y = 1.78
	head.material_override = shadow_material
	figure.add_child(head)
	var eyes := MeshInstance3D.new()
	var eye_mesh := BoxMesh.new()
	eye_mesh.size = Vector3(0.18, 0.045, 0.035)
	eyes.mesh = eye_mesh
	eyes.position = Vector3(0.0, 1.8, -0.205)
	var eye_material := StandardMaterial3D.new()
	eye_material.albedo_color = Color(0.72, 0.08, 0.025)
	eye_material.emission_enabled = true
	eye_material.emission = Color(0.5, 0.025, 0.005)
	eyes.material_override = eye_material
	figure.add_child(eyes)
	_show_message("Um rosto entre as árvores... algo correu para a escuridão!", 4.0)
	await get_tree().create_timer(1.6).timeout
	if is_instance_valid(figure):
		figure.queue_free()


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
		objective_label.text = "OBJETIVO  •  Procure os pertences perto do acampamento."
		if is_instance_valid(map_label):
			map_label.text = "MAPA DA TRILHA\\nVOCÊ  ●\\nACAMPAMENTO  ✓\\nPISTAS  0/5\\nCLAREIRA  ?"
		_show_message("Ninguém responde. Há objetos espalhados perto das barracas...", 6.0)

func _add_box(node_name: String, pos: Vector3, size: Vector3, color: Color, collision: bool, rot: Vector3 = Vector3.ZERO) -> void:
	_add_box_rotated(node_name, pos, size, color, rot, collision)

func _add_box_rotated(node_name: String, pos: Vector3, size: Vector3, color: Color, rot: Vector3, collision: bool) -> void:
	var root: Node3D
	if collision:
		root = StaticBody3D.new()
	else:
		root = Node3D.new()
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
	var to := from + (-camera.global_transform.basis.z * 3.5)
	var query := PhysicsRayQueryParameters3D.create(from, to)
	query.exclude = [get_node("Player").get_rid()]
	var hit := get_world_3d().direct_space_state.intersect_ray(query)
	if hit.is_empty():
		return
	var target := hit.collider as Node
	if target != null and target.is_in_group("interactable"):
		var clue_number := int(target.get_meta("clue_number", 0))
		var clue_text := str(target.get_meta("interaction_text", "Você encontrou uma pista."))
		if clue_number > 0 and not target.has_meta("already_examined"):
			target.set_meta("already_examined", true)
			clues_found += 1
		message_label.text = clue_text
		if clues_found < 5:
			objective_label.text = "PISTAS  •  %d/5 encontradas. Siga os objetos deixados na trilha." % clues_found
			if is_instance_valid(map_label):
				map_label.text = "MAPA DA TRILHA\nACAMPAMENTO  ✓\n       │\n   PISTAS  %d/5\n       │\n   CLAREIRA  X" % clues_found
		else:
			objective_label.text = "OBJETIVO  •  Siga as pegadas para dentro da mata."
			if is_instance_valid(map_label):
				map_label.text = "MAPA DA TRILHA\nACAMPAMENTO  ✓\n       │\n   PISTAS  5/5 ✓\n       │\n   CLAREIRA  ●"
