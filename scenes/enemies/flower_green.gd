extends CharacterBody2D

var player_nearby: bool = false 
var can_laser: bool = true
signal laser(pos, direction, rot)

func _process(delta: float) -> void:
	if player_nearby:
		rotation = lerp_angle(rotation, (Globals.player_position - position).angle(), delta * 20)
		if can_laser:
			var pos: Vector2 = $LaserSpawnPositions.get_child(randi()%$LaserSpawnPositions.get_child_count()).global_position
			var direction: Vector2 = (Globals.player_position - position).normalized()
			var rot = rotation
			laser.emit(pos, direction, rot)
			can_laser = false
			$LaserCooldown.start()

func _on_area_2d_body_entered(_body: Node2D) -> void:
	player_nearby = true


func _on_area_2d_body_exited(_body: Node2D) -> void:
	player_nearby = false


func _on_laser_cooldown_timeout() -> void:
	can_laser = true
