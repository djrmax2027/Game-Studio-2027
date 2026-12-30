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
	if not OS.has_feature("web"):
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	# Realtime spotlight shadows cause a large GPU cost in WebGL and on phones.
	flashlight.shadow_enabled = GraphicsQuality.allow_realtime_shadows()
	if GraphicsQuality.is_lightweight_profile():
		flashlight.spot_range = 34.0
		flashlight.spot_angle = 52.0
		flashlight.light_energy = 13.0
	else:
		flashlight.spot_range = 48.0
		flashlight.spot_angle = 46.0
		flashlight.light_energy = 18.0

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
