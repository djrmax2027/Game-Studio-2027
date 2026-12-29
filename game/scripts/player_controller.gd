extends CharacterBody3D
## Mobile-first first-person controller for Android, iOS and mobile Web.

@export var walk_speed: float = 3.6
@export var sprint_speed: float = 5.8
@export var mouse_sensitivity: float = 0.002
@export var touch_sensitivity: float = 0.004
@export var gravity: float = 18.0

@onready var camera: Camera3D = $Camera3D
@onready var flashlight: SpotLight3D = $Camera3D/Flashlight

var camera_pitch: float = 0.0
var touch_actions: Dictionary = {}

func _input(event: InputEvent) -> void:
	# Touch camera control: swipe on the open right/middle area.
	# The lower edge is reserved for the on-screen action buttons.
	if event is InputEventScreenDrag:
		var viewport_size := get_viewport().get_visible_rect().size
		var in_look_area := event.position.x > viewport_size.x * 0.40
		var above_action_row := event.position.y < viewport_size.y - 150.0
		if in_look_area and above_action_row:
			_rotate_camera(event.relative, touch_sensitivity)

func _unhandled_input(event: InputEvent) -> void:
	# Mouse support remains useful when previewing in the editor, but is not
	# required by either mobile target.
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		_rotate_camera(event.relative, mouse_sensitivity)

	if event.is_action_pressed("ui_cancel") and not _is_touch_device():
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event is InputEventMouseButton and event.pressed and not _is_touch_device():
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _rotate_camera(relative_motion: Vector2, sensitivity: float) -> void:
	rotate_y(-relative_motion.x * sensitivity)
	camera_pitch = clampf(
		camera_pitch - relative_motion.y * sensitivity,
		deg_to_rad(-82.0),
		deg_to_rad(82.0)
	)
	camera.rotation.x = camera_pitch

func _is_touch_device() -> bool:
	return OS.has_feature("android") or OS.has_feature("ios") or DisplayServer.is_touchscreen_available()

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("toggle_flashlight"):
		flashlight.visible = not flashlight.visible

func set_touch_action(action: String, pressed: bool) -> void:
	touch_actions[action] = pressed

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y -= gravity * delta
	else:
		velocity.y = 0.0

	# Combine physical keyboard/gamepad input with explicit mobile touch states.
	var input_vector := Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	if touch_actions.get("move_left", false):
		input_vector.x -= 1.0
	if touch_actions.get("move_right", false):
		input_vector.x += 1.0
	if touch_actions.get("move_forward", false):
		input_vector.y -= 1.0
	if touch_actions.get("move_back", false):
		input_vector.y += 1.0
	input_vector = input_vector.limit_length(1.0)
	var direction := (global_transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
	var current_speed := sprint_speed if (Input.is_action_pressed("sprint") or touch_actions.get("sprint", false)) else walk_speed
	if direction.length() > 0.0:
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, walk_speed * 6.0 * delta)
		velocity.z = move_toward(velocity.z, 0.0, walk_speed * 6.0 * delta)
	move_and_slide()
