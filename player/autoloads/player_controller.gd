extends Node2D
var target_position : Vector2
var fire: bool
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
func _input(event: InputEvent) -> void:
	if(event.is_action("ui_accept")):
		fire = !fire

	
