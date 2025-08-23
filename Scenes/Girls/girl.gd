class_name Girl
extends CharacterBody2D

@onready var agent: NavigationAgent2D = $agent
@onready var anim: AnimatedSprite2D = $Anim

var speed: float = 80.0
var is_walking: bool = false
@export var npc_name: String = "npc_havany"
@onready var options_container: VBoxContainer = $OptionsContainer
@onready var inventory_ui: CanvasLayer = $InventoryUI

@export var schedule = {}
#regalos
@export var regalo_por_fase = {
	0: ["ROCK"],
	1: ["pescado_medio"],
	2: ["pescado_raro"],
	3: ["gema"],
	4: ["artefacto"]
}

var puntos_reputacion: int = 0
const MAX_PUNTOS = 150
const PUNTOS_POR_REGALO = 5

signal regalo_aceptado(dialogo_id)
signal regalo_rechazado(dialogo_id)
signal regalo_invalido(dialogo_id)

func _init() -> void:
	load_npc_horarios()

func _ready():
	TranslationManager.load_translations("res://language/testjson.json")
	check_girl_npc()
	# Escuchar el tiempo global
	
	check_points()
	#TimeManager.time_updated.connect(_on_time_updated)
	GlobalStats.give_gift.connect(dio_regalo)
	GlobalText.text_end.connect(next_dialogue)
	# Cargar posición desde NPCManager saber si esta o no en el mapa
	var data = NpcManager.get_npc_data(npc_name)
	if data:
		global_position = data.position

func _on_time_updated(_formatted_time: String, hour: int, _minute: int):
	if not schedule.has(hour):
		#SI NO TIENE LA HORA QUE TIENE ALGUNA ACTIVIDAD EN SCHDULE NADA, 
		#Si el horario no tiene la hora, es decir que a esa hora no tiene nada que hacer, se queda ahi
		return
		#comprueba con la hora dentro del array
	var target = schedule[hour]
	if get_tree().current_scene:
		if target.scene != get_tree().current_scene.scene_file_path:
			# Guardar el nuevo destino antes de cambiar escena
			NpcManager.update_npc_data(npc_name, target.scene, target.position, hour)

			# Cambiar de escena si corresponde
			print("📦 NPC", npc_name, "debe estar en otra escena:", target.scene)
			visible = false
			return
		else:
			visible = true
		
		# Si estamos en la escena correcta, ir caminando
		move_to_target(target.position)


func move_to_target(target_pos: Vector2):
	if target_pos != null:
		if agent:
			agent.target_position = target_pos
			is_walking = true

func _physics_process(delta):
	#if agent.target_position:
	if is_walking and agent.is_navigation_finished() == false:
		var next_point = agent.get_next_path_position()
		var direction = (next_point - global_position).normalized()
		velocity = direction * speed
		move_and_slide()

		# Cambiar animación
		if direction.length() > 0.1:
			anim.play("walk")
			anim.flip_h = direction.x > 0
		else:
			anim.play("idle")
	else:
		velocity = Vector2.ZERO
		anim.play("idle")
		is_walking = false
		# Guardar estado actual
		#NpcManager.update_npc_data(npc_name, get_tree().current_scene.scene_file_path, global_position, TimeManager.hour)

func load_npc_horarios():
		#print(get_parent())
		schedule = NpcManager.all_npc_horarios[npc_name]

func dar_regalo(regalo: String):
	if puntos_reputacion >= MAX_PUNTOS:
		emit_signal("regalo_rechazado", "ya_maximo") # ya alcanzaste la reputación
		return

	var fase_actual = puntos_reputacion / 30

	if regalo in regalo_por_fase.get(fase_actual, []):
		puntos_reputacion += PUNTOS_POR_REGALO
		puntos_reputacion = clamp(puntos_reputacion, 0, MAX_PUNTOS)
		emit_signal("regalo_aceptado", "regalo_correcto_fase_%d" % fase_actual)
		if puntos_reputacion == 15 or puntos_reputacion == 15 or puntos_reputacion == 30 or puntos_reputacion == 45 or puntos_reputacion == 60 or puntos_reputacion == 75 or puntos_reputacion == 90 or puntos_reputacion == 105 or puntos_reputacion == 120 or puntos_reputacion == 135 or puntos_reputacion == 150: 
			$HearthSound.play()
		start_dialog("_regalo")
	else:
		if regalo_valido_en_fase_anterior(regalo):
			emit_signal("regalo_rechazado", "regalo_fuera_de_fase_%d" % fase_actual)
			print("YA ME LO HABIAS DADO...")
			start_dialog("_no_regalo")
		else:
			emit_signal("regalo_invalido", "regalo_no_gusta")
			print("NO ME GUSTAAAAA")
			start_dialog("_no_regalo")
	
	check_points()
	save_girl_points()
	Global.is_gift = false
	#GlobalStats.item_gift = ""

