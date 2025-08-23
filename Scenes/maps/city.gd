extends Node2D

@onready var player: Player = $Player
@export var mapname = "CITY"

func _ready():
	TimeManager.update_npc_data()
	player_position()
	light_status()
	GlobalStats.time_changed.connect(light_status)
	
	#var data = NpcManager.get_npc_data("npc_havany")
	#if data and data.scene == get_tree().current_scene.scene_file_path:
		#var npc = preload("res://Scenes/Girls/girl_1.tscn").instantiate()
		#npc.global_position = data.position
		#add_child(npc)
	#GlobalStats.change_scene_async("res://Scenes/Main.tscn")

func light_status():
	match GlobalStats.timeLights:
		"day":
			$LightsDay.visible = true
			$LightsAfternoon.visible = false
			$LightsNight.visible = false
			$LightsNightLate.visible = false
		"afternoon":
			$LightsDay.visible = false
			$LightsAfternoon.visible = true
			$LightsNight.visible = false
			$LightsNightLate.visible = false
		"night":
			$LightsDay.visible = false
			$LightsAfternoon.visible = false
			$LightsNight.visible = true
			$LightsNightLate.visible = false
		"lateNight":
			$LightsDay.visible = false
			$LightsAfternoon.visible = false
			$LightsNight.visible = false
			$LightsNightLate.visible = true

func player_position():
	if mapname == "CITY":
		player.position = GlobalStats.city_position
	elif mapname == "PLAZA":
		player.position = GlobalStats.plaza_position
	elif mapname == "RIO":
		player.position = GlobalStats.rio_position
	elif mapname == "PARK":
		player.position = GlobalStats.park_position
	elif mapname == "FOREST":
		player.position = GlobalStats.forest_position
		GlobalStats.is_on_event = "FOREST_THEME"
		AudioManager.start_song("FOREST_THEME")
	elif mapname == "CEMENTERY":
		GlobalStats.is_on_event = "CEMENTERY_THEME"
		AudioManager.start_song("CEMENTERY_THEME")
