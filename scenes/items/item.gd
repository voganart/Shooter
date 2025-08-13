extends Area2D

var rotation_speed: int = 4
var avalible_options = ['laser','laser','laser','laser', 'grenade', 'health']
var type = avalible_options[randi()%len(avalible_options)]

var direction: Vector2
var distance: int = randi_range(450, 600)

func _ready() -> void:
	if type == 'laser':
		$Sprite2D.modulate = Color.DODGER_BLUE
		$PointLight2D.color = Color.DODGER_BLUE
	if type == 'grenade':
		$Sprite2D.modulate = Color.DARK_RED
		$PointLight2D.color = Color.DARK_RED
	if type == 'health':
		$Sprite2D.modulate = Color.LAWN_GREEN
		$PointLight2D.color = Color.LAWN_GREEN
	
	var target_position = position + direction * distance
	var tween = create_tween()
	tween.set_parallel(true)
	tween.tween_property(self, 'position', target_position, 0.5)
	tween.tween_property(self, 'scale', Vector2(1,1), 0.3).from(Vector2(0,0))
	
func _process(delta: float) -> void:
	rotation += rotation_speed * delta


func _on_body_entered(_body: Node2D) -> void:
	if type == 'laser':
		Globals.laser_amount += 5
	if type == 'grenade':
		Globals.grenade_amount += 1
	if type == 'health':
		Globals.health += 10
	queue_free()
