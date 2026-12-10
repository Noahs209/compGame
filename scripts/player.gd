extends CharacterBody2D

@export var speed: float = 250.0
@export var stop_distance: float = 4.0
@export var turn_speed: float = 12.0  # Set to 0.0 for instant snapping


func _physics_process(delta: float) -> void:
	var mouse_pos: Vector2 = get_global_mouse_position()
	var desired_angle: float = (mouse_pos - global_position).angle()

	if turn_speed > 0.0:
		rotation = lerp_angle(rotation, desired_angle, minf(turn_speed * delta, 1.0))
	else:
		rotation = desired_angle

	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		var to_target: Vector2 = mouse_pos - global_position
		if to_target.length() > stop_distance:
			velocity = to_target.normalized() * speed
		else:
			velocity = Vector2.ZERO
	else:
		velocity = Vector2.ZERO

	move_and_slide()
