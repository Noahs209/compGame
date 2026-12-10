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
