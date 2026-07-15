extends Node2D



var dt : float
func _process(delta: float) -> void:
	$dirt_scroll.material.set_shader_parameter("speed",  LevelManager.speed)

	
	
