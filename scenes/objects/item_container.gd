extends StaticBody2D
class_name ItemContainerParent


@onready var current_dirrection: Vector2 = Vector2.DOWN.rotated(rotation)
signal open(pos, direction)
var opened: bool = false
