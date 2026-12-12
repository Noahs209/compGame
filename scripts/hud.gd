extends CanvasLayer

@export var heart_full: Texture2D
@export var heart_empty: Texture2D

@onready var hearts: Array[Node] = $root/hearts.get_children()
@onready var slots: Array[Node] = $root/inventory.get_children()


func _ready() -> void:
	GameState.health_changed.connect(_update_hearts)
	GameState.inventory_changed.connect(_update_slots)
	_update_hearts(GameState.health)
	_update_slots()


func _update_hearts(health: int) -> void:
	for i in hearts.size():
		hearts[i].texture = heart_full if i < health else heart_empty


func _update_slots() -> void:
	for i in slots.size():
		var icon: TextureRect = slots[i].get_node("icon")
		var item = GameState.slots[i]
		icon.texture = item["icon"] if item != null else null

@onready var countdown_label: Label = $root/countDownLabel

var spawn_timer: Timer


func set_countdown_timer(timer: Timer) -> void:
	spawn_timer = timer


func _process(_delta: float) -> void:
	if spawn_timer == null:
		return

	if spawn_timer.is_stopped():
		countdown_label.text = "Enemies incoming!"
		return

	var total := int(ceil(spawn_timer.time_left))
	var minutes := total / 60
	var seconds := total % 60
	countdown_label.text = "Enemies in %d:%02d" % [minutes, seconds]
