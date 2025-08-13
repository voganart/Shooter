extends LevelParent


func _on_building_player_entered_gate(_body) -> void:
	var tween = create_tween()
	tween.tween_property($Player, "speed", 0, 1)
	TransitionLayer.change_scene("res://scenes/levels/inside.tscn")
	
func _on_house_player_entered() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property($Player/Camera2D, "zoom", Vector2(0.8,0.8), 1)
	
func _on_house_player_exited() -> void:
	var tween := get_tree().create_tween()
	tween.tween_property($Player/Camera2D, "zoom", Vector2(0.5,0.5), 2)
