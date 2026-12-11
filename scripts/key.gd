extends Area2D

@export var item_name: String = "Key"
@export var icon: Texture2D
@export var pickup_distance: float = 150.0

func _ready() -> void:
	input_pickable = true  # on by default, but worth knowing
	if icon == null and has_node("Sprite2D"):
		icon = $Sprite2D.texture


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if event is InputEventMouseButton and event.pressed:
		print("clicked item with button: ", event.button_index)
		if event.button_index != MOUSE_BUTTON_RIGHT:
			return

		var player := get_tree().get_first_node_in_group("player")
		if player == null:
			print("NO PLAYER FOUND - add the player to the 'player' group")
			return

		var dist := global_position.distance_to(player.global_position)
		print("distance: ", dist)
		if dist > pickup_distance:
			print("too far")
			return

		if GameState.add_item(item_name, icon):
			queue_free()
