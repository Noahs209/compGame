extends CharacterBody2D

@export var speed: float = 300.0
@export var stop_distance: float = 5.0

func _physics_process(_delta: float) -> void:
	var mouse_pos = get_global_mouse_position()
	look_at(mouse_pos)
	
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and global_position.distance_to(mouse_pos) > stop_distance:
		var direction = global_position.direction_to(mouse_pos)
		velocity = direction * speed
	else:
		velocity = Vector2.ZERO
		
	move_and_slide()
