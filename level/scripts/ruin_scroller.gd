extends Node2D
var scroll_speed : float
var start_angle : float
func _ready() -> void:
	start_angle = randf_range(0,360)
	rotation = start_angle
	
	
	
func _process(delta: float) -> void:
	position.x -= scroll_speed  * delta * 10
func set_scroll_speed(speed : float):
	scroll_speed = speed

func _on_destroy_timer_timeout() -> void:
	queue_free()
