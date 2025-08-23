extends Node2D

signal stats_changed
signal nueva_mejora
signal grito_guerra
signal cura_enemy

#stardew mamis
signal time_changed
signal give_gift
signal money_changed
signal new_day
signal change_armor


@export var timeLights: String = "day":
	set(value):
		timeLights = value
		emit_signal("time_changed")

var is_on_event = ""

var city_position = Vector2(35, 60)
var farm_position = Vector2(532, 235)
var plaza_position = Vector2(1092, 24)
var rio_position = Vector2(42, 583)
var forest_position = Vector2(516, 588)
var cueva1_position = Vector2(1071, 62)
var cueva2_position = Vector2(619, 282)
var park_position = Vector2(1092, 24)

var city_position_original = Vector2(35, 60)
var farm_position_original = Vector2(532, 235)
var plaza_position_original = Vector2(1092, 24)
var rio_position_original = Vector2(42, 583)
var forest_position_original = Vector2(516, 588)
var cueva1_position_original = Vector2(1071, 62)
var cueva2_position_original = Vector2(619, 282)
var park_position_original = Vector2(1092, 24)

##regalos
var girl_selected = ""
var item_gift = "":
	set(value):
		item_gift = value
		emit_signal("give_gift")
		
@export var girl_points = {"Havany":{"points":0},"npc_Stelyra":{"points":0}, "npc_Irla":{"points":0}, "npc_Chizu":{"points":0}, "npc_Otziri":{"points":0},}

@export var first_time = true

@export var money: int = 0:
	set(value):
		money = value
		emit_signal("money_changed")
		AudioManager.sound.stream = load("res://audio/sound/money_sound.ogg")
		AudioManager.sound.play()
		
@export var day = 0:
	set(value):
		day = value
		emit_signal("new_day")
		
@export var crafting_phase := "madera"

@export var sell_list = []

@export var sell_item = "":
	set(value):
		sell_item = value
		#if value not in unlocked_visual_novel:  # Verifica si el valor ya existe
		sell_list.append(value) 
		
var ID_animal = 0

@export var farm_animals = []

var armor = "":
	set(value):
		armor = value
		emit_signal("change_armor")

@export var unlocked_book := []

@export var book = "":
	set(value):
		book = value
		if value not in unlocked_book:  # Verifica si el valor ya existe
			unlocked_book.append(value)  # Solo agrega si no está en la lista
		#print(unlocked_visual_novel, " se guardo tal")

##streamer
@export var egirl := ""

@export var unlocked_scenes := {}

@export var chatNameScene := "":
	set(value):
		chatNameScene = value
		if value not in unlocked_scenes[egirl]:  # Verifica si no está ya
			unlocked_scenes[egirl].append(value)  # 👈 CORRECTO
		print(unlocked_scenes)

@export var visualNovel = "":
	set(value):
		visualNovel = value
		#if value not in unlocked_visual_novel:  # Verifica si el valor ya existe
		unlocked_visual_novel.append(value)  # Solo agrega si no está en la lista
		#print(unlocked_visual_novel, " se guardo tal")

@export var unlocked_visual_novel = []

@export var selfie_image = ""


@export var unlocked_images := {}


var loading_screen_instance: CanvasLayer = null

func change_scene_async(scene_path: String) -> void:
	# Instancia la pantalla de loading si no existe
	if not loading_screen_instance:
		var loading_scene = load("res://scenes/loading.tscn")
		loading_screen_instance = loading_scene.instantiate()
		get_tree().current_scene.add_child(loading_screen_instance)
	
	# Mostrar el loading
	loading_screen_instance.show_loading()
	
	# Pequeño retraso para que se vea el loading
	await get_tree().create_timer(0.5).timeout

	# Empieza a cargar la escena en segundo plano
	ResourceLoader.load_threaded_request(scene_path)

	while true:
		var load_state = ResourceLoader.load_threaded_get_status(scene_path)
		if load_state == ResourceLoader.THREAD_LOAD_LOADED:
			break
		await get_tree().process_frame  # Espera al siguiente frame

	# Una vez cargada, obtenemos la escena
	var packed_scene = ResourceLoader.load_threaded_get(scene_path)

	if packed_scene:
		
		# Esconde el loading
		await loading_screen_instance.hide_loading()
		
		# Cambiar de escena
		get_tree().change_scene_to_packed(packed_scene)
	else:
		push_error("No se pudo cargar la escena: " + scene_path)
