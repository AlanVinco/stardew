extends Node2D

@onready var player: Player = $Player
@export var mapname = "CITY"

func _ready():
	player_position()
	#light_status()
	#GlobalStats.time_changed.connect(light_status)
	
	var data = NpcManager.get_npc_data("npc_havany")
	if data and data.scene == get_tree().current_scene.scene_file_path:
		var npc = preload("res://Scenes/Girls/girl_1.tscn").instantiate()
		npc.global_position = data.position
		add_child(npc)
	#GlobalStats.change_scene_async("res://Scenes/Main.tscn")

func player_position():
	if mapname == "CUEVA1":
		player.position = GlobalStats.cueva1_position
		GlobalStats.is_on_event = "CAVE"
		AudioManager.start_song("CAVE_THEME")