func regalo_valido_en_fase_anterior(regalo: String) -> bool:
	for i in regalo_por_fase.keys():
		if i < puntos_reputacion / 30:
			if regalo in regalo_por_fase[i]:
				return true
	return false

func start_dialog(state):
	
	GlobalText.sceneName = str(npc_name)+str(state)
	GlobalText.sceneCodeTxt = str(npc_name)+str(state)
	GlobalText._on_all_texts_displayed()

##ui
func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		options_container.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		options_container.visible = false

#func _on_button_pressed() -> void:
	#if puntos_reputacion <30:
		#dar_regalo("pescado_basico")
	#else:
		#dar_regalo("pescado_medio")
#regalo
func _on_btn_regalo_pressed() -> void:
	Global.player_node.can_move = false
	GlobalStats.girl_selected = npc_name
	Global.is_gift = true
	inventory_ui.visible = true

func _on_btn_close_pressed() -> void:
	Global.player_node.can_move = true
	Global.is_gift = false
	inventory_ui.visible = false

func dio_regalo():
	Global.player_node.can_move = true
	if npc_name == GlobalStats.girl_selected:
		dar_regalo(GlobalStats.item_gift)
		print("el player dio: ", GlobalStats.item_gift)
		inventory_ui.visible = false
		#GlobalStats.item_gift = ""
		#Global.is_gift = false
		#inventory_ui.visible = false
#siguiente dialogo:
func next_dialogue():
	Global.is_gift = false
	GlobalStats.girl_selected = ""
	
@onready var sprite: Sprite2D = $HeartsSystem/Sprite

func check_points():
	if puntos_reputacion == 0:
		sprite.texture = load("res://Assets/hud/HEARTS/hearts_0.png")
	elif puntos_reputacion == 15:
		sprite.texture = load("res://Assets/hud/HEARTS/hearts_15.png")
	elif puntos_reputacion == 30:
		sprite.texture = load("res://Assets/hud/HEARTS/hearts_30.png")
	elif puntos_reputacion == 45:
		sprite.texture = load("res://Assets/hud/HEARTS/45.png")
	elif puntos_reputacion == 60:
		sprite.texture = load("res://Assets/hud/HEARTS/60.png")
	elif puntos_reputacion == 75:
		sprite.texture = load("res://Assets/hud/HEARTS/75.png")
	elif puntos_reputacion == 90:
		sprite.texture = load("res://Assets/hud/HEARTS/90.png")
	elif puntos_reputacion == 105:
		sprite.texture = load("res://Assets/hud/HEARTS/105.png")
	elif puntos_reputacion == 120:
		sprite.texture = load("res://Assets/hud/HEARTS/120.png")
	elif puntos_reputacion == 135:
		sprite.texture = load("res://Assets/hud/HEARTS/135.png")
	elif puntos_reputacion == 150:
		sprite.texture = load("res://Assets/hud/HEARTS/hearts_150.png")

func check_girl_npc():
	#print(npc_name)
	puntos_reputacion = GlobalStats.girl_points[npc_name].points
	print(GlobalStats.girl_points[npc_name].points, " ", npc_name)

func save_girl_points():
	GlobalStats.girl_points[npc_name].points = puntos_reputacion

