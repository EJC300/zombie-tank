extends  Node
class_name ZombieMover

@export var move_speed : float

var target: Vector2

func move_to_target(node : CharacterBody2D,dt : float):
	node.velocity = -node.position.move_toward(target,dt ) * move_speed * dt
	node.rotation =lerp_angle(node.rotation,node.velocity.angle() ,1.0 * dt )
	node.move_and_slide()
	
	
