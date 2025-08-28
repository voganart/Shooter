extends Node

signal stat_change

var laser_amount := 20:
	set(value):
		laser_amount = value
		stat_change.emit()
		
var grenade_amount := 5:
	set(value):
		grenade_amount = value
		stat_change.emit()

var can_hited: bool = true

var health := 60:
	set(value):
		if value > health:
			health = min(value, 100)
		else:
			if can_hited:
				health = value
				can_hited = false
				player_can_hited_timer()
		stat_change.emit()

func player_can_hited_timer():
	await get_tree().create_timer(0.5).timeout
	can_hited = true
	

	
var player_position: Vector2
