extends Node2D
var turn_speed = 0.5
var fire_rate = 1
var fire: bool
var can_fire : bool
func _ready() -> void:
	$FireRateTimer.wait_time = fire_rate
	fire = true
func _process(delta: float) -> void:
	var dir = global_position.direction_to((PlayerController.target_position))
	
	var target_rotation = dir.angle()
	rotation = lerp_angle(rotation,target_rotation,turn_speed * delta)
func _physics_process(delta: float) -> void:
	shoot()
func shoot():
	var dir = $Muzzle.global_transform.x.dot(PlayerController.target_position.direction_to($Muzzle.global_position))


	
	can_fire = abs( dir) > 0.99
	if(PlayerController.fire and fire):
		fire = false
		var shell_graphic =	LevelManager.spawn_shell($Muzzle.position)
		shell_graphic.transform = $Muzzle.global_transform
		get_parent().add_child(shell_graphic)
		if($CannonFire.is_colliding()):
			$CannonFire.target_position = PlayerController.target_position
				
	


func _on_fire_rate_timer_timeout() -> void:
		fire = can_fire
		
			
