### Player.gd
class_name Player

extends CharacterBody2D

@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D
@export var movement_speed = 100.0
var is_moving = false
@export var can_move = true
# Scene-Tree Node referencesi
@onready var animated_sprite = $AnimatedSprite2D
@onready var interact_ui = $InteractUI
@onready var inventory_ui = $InventoryUI
@onready var inventory_hotbar = $InventoryHotbar
var last_direction := Vector2.DOWN

#HUD
@onready var progress_bar_hp: ProgressBar = $HUD/Progress/ProgressBarHP
@onready var progress_bar_energy: ProgressBar = $HUD/Progress/ProgressBarEnergy
@onready var progress_bar_mana: ProgressBar = $HUD/Progress/ProgressBarMana
@onready var label_hp: Label = $HUD/Label/LabelHP
@onready var label_energy: Label = $HUD/Label/LabelEnergy
@onready var label_mana: Label = $HUD/Label/LabelMana


# Variables
@export var speed = 10
@onready var camera_2d: Camera2D = $Camera2D

#ATTACK
signal current_target_changed(new_target)

var _current_target: Node2D = null

var current_target: Node2D:
	get:
		return _current_target
	set(value):
		if _current_target != value:
			_current_target = value
			emit_signal("current_target_changed", value)

var attack_range := 20.0 # valor para sword, cambiará según el arma

#@export var health = 100

var knockback: Vector2 = Vector2.ZERO
var knockback_friction := 800.0
var is_dead = false
var invulnerable = false

#SPIN
var can_Q_hab = false
var spin = false
var can_spin = true
var on_Q_cdr = false
@onready var qtimer: Timer = $Qtimer
@onready var recuperacio_q: ProgressBar = $InventoryHotbar/MarginContainer/HBoxContainer/Q_image/RecuperacioQ
@onready var timer_cdrq: Timer = $Qtimer/Timers/TimerCDRQ

#IRA W
@onready var animated_ira: AnimatedSprite2D = $AnimatedIra
@onready var animated_fx: AnimatedSprite2D = $AnimatedFX
@onready var tiempo_uso_w: Timer = $W_hab/TiempoUsoW
var can_W_hab = false
var W_activate = false
var W_IRA = false
var W_COUNT = 0
var NEX_HIT_IRA = false

var W_enable = false
var W_on_cdr = false
@onready var Wcdr: Timer = $W_hab/Wcdr
@onready var recuperacion_w: ProgressBar = $InventoryHotbar/MarginContainer/HBoxContainer/W_image/RecuperacionW

#SPELL E
@onready var animated_spell_e: AnimatedSprite2D = $animated_spell_E

var can_E_hab = false
var E_on_cdr = false
@onready var E_cdr: Timer = $E_SPELL/E_cdr
@onready var recuperacion_e: ProgressBar = $InventoryHotbar/MarginContainer/HBoxContainer/E_image2/RecuperacionE

##SPELL R

var can_R_hab = false
var spell_R = false
var can_spell_r = true
var on_R_cdr = false
@onready var recuperacion_r: ProgressBar = $InventoryHotbar/MarginContainer/HBoxContainer/R_image3/RecuperacionR
@onready var cdr_r: Timer = $SPELL_R/CDR_R

#INTERFAFCE
@onready var interface: CanvasLayer = $Interface
var show_interface = false

#sleep
@onready var btn_sleep: Button = $btn_test

#shovel
@onready var shovel_item: Node2D = $ShovelItem
#fork
@onready var fork_item: Node2D = $ForkItem


func _ready():
	check_armor_sprites_and_stats(GlobalStats.armor)
	posicion_original = animated_sprite.position
	# Set this node as the Player node
	$TimeLayer/CoinAnimation.play("idle")
	Global.set_player_reference(self)
	Global.set_camera_reference(camera_2d)
	Stats.stat_changed.connect(update_stats)
	Stats.playerNOEnergy.connect(die)
	update_stats()
	camera_2d.limit_left = -5
	camera_2d.limit_bottom = 665
	camera_2d.limit_right = 1160
	camera_2d.limit_top = -10
	check_phase()
	check_hand_item()

