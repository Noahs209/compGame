extends StaticBody2D

@export var required_item: String = "Key"
@export var consume_item: bool = true

var opened := false


func _on_interact_body_entered(body: Node2D) -> void:
	if opened or not body.is_in_group("player"):
		return
	if GameState.has_item(required_item):
		open()


func open() -> void:
	opened = true
	if consume_item:
		GameState.remove_item(required_item)
	$CollisionShape2D.set_deferred("disabled", true)
	var tween := create_tween()
	tween.tween_property($Sprite2D, "modulate:a", 0.0, 0.3)
	tween.tween_callback(queue_free)
