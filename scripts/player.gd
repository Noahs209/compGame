extends CharacterBody3D

@export var move_speed: float = 6.0
@export var turn_speed: float = 3.0   # radians per second
@export var dead_zone: float = 0.1    # fraction of the way from center to edge


func _ready() -> void:
	# Keep the cursor visible but trapped inside the window
	Input.mouse_mode = Input.MOUSE_MODE_CONFINED

func _exit_tree() -> void:
	# Runs when the player is removed, including on a scene change
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _unhandled_input(event: InputEvent) -> void:
	# Esc frees the mouse
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	# Clicking captures it again
	elif event is InputEventMouseButton and event.pressed:
		Input.mouse_mode = Input.MOUSE_MODE_CONFINED


func _physics_process(delta: float) -> void:
	var steer := get_mouse_steering()

	# Mouse left/right: spin
	rotate_y(-steer.x * turn_speed * delta)

	# Mouse up/down: move forward/backward
	var forward := -global_basis.z
	var move := -steer.y * move_speed
	velocity.x = forward.x * move
	velocity.z = forward.z * move

	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	move_and_slide()


# Returns x and y from -1 to 1, based on the mouse's offset from screen center
func get_mouse_steering() -> Vector2:
	if Input.mouse_mode != Input.MOUSE_MODE_CONFINED:
		return Vector2.ZERO

	var half_size := get_viewport().get_visible_rect().size / 2.0
	var offset := (get_viewport().get_mouse_position() - half_size) / half_size

	return Vector2(apply_dead_zone(offset.x), apply_dead_zone(offset.y))


func apply_dead_zone(value: float) -> float:
	if absf(value) < dead_zone:
		return 0.0
	# Rescale so speed ramps up smoothly from the edge of the dead zone
	var strength := (absf(value) - dead_zone) / (1.0 - dead_zone)
	return signf(value) * minf(strength, 1.0)
