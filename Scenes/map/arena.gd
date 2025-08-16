extends Node2D

@export var boss = preload("res://Scenes/Enemys/golem.tscn")
@onready var marker_2d: Marker2D = $Marker2D
@export var Enemys = [preload("res://Scenes/Enemys/Green_slime.tscn")]
@onready var spawn_enemys: Timer = $SpawnEnemys
@onready var door: Area2D = $Door
@export var AUDIO_THEME: =""
var mapname = "Arena"

func _ready() -> void:
	GlobalStats.is_on_event = AUDIO_THEME
	AudioManager.start_song(AUDIO_THEME)
	create_boss()
	
func create_boss():
	var boss_scene = boss.instantiate()
	get_tree().current_scene.add_child(boss_scene)
	boss_scene.global_position = marker_2d.global_position
	boss_scene.golem_die_state.boss_die.connect(boss_dead)

func create_enemy():
	for enemy in Enemys:
		var enemy_scene = enemy.instantiate()
		get_tree().current_scene.add_child(enemy_scene)
		enemy_scene.global_position = marker_2d.global_position


func _on_spawn_enemys_timeout() -> void:
	create_enemy()

func boss_dead():
	GlobalStats.is_on_event = ""
	AudioManager.check_music()
	spawn_enemys.stop()
	AudioManager.sound.stream = load("res://audio/sound/stardew/boss_defeat_sound.ogg")
	AudioManager.sound.play()
	await get_tree().create_timer(3.0).timeout
	door.visible = true
