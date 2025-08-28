extends StaticBody2D
class_name ItemContainerParent


@onready var current_dirrection: Vector2 = Vector2.DOWN.rotated(rotation)
# warning-ignore:unused_signal
signal open(pos, direction) 
var opened: bool = false

func emit_open(pos: Vector2, direction: Vector2) -> void:
	open.emit(pos, direction)
