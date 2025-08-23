extends Node

@export var girl = "npc_Irla"
@export var map = ""
@export var sceneName = ""
@export var codeText = ""
@onready var animations: AnimatedSprite2D = $SubViewportContainer/SubViewport/Animations
@export var action = "saludo"
#vestimenta apartir de que tan horny este con el player con los corazones
@export var girl_status = "normal"
@export var emocion = "normal"
@export var girl_points = 0
@export var next_action = ""

@onready var options_container: MarginContainer = $SubViewportContainer/SubViewport/OptionsContainer
@onready var btn_exit: Button = $SubViewportContainer/SubViewport/MarginContainer/Btn_exit

func _ready() -> void:
	#TimeManager.pause_time()
	TranslationManager.load_translations("res://language/testjson.json")
	light_status()
	print(VisualManager.visual_text_girl_data)
	check_girl_theme()
	load_girl_data()
	GlobalText.text_end.connect(next_dialogue)

func light_status():
	match GlobalStats.timeLights:
		"day":
			$SubViewportContainer/SubViewport/LightsDay.visible = true
			$SubViewportContainer/SubViewport/LightsAfternoon.visible = false
			$SubViewportContainer/SubViewport/LightsNight.visible = false
			$SubViewportContainer/SubViewport/LightsNightLate.visible = false
		"afternoon":
			$SubViewportContainer/SubViewport/LightsDay.visible = false
			$SubViewportContainer/SubViewport/LightsAfternoon.visible = true
			$SubViewportContainer/SubViewport/LightsNight.visible = false
			$SubViewportContainer/SubViewport/LightsNightLate.visible = false
		"night":
			$SubViewportContainer/SubViewport/LightsDay.visible = false
			$SubViewportContainer/SubViewport/LightsAfternoon.visible = false
			$SubViewportContainer/SubViewport/LightsNight.visible = true
			$SubViewportContainer/SubViewport/LightsNightLate.visible = false
		"lateNight":
			$SubViewportContainer/SubViewport/LightsDay.visible = false
			$SubViewportContainer/SubViewport/LightsAfternoon.visible = false
			$SubViewportContainer/SubViewport/LightsNight.visible = false
			$SubViewportContainer/SubViewport/LightsNightLate.visible = true

func _on_btn_exit_pressed() -> void:
	exit()

#girl 
func load_girl_data():
	girl = VisualManager.visual_text_girl_data.girlName
	AudioManager.start_song(str(girl)+"_THEME")
	map = VisualManager.visual_text_girl_data.map
	sceneName = VisualManager.visual_text_girl_data.sceneName
	codeText = VisualManager.visual_text_girl_data.sceneCodeTxt
	girl_points = GlobalStats.girl_points[girl].points
	create_girl_animation()
	create_text(sceneName, codeText)
	#falta cargar el status conforme a los corazones

func check_girl_status():
	GlobalStats.girl_points[girl].points
	
func check_girl_theme():
	pass

func create_text(scene, code):
	GlobalText.sceneName = scene
	GlobalText.sceneCodeTxt = code
	GlobalText._on_all_texts_displayed()

func create_girl_animation():
	animations.visible = true
	var animation_name = str(girl)+"_"+str(action)+"_"+str(girl_status)
	print(animation_name)
	animations.play(animation_name)
	
func next_dialogue():
	
	##le dice que hacer
	if next_action == "close":
		exit()
	else:
		options_container.visible = true
		btn_exit.visible = true
	
func _on_btn_sex_pressed() -> void:
	#si no cumple con los requisitos:
	options_container.visible = false
	btn_exit.visible = false
	
	if girl_points <120:
		#cambiar a imagen
		
		action = "angry"
		next_action = "close"
		sceneName = str(girl)+"_angry"
		codeText = str(girl)+"_angry"
		create_girl_animation()
	create_text(sceneName, codeText)

func exit():
	AudioManager.check_music()
	GlobalStats.change_scene_async(map)


func _on_btn_cita_pressed() -> void:
	#si no cumple con los requisitos:
	options_container.visible = false
	btn_exit.visible = false
	
	if girl_points <60:
		#cambiar a imagen
		
		action = "angry"
		next_action = "close"
		sceneName = str(girl)+"_angry"
		codeText = str(girl)+"_angry"
		create_girl_animation()
	create_text(sceneName, codeText)


func _on_btn_gift_pressed() -> void:
	#si no cumple con los requisitos:
	options_container.visible = false
	btn_exit.visible = false
	
	if girl_points <30:
		#cambiar a imagen
		
		action = "angry"
		sceneName = str(girl)+"_angry"
		codeText = str(girl)+"_angry"
		create_girl_animation()
		sceneName = str(girl)+"_negacion"
		codeText = str(girl)+"_negacion"
		print(str(girl)+"_negacion")
	elif girl_points >=30 and girl_points<60:
		sceneName = str(girl)+"_darA"
		codeText = str(girl)+"_darA"
	elif girl_points >=60 and girl_points<90:
		sceneName = str(girl)+"_darB"
		codeText = str(girl)+"_darB"
	elif girl_points >=90 and girl_points<120:
		sceneName = str(girl)+"_darC"
		codeText = str(girl)+"_darC"
	elif girl_points >=120 and girl_points<150:
		sceneName = str(girl)+"_darD"
		codeText = str(girl)+"_darD"
	
	create_text(sceneName, codeText)

func _on_btn_estatua_pressed() -> void:
	options_container.visible = false
	btn_exit.visible = false
	
	sceneName = str(girl)+"_estatua"
	codeText = str(girl)+"_estatua"
	create_text(sceneName, codeText)


func _on_btn_you_pressed() -> void:
	options_container.visible = false
	btn_exit.visible = false
	
	sceneName = str(girl)+"_presentacion"
	codeText = str(girl)+"_presentacion"
	create_text(sceneName, codeText)

func _on_btn_hombre_pressed() -> void:
	options_container.visible = false
	btn_exit.visible = false
	
	sceneName = str(girl)+"_hombres"
	codeText = str(girl)+"_hombres"
	create_text(sceneName, codeText)