func _process(delta: float) -> void:
	if on_Q_cdr:
		recuperacio_q.visible = true
		recuperacio_q.value = timer_cdrq.time_left
	if W_on_cdr:
		recuperacion_w.visible = true
		recuperacion_w.value = Wcdr.time_left
	if E_on_cdr:
		recuperacion_e.visible = true
		recuperacion_e.value = E_cdr.time_left
	if on_R_cdr:
		recuperacion_r.visible = true
		recuperacion_r.value = cdr_r.time_left

# Movement & Animation
func _physics_process(delta: float) -> void:
	if is_dead:
		return

	# Si hay target de ataque y es válido, ir a él
	if current_target and is_instance_valid(current_target):
		var distance = global_position.distance_to(current_target.global_position)
		update_attack_range()

		if distance > attack_range:
			navigation_agent_2d.target_position = current_target.global_position
			is_moving = true
		else:
			is_moving = false
			if !spin and !spell_R:
				attack_target()
			return

	# Movimiento normal y navegación
	if is_moving:
		if !spin and !spell_R:
			$AnimatedSprite2D.play("walk")
		if navigation_agent_2d.is_navigation_finished():
			velocity = Vector2.ZERO
			is_moving = false
			return

		var next_path_position = navigation_agent_2d.get_next_path_position()
		var new_velocity = global_position.direction_to(next_path_position) * movement_speed

		if new_velocity.x != 0:
			$AnimatedSprite2D.flip_h = new_velocity.x > 0

		if navigation_agent_2d.avoidance_enabled:
			navigation_agent_2d.set_velocity(new_velocity)
		else:
			_on_navigation_agent_2d_velocity_computed(new_velocity)
	else:
		if !spin and !spell_R:
			$AnimatedSprite2D.play("idle")
		velocity = Vector2.ZERO

	# Knockback
	if knockback.length() > 0.1:
		velocity += knockback
		knockback = knockback.move_toward(Vector2.ZERO, knockback_friction * delta)
	else:
		knockback = Vector2.ZERO

	# Solo una llamada a move_and_slide
	move_and_slide()

		
func _input(event):
	if is_dead:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_RIGHT and event.pressed and can_move:
		var mouse_position = get_global_mouse_position()
		var space_state = get_world_2d().direct_space_state

		var shape := CircleShape2D.new()
		shape.radius = 8.0

		var transform := Transform2D()
		transform.origin = mouse_position

		var query := PhysicsShapeQueryParameters2D.new()
		query.shape = shape
		query.transform = transform
		#query.collision_mask = 9 # asegúrate que tus enemigos están en esta capa

		var results = space_state.intersect_shape(query)
		#print(results[0].shape)
		if results.size() > 0 and (Stats.item_selected == "SWORD" or Stats.item_selected == "BOW") and Stats.energy >1:
			var collider = results[0].collider
			if collider and collider.is_in_group("enemy"):
				current_target = collider
				is_moving = true
				return

		# Si no se hizo clic sobre un enemigo
		current_target = null
		navigation_agent_2d.target_position = mouse_position
		is_moving = true


	if event.is_action_pressed("ui_inventory") and !Global.is_gift:
		inventory_ui.visible = !inventory_ui.visible
		get_tree().paused = !get_tree().paused
		inventory_hotbar.visible = !inventory_hotbar.visible
		##spin
	if event.is_action_pressed("hab_Q"):
		if can_Q_hab and Stats.mana >=10:
			if can_spin  and !on_Q_cdr and !spell_R:
				Stats.expend_mana(10)
				spin = true
				can_spin = false
				animated_sprite.play("start_spin")
	if event.is_action_pressed("hab_W"):
		if can_W_hab and !W_activate and !W_on_cdr and Stats.mana >=10:
			Stats.expend_mana(10)
			ira_start()
	if event.is_action_pressed("hab_E"):
		if can_E_hab and !E_on_cdr and Stats.mana >=10:
			Stats.expend_mana(10)
			spell_E()
	if event.is_action_pressed("ESC"):
		#var paused
		#get_tree().paused = !get_tree().paused
		#paused = get_tree().paused
		show_interface = !show_interface
		if show_interface:
			TimeManager.pause_time()
			interface.visible = true
			$Interface/PlayerInterface.start()
		else:
			TimeManager.resume_time()
			interface.visible = false
			$Interface/PlayerInterface.end()
		#can_move = interface.visible
		#is_moving =  interface.visible
		#interface.visible = !interface.visible

		
