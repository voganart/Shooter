extends CharacterBody2D

var player_nearby: bool = false
var can_laser: bool = true
signal laser(pos, direction, rot)
var health: int = 30
var can_hited: bool = true

func _ready():
	$Sprite2D.material = $Sprite2D.material.duplicate()
	
func hit():
	if can_hited:
		health -= 10
		can_hited = false
		$Timers/HitCooldown.start()
		change_shader(1)
	if health <= 0:
		queue_free()
	
func _process(delta: float) -> void:
	if player_nearby:
		var target_angle = (Globals.player_position - position).angle()
		rotation = lerp_angle(rotation, target_angle, delta * 10)
		if abs(wrapf(rotation - target_angle, -PI, PI)) < deg_to_rad(10):
			shoot()

func _on_area_2d_body_entered(_body: Node2D) -> void:
	player_nearby = true


func _on_area_2d_body_exited(_body: Node2D) -> void:
	player_nearby = false


func _on_laser_cooldown_timeout() -> void:
	can_laser = true

func shoot():
	if can_laser:
		var pos: Vector2 = $LaserSpawnPositions.get_child(randi()%$LaserSpawnPositions.get_child_count()).global_position
		var direction: Vector2 = (Globals.player_position - position).normalized()
		var rot = rotation
		laser.emit(pos, direction, rot)
		can_laser = false
		$Timers/LaserCooldown.start()

func change_shader(value):
	$Sprite2D.material.set_shader_parameter('progress', value)

func _on_hit_cooldown_timeout() -> void:
	change_shader(0)
	can_hited = true
