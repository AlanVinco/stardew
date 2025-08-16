extends Node

@onready var sound = $Sounds
@onready var ambience: AudioStreamPlayer = $Ambience
@onready var music_player = $AudioManager  # O AudioStreamPlayer3D

var current_clip = ""
var clip_durations = {
	"GAME_STATE1": 12.0,
	"GAME_STATE2": 23.940,
	"VIDEOCALL_THEME":8.07,
	"CLOSER1":5.334170,
	"CLOSER2":5.325440,
	"CLOSER3":10.663090,
	"CLOSERFINAL":23.320,
	"MEKARI_THEME":237.00,
	"MIA_THEME":91.00,
	"EVIL_THEME":300.00,
	"DANCE1_THEME":3.7540,
	"POMI_THEME2":237.00,
	"CULPA_THEME": 278.00,
	"CREDITS_THEME": 133.00,
	"NOTICIERO_THEME":52.00,
	"GAME_OVER":40.00,
	"WIN_THEME":253,
	"LOST_GAME":7.568,
	"FINAL_BOSS1": 195.0,
	"TUTORIAL_THEME": 282.0,
	"BOSS_TALK": 210.0,
	"MENU_THEME":152.0,
	"MUNDO2_PART1":8.34,
	"MUNDO2_PART2":127.0,
	"MUNDO3_PART1":131.0,
	"MUNDO5_PART1":231.0,
	"FINALBOSS_PART1":40.3791,
	"FINALBOSS_PART2":164.58304,
	"REY_THEME": 225.0,
	"FINAL1":83.0,
	"FINAL2":207.0,
	# Agrega más clips y su duración aquí
}

var loop_timer: Timer

#func _ready() -> void:
	#music_player.play()
	#start_loop_for("lofi_1")  # Canción inicial

func start_loop_for(clip_name: String) -> void:
	current_clip = clip_name
	music_player["parameters/switch_to_clip"] = clip_name

	if loop_timer:
		loop_timer.stop()
		loop_timer.queue_free()

	# Crear nuevo timer con la duración del clip
	loop_timer = Timer.new()
	var duration = clip_durations.get(clip_name, 60.0)  # Valor por defecto si no se encuentra
	loop_timer.wait_time = duration
	loop_timer.one_shot = true
	loop_timer.timeout.connect(_on_timer_timeout)
	add_child(loop_timer)
	loop_timer.start()

func _on_timer_timeout() -> void:
	# Reproduce de nuevo el mismo clip
	start_loop_for(current_clip)

func stop_music() -> void:
	music_player.stop()
	if loop_timer:
		loop_timer.stop()

func set_music_volume(volume: float) -> void:
	music_player.volume_db = volume

func start_song(song_name):
	if music_player.playing:
		if song_name != music_player["parameters/switch_to_clip"]:
			start_loop_for(song_name)
			music_player["parameters/switch_to_clip"] = song_name
	else:
		music_player["parameters/switch_to_clip"] = song_name
		start_loop_for(song_name)
		music_player.play()

func _ready() -> void:
	GlobalStats.time_changed.connect(ambience_sounds)

func ambience_sounds():
	match GlobalStats.timeLights:
		"day":
			ambience.stream = load("res://audio/sound/stardew/birds3.ogg")
			ambience.play()
		"afternoon":
			ambience.stream = load("res://audio/sound/stardew/viento.mp3")
			ambience.play()
		"night":
			ambience.stream = load("res://audio/sound/stardew/night.mp3")
			ambience.play()
		"lateNight":
			ambience.stream = load("res://audio/sound/stardew/night.mp3")
			ambience.play()
