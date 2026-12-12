extends CharacterBody2D

@export var min_speed: float = 50.0
@export var max_speed: float = 100.0

var speed: float
var player: Node2D

func _ready() -> void:
	speed = randf_range(min_speed, max_speed)
	player = get_tree().get_first_node_in_group("player")


func _physics_process(_delta: float) -> void:
	if player == null or not is_instance_valid(player):
		velocity = Vector2.ZERO
		return

	var direction := global_position.direction_to(player.global_position)
	velocity = direction * speed
	move_and_slide()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameState.take_damage()
		if GameState.health <= 0:
			get_tree().change_scene_to_file.call_deferred("res://scenes/death_screen.tscn")
		else:
			queue_free()
