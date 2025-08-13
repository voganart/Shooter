extends ItemContainerParent

func hit():
	if !opened:
		$LidSprite.hide()
		var pos = $SpawnPositions/Marker2D.global_position
		open.emit(pos, current_dirrection)
	opened = true
