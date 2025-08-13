extends RigidBody2D

const speed = 1000

func explode() -> void:
	$AnimationPlayer.play("Explosion")
	
