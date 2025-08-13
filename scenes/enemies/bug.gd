extends CharacterBody2D

const SPEED = 100.0

var timer: float = 0.0
var change_direction_time: float = 1.0
var current_direction: Vector2 = Vector2.ZERO

func _ready() -> void:
	# Initialize the direction randomly at start
	randomize()
	change_direction()
	
func _process(delta: float) -> void:
	timer += delta
	# Check if it's time to change direction
	if timer >= change_direction_time:
		timer = 0.0
		change_direction()
	velocity = current_direction * SPEED
	move_and_slide()
	

func change_direction() -> void:
	# Randomly choose a direction: left, right, up, down
	var directions = [
		Vector2.LEFT,   # left
		Vector2.RIGHT,  # right
		Vector2.UP,     # up
		Vector2.DOWN    # down
	]
	current_direction = directions[randi() % directions.size()]

func hit():
	print('damage')
