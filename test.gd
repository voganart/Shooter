extends Node2D

var speed = 5.0

func _ready():
	print(multiply_speed())
	
func multiply_speed():
	return speed * 2
