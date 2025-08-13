extends Node2D
class_name LevelParent

var laser_scene: PackedScene	 = preload("res://scenes/projectiles/laser.tscn")
var grenade_scene: PackedScene = preload("res://scenes/projectiles/grenade.tscn")
var item_scene: PackedScene = preload("res://scenes/items/item.tscn")

func _ready() -> void:
	for container in get_tree().get_nodes_in_group('Container'):
		container.connect('open', _on_container_opened)
	for flowers in get_tree().get_nodes_in_group('FlowerGreen'):
		flowers.connect('laser', _on_flower_green_laser)
		
func _on_container_opened(pos, direction):
	var item = item_scene.instantiate()
	item.position = pos
	item.direction = direction
	$Items.call_deferred('add_child', item)

func _on_player_laser(pos, direction, rot) -> void:
	create_laser(pos, direction, rot)
	
func _on_flower_green_laser(pos, direction, rot) -> void:
	create_laser(pos, direction, rot)

func _on_player_grenade(pos, direction) -> void:
	var grenade = grenade_scene.instantiate() as RigidBody2D
	grenade.position = pos
	grenade.linear_velocity = direction * grenade.speed
	$Projectiles.add_child(grenade)
	
func create_laser(pos, direction, rot) -> void:
	var laser = laser_scene.instantiate() as Area2D
	laser.position = pos
	laser.direction = direction
	laser.rotation_degrees = rad_to_deg(rot) + 90
	$Projectiles.add_child(laser)
	
