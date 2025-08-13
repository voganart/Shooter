extends Area2D

@export var speed: int = 1000
var direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	$DestroyTimer.start()
	$CollisionTimer.start()
	$CollisionShape2D.disabled = true
		
func _process(delta: float) -> void:
	position += direction * speed * delta


func _on_body_entered(body: Node2D) -> void:
	if "hit" in body:
		body.hit()
	queue_free()



func _on_destroy_timer_timeout() -> void:
	queue_free()


func _on_collision_timer_timeout() -> void:
	$CollisionShape2D.disabled = false
