extends Node2D

@onready var player: Player = $Player
@export var mapname = "CITY"

func _ready():
	player_position()
	light_status()
	#GlobalStats.change_scene_async("res://Scenes/Main.tscn")

func light_status():
	if GlobalStats.crafting_phase == "madera":
		$LightsNightLate/GolemLights.visible = false
	if GlobalStats.crafting_phase == "piedra":
		$LightsNightLate/GolemLights.visible = true

func player_position():
	if mapname == "CUEVA2":
		GlobalStats.is_on_event = "CAVE"
		AudioManager.start_song("CAVE_THEME")
		player.position = GlobalStats.cueva2_position
