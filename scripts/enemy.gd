extends CharacterBody2D


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		GameState.take_damage()
		if GameState.health <= 0:
			get_tree().change_scene_to_file.call_deferred("res://scenes/death_screen.tscn")
		else:
			queue_free()
