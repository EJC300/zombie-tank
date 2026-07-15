
extends Node
@export var ruin_nodes : Array[PackedScene] = []
@export var shell_graphic = preload("res://player/scenes/tank_shell.tscn")
@export var zombie_spawn_rate : float
@export var speed: float
@export var zombie_spawn_count : float
@onready var zombie_scene : PackedScene = preload("res://enemies/zombie.tscn")
var dt : float	
func spawn_ruin(pos : Vector2):
	
	var index =  randi() % ruin_nodes.size()
	var ruin_instance = ruin_nodes[index].instantiate()
	ruin_instance.scroll_speed = speed
	
	ruin_instance.position = pos
	return ruin_instance
func spawn_shell(pos: Vector2):
	var shell_instance = shell_graphic.instantiate()
	shell_instance.position = pos
	return shell_instance
	

func spawn_zombie(pos : Vector2):
	var zombie_instance = zombie_scene.instantiate()
	zombie_instance.position = pos
	return zombie_instance
func _process(delta: float) -> void:
	dt = delta
	
