extends Node2D

@export var enemy_scene: PackedScene   # drag enemy.tscn here
@export var max_enemies: int = 15      # optional cap

@onready var spawn_points: Array[Node] = $spawnPoints.get_children()
@onready var start_delay: Timer = $startDelay
@onready var spawn_timer: Timer = $spawnTimer

func _ready() -> void:
	GameState.reset()
	start_delay.timeout.connect(_on_start_delay_timeout)
	spawn_timer.timeout.connect(_on_spawn_timer_timeout)
	$HUD.set_countdown_timer(start_delay)


func _on_start_delay_timeout() -> void:
	spawn_timer.start()
	_spawn_enemy()  # first enemy right away


func _on_spawn_timer_timeout() -> void:
	_spawn_enemy()

func _spawn_enemy() -> void:
	if enemy_scene == null or spawn_points.is_empty():
		return
	if get_tree().get_nodes_in_group("enemy").size() >= max_enemies:
		return

	var enemy := enemy_scene.instantiate()
	enemy.global_position = spawn_points.pick_random().global_position
	add_child(enemy)
