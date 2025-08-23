extends Node2D

@onready var fish_player: Area2D = $FishPlayer
@onready var fish_animations: AnimatedSprite2D = $FishPlayer/FishAnimations
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var obstacle_timer: Timer = $obstacle_timer
@onready var obstacle_spawn_area: Area2D = $SpawnArea
@onready var parallax_2d: Parallax2D = $Control/Parallax2D

@onready var fishing_line: Line2D = $FishingLine

var rod_tip_position: Vector2 = Vector2(300, 0)  # Puedes ajustar esto según tu diseño

var velocity := 1.0
var total_time := 60.0  # segundos para capturar el pez
var current_time := 0.0
var game_over := false

var fish_tween: Tween

var original_y := 0.0
var is_fish_moving := false

##obscaulos
var obstacule_speed = 250.0
var respawn_obstacule_time = 1.0
#cargar
@onready var fish_portrat: Sprite2D = $FishPortrat

var fishes_list = {"output": {
			"type": "GOLD FISH",
			"name": "GOLD FISH",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/Fishing/fish_1portrat.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
		},}

func check_fish_type():
	var mapName = get_parent().name
	
	if mapName == "Main":
		return 1

	else:
		if Stats.item_name_selected == "WODEN FISHING ROD":
			##solo pescados de madera
			return randi_range(1, 3)
		elif Stats.item_name_selected == "STONE FISHING ROD":
			##solo pescados de madera
			return randi_range(1, 6)

func load_fish():
	var number_fish = check_fish_type()
	
	match number_fish:
		1:
			pass
		2:
			respawn_obstacule_time = 0.9
			fish_portrat.texture = load("res://Assets/Fishing/item_fish/fish_2portrat-Sheet.png")
			fishes_list = {"output": {
			"type": "MUD FISH",
			"name": "MUD FISH",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/Fishing/item_fish/fish_2portrat-Sheet.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
		},}
		3:
			respawn_obstacule_time = 0.8
			fish_portrat.texture = load("res://Assets/Fishing/item_fish/fish_3portrat-Sheet.png")
			fishes_list = {"output": {
			"type": "GRAY TROUT",
			"name": "GRAY TROUT",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/Fishing/item_fish/fish_3portrat-Sheet.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
		},}
		4:	
			respawn_obstacule_time = 0.7
			total_time = 50
			fish_portrat.texture = load("res://Assets/Fishing/item_fish/fish_4portrat-Sheet.png")
			fishes_list = {"output": {
			"type": "LEMON LAB",
			"name": "LEMON LAB",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/Fishing/item_fish/fish_4portrat-Sheet.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
		},}
		5:
			respawn_obstacule_time = 0.6
			total_time = 50
			fish_portrat.texture = load("res://Assets/Fishing/item_fish/fish_5portrat-Sheet.png")
			fishes_list = {"output": {
			"type": "PLRECOSTOMUS",
			"name": "PLRECOSTOMUS",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/Fishing/item_fish/fish_5portrat-Sheet.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
		},}
		6:
			respawn_obstacule_time = 0.5
			total_time = 50
			fish_portrat.texture = load("res://Assets/Fishing/item_fish/fish_6portrat-Sheet.png")
			fishes_list = {"output": {
			"type": "MOON CATFISH",
			"name": "MOON CATFISH",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/Fishing/item_fish/fish_6portrat-Sheet.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
		},}
	
func _ready() -> void:
	load_fish()
	#AudioManager.stop_music()
	GlobalStats.is_on_event = "FISHING_THEME"
	AudioManager.start_song("FISHING_THEME")
	Global.player_node.can_move = false
	Global.player_node.is_moving = false
	# Obtener posición central de la cámara global
	var camera_center: Vector2 = Global.camera_node.get_screen_center_position()

	var scene_size := Vector2(355, 200)  # Tamaño deseado del minijuego
	position = camera_center - (scene_size / 2.0)

	original_y = fish_player.position.y
	fish_animations.play("swim")
	progress_bar.min_value = 0
	progress_bar.max_value = total_time
	progress_bar.value = 0
	obstacle_timer.start()


func _process(delta):
	parallax_2d.scroll_offset.x -= velocity
	
	
	# Actualizar la línea de pesca
	fishing_line.clear_points()
	fishing_line.add_point(rod_tip_position)
	fishing_line.add_point(fish_player.position)
	
	if game_over:
		return

	current_time += delta
	progress_bar.value = current_time

	if current_time >= total_time:
		on_success()

func _input(event):
	if game_over or is_fish_moving:
		return  # ya terminó o el pez sigue moviéndose

	var jump_offset := 40.0
	var duration := 0.2
	var direction := 0

	if event.is_action_pressed("ui_up"):
		direction = -1
	elif event.is_action_pressed("ui_down"):
		direction = 1
	else:
		return

	is_fish_moving = true
	$PescaJalar.pitch_scale = randf_range(1.0, 2.0)
	$PescaJalar.play()

	var target_y = fish_player.position.y + direction * jump_offset
	fish_tween = get_tree().create_tween()
	fish_tween.tween_property(fish_player, "position:y", target_y, duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
	fish_tween.tween_property(fish_player, "position:y", original_y, duration)\
		.set_delay(duration)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_IN)
	fish_tween.tween_callback(Callable(self, "_on_fish_tween_finished"))

func _on_fish_tween_finished():
	is_fish_moving = false


func on_success():
	game_over = true
	AudioManager.music_temporal.stream = load("res://audio/sound/stardew/win_theme.ogg")
	AudioManager.music_temporal.play()
	Global.player_node.can_move = true
	print("¡Pez atrapado!")
	remove_all_obstacles()
	$ObstacleGeneratior/Timer.stop()
	Global.add_item(fishes_list["output"].duplicate(true))  # deep=true
	Global.inventory_updated.emit()
	
	GlobalStats.is_on_event = ""
	AudioManager.check_music()
	queue_free()

func on_fail():
	if !game_over:
		AudioManager.sound.stream = load("res://audio/sound/stardew/romper_pesca.ogg")
		AudioManager.sound.play()
		AudioManager.music_temporal.stream = load("res://audio/sound/stardew/LOSE_MUSIC.ogg")
		AudioManager.music_temporal.play()
		Global.player_node.can_move = true
		game_over = true
		print("¡Fallaste el minijuego!")
		await remove_all_obstacles()
		$ObstacleGeneratior/Timer.stop()
		
		GlobalStats.is_on_event = ""
		AudioManager.check_music()
		queue_free()

func _on_fish_player_area_entered(area: Area2D) -> void:
	if area is Obstacule_fish:
		on_fail()


func _on_area_end_area_entered(area: Area2D) -> void:
	if area is Obstacule_fish:
		area.queue_free()

func remove_all_obstacles():
	var obstacules = get_tree().get_nodes_in_group("fish_osbtacule")
	for obstacule in obstacules:
		obstacule.queue_free()
