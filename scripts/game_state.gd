extends Node

signal health_changed(new_health: int)
signal inventory_changed

const MAX_HEALTH := 3
const SLOT_COUNT := 4

var health: int = MAX_HEALTH
var slots: Array = [null, null, null, null]  # each slot is null or {"name", "icon"}


func reset() -> void:
	health = MAX_HEALTH
	slots = [null, null, null, null]
	health_changed.emit(health)
	inventory_changed.emit()


func take_damage(amount: int = 1) -> void:
	health = maxi(health - amount, 0)
	health_changed.emit(health)


func add_item(item_name: String, icon: Texture2D) -> bool:
	for i in SLOT_COUNT:
		if slots[i] == null:
			slots[i] = {"name": item_name, "icon": icon}
			inventory_changed.emit()
			return true
	return false  # inventory full


func has_item(item_name: String) -> bool:
	for item in slots:
		if item != null and item["name"] == item_name:
			return true
	return false


func remove_item(item_name: String) -> bool:
	for i in SLOT_COUNT:
		if slots[i] != null and slots[i]["name"] == item_name:
			slots[i] = null
			inventory_changed.emit()
			return true
	return false