# Apply the effect of the item (if possible)
func apply_item_effect(item):
	match item["effect"]:
		"ENERGY":
			if Stats.energy < Stats.MAX_ENERGY:
				var heal_amount = check_quantity_heal_energy(item["name"])
				print(heal_amount)
				Stats.energy = min(Stats.energy + heal_amount, Stats.MAX_ENERGY)
				heal_effect_yellow()

		"HEAL":
			if Stats.life < Stats.MAX_LIFE:
				var heal_amount = check_quantity_heal_energy(item["name"])
				Stats.life = min(Stats.life + heal_amount, Stats.MAX_LIFE)
				heal_effect_green()

		"HEAL ENERGY":
			var heal_amount = check_quantity_heal_energy(item["name"])

			var healed = false

			if Stats.life < Stats.MAX_LIFE:
				Stats.life = min(Stats.life + heal_amount, Stats.MAX_LIFE)
				heal_effect_green()
				healed = true

			if Stats.energy < Stats.MAX_ENERGY:
				Stats.energy = min(Stats.energy + heal_amount, Stats.MAX_ENERGY)
				heal_effect_yellow()
				healed = true

			if not healed:
				print("Vida y energía ya están al máximo.")

		"Stamina":
			speed += 50
			print("Speed increased to ", speed)
		"Slot Boost":
			Global.increase_inventory_size(5)
			print("Slots increased to ", Global.inventory.size())
		"ARMOR LVL 1":
			AudioManager.sound.stream = load("res://audio/sound/ropa1.ogg")
			AudioManager.sound.play()
			check_armor_sprites_and_stats("PLANT ARMOR")
		"ARMOR LVL 2":
			AudioManager.sound.stream = load("res://audio/sound/ropa1.ogg")
			AudioManager.sound.play()
			check_armor_sprites_and_stats("STONE ARMOR")
		_:
			print("There is no effect for this item")
			
# Use hotbar items on key 1 - 5 press		
func use_hotbar_item(slot_index):
	if slot_index < Global.hotbar_inventory.size():
		var item = Global.hotbar_inventory[slot_index]
		if item != null:
			# Use item
			var item_usable = check_item_type(item)
			if item_usable:
				#apply_item_effect(item)
				# Remove item
				item["quantity"] -= 1
				if item["quantity"] <= 0:
					Stats.item_selected = ""
					Stats.item_name_selected = ""
					Global.hotbar_inventory[slot_index] = null
					Global.remove_item(item["type"], item["effect"])
				Global.inventory_updated.emit()
		else:
			Stats.item_selected = ""
			Stats.item_name_selected = ""
			check_hand_item()

# Hotbar shortcuts
func _unhandled_input(event):
	if is_dead:
		return
	if event is InputEventKey and event.pressed:
		# Then check for specific keys
		for i in range(Global.hotbar_size):
			# Assuming keys 1-5 are mapped to actions "hotbar_1" to "hotbar_5" in the Input Map
			if Input.is_action_just_pressed("hotbar_" + str(i + 1)):
				use_hotbar_item(i)
				Stats.item_hot_bar_index = i
				break


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity

func check_item_type(item):
	Stats.item_selected = item.type
	Stats.item_name_selected = item.name
	check_hand_item()
	if item.type == "HOE":
		return false
	if item.type == "AXE":
		return false
	if item.type == "PICKAXE":
		return false
	if item.type == "BUCKET":
		return false
	if item.type.contains("SEED"):
		return false
	if item.type == "SWORD":
		return false
	if item.type == "BOW":
		return false
	if item.type == "ROD":
		return false
	if item.effect != "":
		apply_item_effect(item)
		return true
	else:
		check_hand_item()
		#return true
	

func update_stats():
	#print(Stats.MAX_ENERGY, "ENERGIA")
	progress_bar_hp.max_value = Stats.MAX_LIFE
	progress_bar_hp.value = Stats.life
	label_hp.text = str(Stats.life, " %")
	
	progress_bar_energy.max_value = Stats.MAX_ENERGY
	progress_bar_energy.value = Stats.energy
	label_energy.text = str(Stats.energy, " %")
	
	progress_bar_mana.value = Stats.mana
	label_mana.text = str(Stats.mana, " %")


