extends Path2D
var prev_position : Vector2
var position_on_path : Vector2
@export var test_target : Node2D



	


func  _process(_delta: float) -> void:
	
	$SpawnTimer.wait_time = LevelManager.zombie_spawn_rate
	prev_position = position_on_path
func _on_spawn_timer_timeout() -> void:
	for i in range(LevelManager.zombie_spawn_rate):
		$SpawnLocation.progress_ratio = randf()
		position_on_path = $SpawnLocation.position
		var distance = position_on_path.distance_squared_to(prev_position)
		var max_distance = 10
		if(distance > max_distance):
			#make this a generic function later on
			
			var instance =	LevelManager.spawn_zombie(position_on_path)
			instance.target = test_target.global_position
			print(test_target.global_position)
			add_child(instance)
