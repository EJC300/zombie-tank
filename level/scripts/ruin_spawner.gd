extends Path2D
var current_time_speed : float
var position_on_path : Vector2
var level_node : Node
var prev_position : Vector2

func _ready() -> void:
	level_node = get_parent()
	
func  _process(delta: float) -> void:
	if(current_time_speed > 0.0):
		$SpawnTimer.wait_time = current_time_speed  * delta * 200
	prev_position = position_on_path
func _on_spawn_timer_timeout() -> void:
	$SpawnLocation.progress_ratio = randf()
	position_on_path = $SpawnLocation.position
	var distance = position_on_path.distance_squared_to(prev_position)
	var max_distance = 1000
	if(distance > max_distance):
		
		var instance  = LevelManager.spawn_ruin(position_on_path)
		current_time_speed =LevelManager.speed
		add_child(instance)
