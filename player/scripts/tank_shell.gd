extends Node2D
func _process(delta: float) -> void:
	var flight_speed = 700
	var direction = transform.x
	
	global_translate(direction * flight_speed * delta)
	print(global_position.distance_to(PlayerController.target_position))
	if global_position.distance_squared_to(PlayerController.target_position) < 1000:
		queue_free()
