extends Node2D

@onready var player: Player = $Player
@export var mapname = "CITY"

func _ready():
	#player_position()
	light_status()
	GlobalStats.time_changed.connect(light_status)
	
	#var data = NpcManager.get_npc_data("npc_havany")
	#if data and data.scene == get_tree().current_scene.scene_file_path:
		#var npc = preload("res://Scenes/Girls/girl_1.tscn").instantiate()
		#npc.global_position = data.position
		#add_child(npc)

func light_status():
	match GlobalStats.timeLights:
		"day":
			
			$LightsAfternoon.visible = true
			$LightsNight.visible = false
			
		"afternoon":
			
			$LightsAfternoon.visible = true
			$LightsNight.visible = false
			
		"night":
			
			$LightsAfternoon.visible = false
			$LightsNight.visible = true
			
		"lateNight":
			
			$LightsAfternoon.visible = false
			$LightsNight.visible = true
			

func player_position():
	if mapname == "CITY":
		player.position = GlobalStats.city_position