#dinero
func _on_btn_money_pressed() -> void:
	Global.player_node.can_move = true
	var amount = int($InventoryUI/InventoryUIGift.old_text)
	if GlobalStats.money >= amount:
		GlobalStats.money-= amount
		if npc_name == "npc_Irla":
			if puntos_reputacion <30:
				#pide 1000
				if amount >=100:
					puntos_reputacion += PUNTOS_POR_REGALO
					puntos_reputacion = clamp(puntos_reputacion, 0, MAX_PUNTOS)
					#emit_signal("regalo_aceptado", "regalo_correcto_fase_%d" % fase_actual)
					if puntos_reputacion == 15 or puntos_reputacion == 15 or puntos_reputacion == 30 or puntos_reputacion == 45 or puntos_reputacion == 60 or puntos_reputacion == 75 or puntos_reputacion == 90 or puntos_reputacion == 105 or puntos_reputacion == 120 or puntos_reputacion == 135 or puntos_reputacion == 150: 
						$HearthSound.play()
					start_dialog("_regalo")
				else:
					start_dialog("_no_dinero")
			elif puntos_reputacion <60 and puntos_reputacion>=30:
				#pide 1000
				if amount >=1000:
					puntos_reputacion += PUNTOS_POR_REGALO
					puntos_reputacion = clamp(puntos_reputacion, 0, MAX_PUNTOS)
					#emit_signal("regalo_aceptado", "regalo_correcto_fase_%d" % fase_actual)
					if puntos_reputacion == 15 or puntos_reputacion == 15 or puntos_reputacion == 30 or puntos_reputacion == 45 or puntos_reputacion == 60 or puntos_reputacion == 75 or puntos_reputacion == 90 or puntos_reputacion == 105 or puntos_reputacion == 120 or puntos_reputacion == 135 or puntos_reputacion == 150: 
						$HearthSound.play()
					start_dialog("_regalo")
				else:
					start_dialog("_no_dinero")
			elif puntos_reputacion <90 and puntos_reputacion>=60:
				#pide 1000
				if amount >=10000:
					puntos_reputacion += PUNTOS_POR_REGALO
					puntos_reputacion = clamp(puntos_reputacion, 0, MAX_PUNTOS)
					#emit_signal("regalo_aceptado", "regalo_correcto_fase_%d" % fase_actual)
					if puntos_reputacion == 15 or puntos_reputacion == 15 or puntos_reputacion == 30 or puntos_reputacion == 45 or puntos_reputacion == 60 or puntos_reputacion == 75 or puntos_reputacion == 90 or puntos_reputacion == 105 or puntos_reputacion == 120 or puntos_reputacion == 135 or puntos_reputacion == 150: 
						$HearthSound.play()
					start_dialog("_regalo")
				else:
					start_dialog("_no_dinero")
			elif puntos_reputacion <120 and puntos_reputacion>=90:
				#pide 1000
				if amount >=100000:
					puntos_reputacion += PUNTOS_POR_REGALO
					puntos_reputacion = clamp(puntos_reputacion, 0, MAX_PUNTOS)
					#emit_signal("regalo_aceptado", "regalo_correcto_fase_%d" % fase_actual)
					if puntos_reputacion == 15 or puntos_reputacion == 15 or puntos_reputacion == 30 or puntos_reputacion == 45 or puntos_reputacion == 60 or puntos_reputacion == 75 or puntos_reputacion == 90 or puntos_reputacion == 105 or puntos_reputacion == 120 or puntos_reputacion == 135 or puntos_reputacion == 150: 
						$HearthSound.play()
					start_dialog("_regalo")
				else:
					start_dialog("_no_dinero")
			elif puntos_reputacion <150 and puntos_reputacion>=120:
				#pide 1000
				if amount >=1000000:
					puntos_reputacion += PUNTOS_POR_REGALO
					puntos_reputacion = clamp(puntos_reputacion, 0, MAX_PUNTOS)
					#emit_signal("regalo_aceptado", "regalo_correcto_fase_%d" % fase_actual)
					if puntos_reputacion == 15 or puntos_reputacion == 15 or puntos_reputacion == 30 or puntos_reputacion == 45 or puntos_reputacion == 60 or puntos_reputacion == 75 or puntos_reputacion == 90 or puntos_reputacion == 105 or puntos_reputacion == 120 or puntos_reputacion == 135 or puntos_reputacion == 150: 
						$HearthSound.play()
					start_dialog("_regalo")
				else:
					start_dialog("_no_dinero")
			save_girl_points()
			check_points()
		else:
			start_dialog("_no_regalo")
		
	Global.is_gift = false
	inventory_ui.visible = false
	##agregar script de la chica rica


func _on_btn_talk_pressed() -> void:
## talk
	if puntos_reputacion <= 120:
		VisualManager.visual_text_girl_data.girlName = npc_name
		VisualManager.visual_text_girl_data.map = get_parent().scene_file_path
		VisualManager.visual_text_girl_data.sceneName = str(npc_name)+"_saludo_normal"
		VisualManager.visual_text_girl_data.sceneCodeTxt = str(npc_name)+"_saludo_normal"
		GlobalStats.change_scene_async("res://Scenes/visual/visualTex.tscn")
	##else cambiar animacion para vestimenta
