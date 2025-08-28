extends RigidBody2D

const speed = 1000
var explosion_active: bool = false
var explotion_radius: int = 400

#вызывается анимацией
func explode() -> void:
	$AnimationPlayer.play("Explosion")
	explosion_active = true

func _process(_delta: float) -> void:
	if explosion_active:
		var targets = get_tree().get_nodes_in_group("Container") + get_tree().get_nodes_in_group("Entity")
		for target in targets:
			var in_range = target.global_position.distance_to(global_position) < explotion_radius
			if 'hit' in target and in_range:
				target.hit()