func _play_walk_animation(direction: Vector2) -> void:
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			animated_sprite.play("walk_right")
		else:
			animated_sprite.play("walk_left")
	else:
		if direction.y > 0:
			animated_sprite.play("walk_down")
		else:
			animated_sprite.play("walk_up")


func _play_idle_animation() -> void:
	animated_sprite.play("idle")
	#if abs(last_direction.x) > abs(last_direction.y):
		#if last_direction.x > 0:
			#animated_sprite.play("idle_right")
		#else:
			#animated_sprite.play("idle_left")
	#else:
		#if last_direction.y > 0:
			#animated_sprite.play("idle_down")
		#else:
			#animated_sprite.play("idle_up")

##test pesca

# GameManager.gd (autoload)

func _on_button_pressed() -> void:
	$Button.visible = false
	if !is_dead:
		Stats.expend_energy(10)
		Global.use_item("ROD", "")
		Global.start_fishing_game()

func can_fishing(value):
	if Stats.energy >1:
		$Button.visible = value

##ATTACK
func update_attack_range():
	if Stats.item_selected == "SWORD":
		attack_range = 20.0
	elif Stats.item_selected == "BOW":
		attack_range = 150.0
	else:
		attack_range = 0.0 # no puede atacar

func attack_target():
	if Stats.item_selected == "SWORD":
		$AnimatedSprite2D.play("attack_melee")
		
	elif Stats.item_selected == "BOW":
		$AnimatedSprite2D.play("attack_ranged")
		fire_arrow_to_target()

@export var arrow_scene: PackedScene

func fire_arrow_to_target():
	pass
	#if not is_instance_valid(current_target): return
#
	#var arrow = arrow_scene.instantiate()
	#arrow.global_position = global_position
	#arrow.direction = (current_target.global_position - global_position).normalized()
	#get_tree().current_scene.add_child(arrow)


func _on_animated_sprite_2d_frame_changed() -> void:
	if animated_sprite.animation == "attack_melee" and (animated_sprite.frame == 1 or animated_sprite.frame == 4):
		check_hit_sound()
		if current_target and current_target.has_method("take_damage"):
			current_target.take_damage(current_total_mele_damage()) # asume que tu enemigo tiene esta función
			##DA UN HIT Y LA DESACTIVA
			if W_activate:
				disabled_hit_W(true)
	if animated_sprite.animation == "walk" and animated_sprite.frame == 1:
		$PasosSound.pitch_scale = randf_range(1.0, 2.0)
		$PasosSound.stream = load("res://audio/sound/stardew/paso1.ogg")
		$PasosSound.play()
	if animated_sprite.animation == "walk" and animated_sprite.frame == 5:
		$PasosSound.pitch_scale = randf_range(1.0, 2.0)
		$PasosSound.stream = load("res://audio/sound/stardew/paso1.ogg")
		$PasosSound.play()
			
	if animated_sprite.animation == "attack_ranged" and animated_sprite.frame == 3:
		check_hit_sound()
		if current_target and current_target.has_method("take_damage"):
			current_target.take_damage(current_total_ranged_damage()) # asume que tu enemigo tiene esta función


func _on_animated_sprite_2d_animation_changed() -> void:
	if animated_sprite.animation == "attack_melee":
		if animated_sprite.flip_h:
			$AnimatedSlashRight.visible = true
			$AnimatedSlashRight.play("slash")
		else:
			$AnimatedSlash.visible = true
			$AnimatedSlash.play("slash")
	
	else:
		$AnimatedSlash.visible = false
		$AnimatedSlash.stop()
		$AnimatedSlashRight.visible = false
		$AnimatedSlashRight.stop()

#golpe del enemy
func take_damage(amount):
	print("player recibio un golpe de: ",amount)
	if invulnerable == false:
		set_shake(true)
		$GolpeAlPlayer.play()
		$CPUParticles2D.emitting = true
		hit_effect()
		#print("LE PEGO AL PLAYER")
		Stats.life -= amount
		if Stats.life <= 0 and !is_dead:
			die()
		elif Stats.life > 0 and !is_dead:
			update_stats()
		await get_tree().create_timer(1.0).timeout
		set_shake(false)
	#elif Stats.life < 0 and !is_dead:
		#pass

