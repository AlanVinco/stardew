extends Control

@onready var line = $line
@onready var player_line = $player_line
@onready var shadow = $Shadow
@onready var player = $Player
@onready var video_stream_player: VideoStreamPlayer = $VideoStreamPlayer
@onready var audio: AudioStreamPlayer = $Audio
@onready var texture_hand_icon: TextureRect = $MarginContainer2/HandIcon/TextureHandIcon

@onready var label_hp: Label = $MarginContainer3/VBoxContainer/LabelHp
@onready var label_energy: Label = $MarginContainer3/VBoxContainer/LabelEnergy
@onready var label_attack: Label = $MarginContainer3/VBoxContainer/LabelAttack

# Posición final del player
var player_target_position := Vector2.ZERO

#func _ready():
	#start()

func start_interface_animation():
	line.visible = true
	var original_line_pos = line.position
	line.position.y -= 1000

	var tween = get_tree().create_tween()
	tween.tween_property(line, "position", original_line_pos, 0.8)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
	tween.tween_callback(Callable(self, "on_line_appeared"))

func on_line_appeared():
	player_line.visible = true
	shadow.visible = true
	player.visible = true

	var tween = get_tree().create_tween()
	tween.tween_property(player, "position", player_target_position, 0.5)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)

func start():
	check_armor_image()
	AudioManager.start_song("MENU_INTERFACE")
	audio.stream = load("res://audio/sound/stardew/interface_sound.ogg")
	audio.play()
	video_stream_player.visible = true
	video_stream_player.play()
	line.visible = false
	player_line.visible = false
	shadow.visible = false
	player.visible = false

	player_target_position = player.position
	player.position.x -= 1000  # Comienza fuera de pantalla
	check_unlock_hab()
	check_hand_item()
	check_stats()
	await get_tree().create_timer(0.1).timeout
	start_interface_animation()
	

func end():
	AudioManager.check_music()
	audio.stream = load("res://audio/sound/stardew/audio_interface_close.ogg")
	audio.play()
	video_stream_player.stop()
	video_stream_player.visible = false
	line.visible = false
	player_line.visible = false
	shadow.visible = false
	player.visible = false
	
func check_armor_image():
	match GlobalStats.armor:
		"":
			player.texture = load("res://Assets/ui/interface_player/player_final_bg.png")
			btn_remove.visible = false
		"PLANT ARMOR":
			player.texture = load("res://Assets/ui/interface_player/player_armor_1.png")
			btn_remove.visible = true
		"STONE ARMOR":
			player.texture = load("res://Assets/ui/interface_player/player_armor_2.png")
			btn_remove.visible = true
			
func check_unlock_hab():
	match GlobalStats.crafting_phase:
		"madera":
			$MarginContainer/HBoxContainer/Q_image.texture = load("res://Assets/icons/unlock_icon.png")
			$MarginContainer/HBoxContainer/W_image.texture = load("res://Assets/icons/unlock_icon.png")
			$MarginContainer/HBoxContainer/E_image2.texture = load("res://Assets/icons/unlock_icon.png")
			$MarginContainer/HBoxContainer/R_image3.texture = load("res://Assets/icons/unlock_icon.png")
		"piedra":
			$MarginContainer/HBoxContainer/W_image.texture = load("res://Assets/icons/unlock_icon.png")
			$MarginContainer/HBoxContainer/E_image2.texture = load("res://Assets/icons/unlock_icon.png")
			$MarginContainer/HBoxContainer/R_image3.texture = load("res://Assets/icons/unlock_icon.png")

func check_hand_item():
	texture_hand_icon.texture = Global.player_node.texture_hand_icon.texture

func check_stats():
	label_hp.text = tr("lbl_hp") +": "+ str(Stats.MAX_LIFE)
	label_energy.text = tr("lbl_energy") +": "+ str(Stats.MAX_ENERGY)
	label_attack.text = tr("lbl_attack") +": "+ str(total_damage())

func total_damage():
	if Stats.item_name_selected.contains("WOODEN"):
		return 10
	if Stats.item_name_selected.contains("STONE"):
		return 20
	else:
		return 0

@onready var btn_remove: Button = $Player/btn_remove


func _on_btn_remove_pressed() -> void:
	btn_remove.visible = false
	drop_armor()
	GlobalStats.armor = ""
	Global.player_node.check_armor_sprites_and_stats(GlobalStats.armor)
	AudioManager.sound.stream = load("res://audio/sound/ropa1.ogg")
	AudioManager.sound.play()
	check_stats()
	var tween = get_tree().create_tween()
	tween.tween_property(player, "self_modulate", Color.BLACK, 0.5)
	tween.tween_property(player, "self_modulate", Color.WHITE, 0.5)

	# Función anónima para cambiar la textura al finalizar
	tween.tween_callback(func(): player.texture = load("res://Assets/ui/interface_player/player_final_bg.png"))
	
	
func drop_armor():
	match GlobalStats.armor:
		"PLANT ARMOR":
			Global.spawn_item(Global.spawnable_items[53], Global.player_node.position)
		"STONE ARMOR":
			Global.spawn_item(Global.spawnable_items[54], Global.player_node.position)
	
