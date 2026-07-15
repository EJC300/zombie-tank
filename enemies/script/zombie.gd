extends CharacterBody2D


#@export var wobble_speed : float
@onready var mover : ZombieMover = $ZombieMover
var target : Vector2
func _process(delta: float) -> void:
	#var seconds = Time.get_ticks_msec()
	#var wobble_angle = sin(seconds * 0.001) * wobble_speed * delta
	mover.target = target
	mover.move_to_target(self,delta)