func apply_impulse(force: Vector2):
	#print("LE APORTO FORCE ", force)
	knockback += (force * 4)

func die():
	AudioManager.sound.stream = load("res://audio/sound/stardew/dead_song.ogg")
	AudioManager.sound.play()
	animated_sprite.stop()
	invulnerable = true
	is_dead = true
	can_move = false
	#current_target = null
	velocity = Vector2.ZERO
	animated_sprite.play("die")
	navigation_agent_2d.set_velocity(Vector2.ZERO)
	navigation_agent_2d.target_position = global_position
	await get_tree().create_timer(5.0).timeout
	Global.check_desmayo()
	


func check_hit_sound():
	if animated_sprite.animation == "attack_melee":
		Global.use_item("SWORD", "")
		$HitSounds.stream = load("res://audio/sound/goblin/golpe_palo.mp3")
		$HitSounds.pitch_scale = randf_range(1.0, 2.0)
		$HitSounds.play()
	else:
		Global.use_item("BOW", "")
		$HitSounds.stream = load("res://audio/sound/stardew/flecha_unidad.ogg")
		$HitSounds.pitch_scale = randf_range(1.0, 2.0)
		$HitSounds.play()

var posicion_original: Vector2
func hit_effect():
	animated_sprite.self_modulate = Color(1.5, 0.2, 0.2) # Rojo fuerte temporal
	var tween = create_tween()

	# Volver rápidamente a color normal
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1, 1), 0.1)
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1), 0.1)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	# Shake
	var shake_strength = 2
	for i in range(3):
		var offset = Vector2(randi_range(-shake_strength, shake_strength), randi_range(-shake_strength, shake_strength))
		tween.tween_property(animated_sprite, "position", posicion_original + offset, 0.05).set_delay(0.05 * i)
		tween.tween_property(animated_sprite, "position", posicion_original, 0.05).set_delay(0.05 * i + 0.025)

#DAÑO DAMAGE
func current_total_mele_damage():
	Stats.expend_energy(1)
	if !W_activate:
		if Stats.item_name_selected.contains("WOODEN"):
			return randf_range(1, 10)
		if Stats.item_name_selected.contains("STONE"):
			return randf_range(10, 20)
		else:
			return 0
	elif W_activate:
		#si esta activa pero no tiene ira o si tiene ira
		if NEX_HIT_IRA:
			hit_ira()
			return 1000
		else:
			return randf_range(50, 100)
	else:
		return 0

func current_total_ranged_damage():
	Stats.expend_energy(1)
	if Stats.item_name_selected.contains("WOODEN"):
		return randf_range(0, 7)
	if Stats.item_name_selected.contains("STONE"):
		return randf_range(0, 15)

func heal_effect_green():
	$Heal.play()
	animated_sprite.self_modulate = Color(0.2, 1.5, 0.2) # Verde fuerte temporal
	var tween = create_tween()
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1, 1), 1.0)
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1), 1.0)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

func heal_effect_yellow():
	$Energy.play()
	animated_sprite.self_modulate = Color(1.5, 1.5, 0.2) # Amarillo fuerte temporal
	var tween = create_tween()
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1, 1), 1.0)
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1), 1.0)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

func heal_effect_blue():
	
	animated_sprite.self_modulate = Color(0.2, 0.2, 1.5) # Azul fuerte temporal
	var tween = create_tween()
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1, 1), 1.0)
	tween.tween_property(animated_sprite, "self_modulate", Color(1, 1, 1), 1.0)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


func check_quantity_heal_energy(data):
	match data:
			"SLIME MEAT", "PLAYERVISUAL":
				return 20
			"WATER BOTTLE":
				return 50
			"FISH LVL 1":
				return 50
			"FISH LVL 2":
				return 80
			"FISH LVL 3":
				return 100
			"FISH LVL 4":
				return 150
			"FISH LVL 5":
				return 180
			"FISH LVL 6":
				return 200

