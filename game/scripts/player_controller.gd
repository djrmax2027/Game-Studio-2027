extends CharacterBody3D
## Simple first-person controller for the opening campsite prototype.

@export var walk_speed: float = 3.6
@export var sprint_speed: float = 5.8
@export var mouse_sensitivity: float = 0.002
@export var gravity: float = 18.0

@onready var camera: Camera3D = $Camera3D
@onready var flashlight: SpotLight3D = $Camera3D/Flashlight

var camera_pitch: float = 0.0

func _ready() -> void:
	_create_flashlight_beam()
	if not OS.has_feature("web"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _input(event: InputEvent) -> void:
	# On phones, drag on the right half of the screen to look around.
	if event is InputEventScreenDrag and OS.has_feature("web"):
		if event.position.x > get_viewport().get_visible_rect().size.x * 0.42:
			rotate_y(-event.relative.x * mouse_sensitivity * 1.8)
			camera_pitch = clampf(
				camera_pitch - event.relative.y * mouse_sensitivity * 1.8,
				deg_to_rad(-82.0),
				deg_to_rad(82.0)
			)
			camera.rotation.x = camera_pitch

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		camera_pitch = clampf(
			camera_pitch - event.relative.y * mouse_sensitivity,
			deg_to_rad(-82.0),
			deg_to_rad(82.0)
		)
		camera.rotation.x = camera_pitch

	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_flashlight"):
		flashlight.visible = not flashlight.visible
		var beam := camera.get_node_or_null("FlashlightBeam")
		if beam:
			beam.visible = flashlight.visible

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0

	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction := (global_transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
	var current_speed := sprint_speed if Input.is_action_pressed("sprint") else walk_speed
	if direction.length() > 0.0:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, walk_speed * 6.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, walk_speed * 6.0 * delta)
	move_and_slide()


func _create_flashlight_beam() -> void:
	# A subtle translucent cone makes the light path visible in the air.
	# Its narrow end starts at the flashlight; it widens farther ahead.
	var beam := MeshInstance3D.new()
	beam.name = "FlashlightBeam"
	var cone := CylinderMesh.new()
	cone.top_radius = 5.2
	cone.bottom_radius = 0.025
	cone.height = 42.0
	cone.radial_segments = 40
	cone.rings = 12
	beam.mesh = cone
	beam.position = Vector3(0.18, -0.12, -21.0)
	beam.rotation.x = deg_to_rad(-90.0)

	var shader := Shader.new()
	shader.code = """
shader_type spatial;
render_mode unshaded, blend_mix, depth_draw_never, cull_disabled;

void fragment() {
	float along_beam = UV.y;
	float fade_in = smoothstep(0.02, 0.22, along_beam);
	float fade_out = 1.0 - smoothstep(0.72, 1.0, along_beam);
	float edge_fade = smoothstep(0.0, 0.18, UV.x) * (1.0 - smoothstep(0.82, 1.0, UV.x));
	ALBEDO = vec3(1.0, 0.88, 0.66);
	ALPHA = 0.075 * fade_in * fade_out * max(edge_fade, 0.25);
}
"""
	var material := ShaderMaterial.new()
	material.shader = shader
	beam.material_override = material
	camera.add_child(beam)
