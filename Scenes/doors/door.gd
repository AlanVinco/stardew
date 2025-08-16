extends Area2D

@export var next_scene = ""
@export var CiudadViene = ""
@onready var button: Button = $Button


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		button.visible = true
	if body is Girl:
		body.visible = false
		
func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		button.visible = false
	if body is Girl:
		body.visible = true

func _on_button_pressed() -> void:
	button.visible = false
	GlobalStats.is_on_event = ""
	AudioManager.check_music()
	
	match CiudadViene:
		
		"city_position":
			GlobalStats.city_position = Global.player_node.global_position
		"farm_position":
			GlobalStats.farm_position = Global.player_node.global_position
		"plaza_position":
			GlobalStats.plaza_position = Global.player_node.global_position
		"rio_position":
			GlobalStats.rio_position = Global.player_node.global_position
		"forest_position":
			GlobalStats.forest_position = Global.player_node.global_position
		"cueva1_position":
			GlobalStats.cueva1_position = Global.player_node.global_position
		"cueva2_position":
			GlobalStats.cueva2_position = Global.player_node.global_position
		"park_position":
			GlobalStats.park_position = Global.player_node.global_position
	
	GlobalStats.change_scene_async(next_scene)