#SHAKE
var shake_enabled: bool = false  # Controla si el shake está activo o no
var shake_intensity: float = 5.0  # Intensidad del shake (en píxeles)
var shake_duration: float = 0.1  # Duración de cada movimiento del shake

@onready var shake_timer =  $ShakeTimer

# Función para activar/desactivar el shake
func set_shake(enabled: bool):
	shake_enabled = enabled
	
	if not shake_enabled:
		shake_timer.stop()
		camera_2d.offset = Vector2.ZERO  
	if shake_enabled == true:
		shake_timer.start()

# Función que se ejecuta cada vez que el Timer termina
func _on_shake_timer_timeout():
	if shake_enabled:
		var target_offset = Vector2(
			randf_range(-shake_intensity, shake_intensity),
			randf_range(-shake_intensity, shake_intensity))
		
		var tween = create_tween()
		tween.tween_property(camera_2d, "offset", target_offset, shake_duration)
	else:
		var tween = create_tween()
		tween.tween_property(camera_2d, "offset", Vector2.ZERO, shake_duration)

##QUITAR ES SLEEP
func _on_btn_test_pressed() -> void:
	#Global.player_node.can_move = false
	GlobalStats.change_scene_async("res://Scenes/new_day/new_day.tscn")

#spin
func check_phase():
	match GlobalStats.crafting_phase:
		"madera":
			$InventoryHotbar/MarginContainer/HBoxContainer/Q_image.visible = false
			$InventoryHotbar/MarginContainer/HBoxContainer/W_image.visible = false
			$InventoryHotbar/MarginContainer/HBoxContainer/E_image2.visible = false
			$InventoryHotbar/MarginContainer/HBoxContainer/R_image3.visible = false
			
		"piedra":
			can_Q_hab = true
			$InventoryHotbar/MarginContainer/HBoxContainer/Q_image.visible = true

func _on_qtimer_timeout() -> void:
	$SPINArea2D/CollisionShape2D.disabled = true
	invulnerable = false
	on_Q_cdr = true
	can_spin = true
	spin = false
	recuperacio_q.visible = true
	#print("empezar cdr")
	timer_cdrq.start()


func _on_animated_sprite_2d_animation_finished() -> void:
	##si termina la animacion de preparar Q empezar a girar
	if animated_sprite.animation == "start_spin":
		invulnerable = true
		$Qsound.play()
		$SPINArea2D/CollisionShape2D.disabled = false
		animated_sprite.play("spin")
		qtimer.start()
		
	elif animated_sprite.animation == "start_spell_r":
		animated_sprite.play("spell_r_charge")
	elif animated_sprite.animation == "Spell_r_finish":
		#TERMINO R
		spell_R = false

func _on_timer_cdrq_timeout() -> void:
	$hab_ready_sound.play()
	on_Q_cdr = false
	recuperacio_q.visible = false

@onready var spin_damage_timer: Timer = $SPINArea2D/SpinDamageTimer

var enemies_in_area: Array = []
func _on_spin_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("take_damage") and body not in enemies_in_area:
		enemies_in_area.append(body)
		print(enemies_in_area)

	if spin_damage_timer.is_stopped():
		spin_damage_timer.start()

func _on_spin_area_2d_body_exited(body: Node2D) -> void:
	enemies_in_area.erase(body)
	if enemies_in_area.is_empty():
		spin_damage_timer.stop()

func _on_spin_damage_timer_timeout() -> void:
	print("GIRO TIMER")
	if animated_sprite.animation != "spin":
		spin_damage_timer.stop()
		return

	for enemy in enemies_in_area:
		if is_instance_valid(enemy) and enemy.has_method("take_damage"):
			enemy.take_damage(randf_range(5, 20))

#IRA W
func ira_start():
	$W_hab/W_CHARGE_SOUND.play()
	if NEX_HIT_IRA:
		animated_fx.play("IRA_CARGADA")
		W_activate = true
		tiempo_uso_w.start()
	else:
		tiempo_uso_w.start()
		W_activate = true
		animated_fx.play("ira")
	
	#animated_ira.flip_h = animated_sprite.flip_h
	#animated_ira.play("ira")
	#$Ira_grito_sound.play()

