extends Node2D
@onready var click_animation: AnimatedSprite2D = $ClickAnimation

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT:
		var mouse_position = get_local_mouse_position()
		#click_animation.stop()
		click_animation.position = mouse_position
		click_animation.play("click")
