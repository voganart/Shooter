extends CharacterBody2D

signal laser(pos, direction, rot)
signal grenade(pos, direction)

var can_laser: bool = true 
var can_grenade: bool = true 

@export var max_speed: int = 800
var speed: int = max_speed


func hit():
	Globals.health -= 10
	
func _process(_delta: float) -> void:
	var direction = Input.get_vector("left","right","up", "down")
	velocity = direction * speed
	move_and_slide()
	Globals.player_position = global_position
	look_at(get_global_mouse_position())
	
	var player_direction = (get_global_mouse_position() - position).normalized()
	
	if Input.is_action_pressed("primary action") and can_laser and Globals.laser_amount > 0:
		Globals.laser_amount -= 1
		var laser_markers = $LaserStartPosition.get_children()
		var selected_laser = laser_markers[randi() % laser_markers.size()]
		can_laser = false
		$LaserTimer.start()
		$LaserVfx.emitting = true
		laser.emit(selected_laser.global_position, player_direction, rotation)
		
		
	if Input.is_action_pressed("secondary action") and can_grenade and Globals.grenade_amount > 0:
		Globals.grenade_amount -= 1
		var grenade_spawn_point = $LaserStartPosition/Marker2D
		can_grenade = false
		$GrenadeTimer.start()
		grenade.emit(grenade_spawn_point.global_position, player_direction)
		


func _on_laser_timer_timeout() -> void:
	can_laser = true
	
func _on_grenade_timer_timeout() -> void:
	can_grenade = true