func disabled_hit_W(value):
	tiempo_uso_w.stop()
	
	if value == true:
		if W_COUNT == 0:
			W_COUNT = 1
			NEX_HIT_IRA = true
		else:
			NEX_HIT_IRA = false
			W_COUNT = 0
	else:
		NEX_HIT_IRA = false
		W_COUNT = 0
	W_activate = false
	animated_fx.stop()
	Wcdr.start()
	W_on_cdr = true

func _on_tiempo_uso_w_timeout() -> void:
	disabled_hit_W(false)
	

func _on_wcdr_timeout() -> void:
	$hab_ready_sound.play()
	if NEX_HIT_IRA:
		ira_start()
	else:
		recuperacion_w.visible = false
		W_on_cdr = false

func hit_ira():
	animated_ira.flip_h = animated_sprite.flip_h
	animated_ira.play("ira")
	$Ira_grito_sound.play()

func _on_animated_ira_frame_changed() -> void:
	if animated_ira.frame == 6:
		$Ira_grito_sound/hit_ira_sound.play()
		set_shake(true)
		await get_tree().create_timer(3.0).timeout
		set_shake(false)


#SPELL E

func spell_E():
	animated_spell_e.visible = true
	animated_sprite.visible = false
	animated_spell_e.play("speed")
	heal_effect_yellow()
	$E_SPELL/TIME_SPEED.start()
	movement_speed = 200.0
	E_cdr.start()
	E_on_cdr = true

func _on_e_cdr_timeout() -> void:
	$hab_ready_sound.play()
	E_on_cdr = false
	recuperacion_e.visible = false

func _on_time_speed_timeout() -> void:
	animated_spell_e.stop()
	animated_spell_e.visible = false
	animated_sprite.visible = true
	movement_speed = 100.0
	
	
#HAND ICON revisa que arma tiene seleccionada
@onready var texture_hand_icon: TextureRect = $InventoryHotbar/MarginContainer2/HandIcon/TextureHandIcon

func check_hand_item():
	#print("se activo revisar mano")
	if Stats.item_name_selected.contains("SWORD"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/sword_icon.png")
		shovel_item.cancel_shovel()
		fork_item.cancel_fork()
	elif Stats.item_name_selected.contains("BOW"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/arrow_hand_icon.png")
		shovel_item.cancel_shovel()
		fork_item.cancel_fork()
	elif Stats.item_name_selected.contains("SHOVEL"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/shovel_icon.png")
		shovel_item.use_wood_shovel_item()
		fork_item.cancel_fork()
	elif Stats.item_name_selected.contains("DIGGING"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/digging_icon.png")
		fork_item.use_wood_fork()
		shovel_item.cancel_shovel()
	elif Stats.item_name_selected.contains("ROD"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/rod_icon.png")
		fork_item.cancel_fork()
		shovel_item.cancel_shovel()
	elif Stats.item_name_selected.contains("BUCKET"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/bucket_icon.png")
		fork_item.cancel_fork()
		shovel_item.cancel_shovel()
	elif Stats.item_name_selected.contains("PICKAXE"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/pickaxe_icon.png")
		fork_item.cancel_fork()
		shovel_item.cancel_shovel()
	elif Stats.item_name_selected.contains("AXE"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/axe_icon.png")
		fork_item.cancel_fork()
		shovel_item.cancel_shovel()
	elif Stats.item_name_selected.contains("HOE"):
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/hoe_icon.png")
		fork_item.cancel_fork()
		shovel_item.cancel_shovel()
	else:
		texture_hand_icon.texture = load("res://Assets/ui/hand_icon/hand_icon.png")
		shovel_item.cancel_shovel()
		fork_item.cancel_fork()
		
func check_armor_sprites_and_stats(value):
	GlobalStats.armor = value
	match  value:
		"PLANT ARMOR":
			animated_sprite.sprite_frames = load("res://Scenes/player/Player PLANT ARMOR.tres")
		"STONE ARMOR":
			animated_sprite.sprite_frames = load("res://Scenes/player/player_armor3.tres")
		_:
			animated_sprite.sprite_frames = load("res://Scenes/player/Player_normal_sprites.tres")


func _on_button_2_time_pressed() -> void:
	TimeManager.hour += 1


func _on_button_2_time_2_pressed() -> void:
	TimeManager.hour -= 1
