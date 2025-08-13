extends ItemContainerParent

func hit() -> void:
	if !opened:
		$LidSprite.hide()
		for i in range (5):
			var pos = $SpawnPositions.get_child(randi()%$SpawnPositions.get_child_count()).global_position
			open.emit(pos, current_dirrection)
	opened = true
