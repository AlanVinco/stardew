class_name Golem
extends CharacterBody2D

@export var is_enemy = true

@export var max_health = 100
@export var health = 100
@onready var life_bar: ProgressBar = $HP/ProgressBar

func take_damage(amount: int):
	#$HitSound.pitch_scale = randf_range(1.0, 2.0)
	#print("slime recibio ", amount)
	$CPUParticles2D.emitting = true
	$HitSound.play()
	hit_effect()
	print(health)
	health -= amount
	updateHPbar()
	
	if health <= 0:
		check_death()
		#queue_free()

@export var EnemyName = ""
@export var player: NodePath
@onready var player_node = get_node(player)

@export var max_speed = 150.0
@export var acceleration = 50.0

@onready var label = $Label
@onready var fsm: FiniteStateMachine = $FiniteStateMachine

@export var damage = 5
#@export var life = 100
@onready var animator: AnimatedSprite2D = $animator

var is_dead = false  # Nueva variable
@export var is_invulnerable = false

@onready var golem_beging_state: GolemBegingState = $FiniteStateMachine/GolemBegingState
@onready var golem_idle_state: GolemIdleState = $FiniteStateMachine/GolemIdleState
@onready var golem_walk_state: GolemWalkState = $FiniteStateMachine/GolemWalkState
@onready var golem_smash_state: Node = $FiniteStateMachine/GolemSmashState
@onready var golem_ranged_state: GolemRangedState = $FiniteStateMachine/GolemRangedState
@onready var golem_die_state: GolemDieState = $FiniteStateMachine/GolemDieState

@export var is_scene = false
@export var move_manually = false
@export var move_to: Vector2

signal animMorir 
signal endScene
signal all_zombies_defeated

@export var player_local_position = 0

var sprite_offset = Vector2(-28, -31)  # Offset fijo para centrar el sprite
var posicion_original: Vector2

func _ready():
	set_physics_process(false)
	posicion_original = animator.position
	player_node = Global.player_node
	conect_states()
	#updateHPbar()
	updateHPbar()
	
@onready var ray_cast_2d = $RayCast2D

func _process(delta: float) -> void:
	if player_node:
		# Convierte la posición global del jugador a coordenadas locales del enemigo
		player_local_position = to_local(player_node.global_position)
		ray_cast_2d.target_position = player_local_position
		#update_sprite_direction()

func updateHPbar():
	life_bar.max_value = max_health
	life_bar.value = health
	#$CanvasLayer/ProgressBar.value = life

func check_death():
	if health <= 0 and !is_dead:
		is_dead = true  
		fsm.set_physics_process(false)  # 🔴 Desactivar FSM
		fsm.change_state(golem_die_state)
		await get_tree().create_timer(1.0).timeout
		endScene.emit()
		

func _on_enemy_died():
	await get_tree().create_timer(1.0).timeout
	endScene.emit()


func hit_effect():
	animator.self_modulate = Color(1.5, 0.2, 0.2) # Rojo fuerte temporal # Blanco fuerte
	var tween = create_tween()
	tween.tween_property(animator, "self_modulate", Color(1, 1, 1, 1), 0.1)  # Breve flash blanco
	tween.tween_property(animator, "self_modulate", Color(1, 1, 1), 0.1)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)

	# Shake (sacudida)
	var shake_strength = 2
	for i in range(3):
		var offset = Vector2(randi_range(-shake_strength, shake_strength), randi_range(-shake_strength, shake_strength))
		tween.tween_property(animator, "position", posicion_original + offset, 0.05).set_delay(0.05 * i)
		tween.tween_property(animator, "position", posicion_original, 0.05).set_delay(0.05 * i + 0.025)

@export var attack_range: float = 100.0  # distancia para ataques cuerpo a cuerpo
@export var ranged_attack_range: float = 250.0  # para decidir si debe atacar a distancia

var player_pos_state = "ranged"

var is_attack = false
#
func _on_area_2d_body_entered(body: Node2D) -> void:
	#si esta en el rango de vision va hacia el 
	if body is Player:
		player_pos_state = "walk"
		
func _on_area_2d_body_exited(body: Node2D) -> void:
	#si se sale del rango de vision entonces lanza piedra
	if body is Player:
		player_pos_state = "ranged"


func _on_smash_area_body_entered(body: Node2D) -> void:
	#si esta a mele entonces lanza golpe a mele 
	if body is Player:
		player_pos_state = "melee"


func _on_smash_area_body_exited(body: Node2D) -> void:
	#si se sale del rango a mele entonces vuelve a vision de el
	if body is Player:
		player_pos_state = "walk"
		
func conect_states():
	golem_beging_state.start_attack.connect(func(): if !is_dead: fsm.change_state(golem_idle_state))
	
	golem_idle_state.smash_attack.connect(func(): if !is_dead: fsm.change_state(golem_smash_state))
	golem_idle_state.ranged_attack.connect(func(): if !is_dead: fsm.change_state(golem_ranged_state))
	golem_idle_state.walk.connect(func(): if !is_dead: fsm.change_state(golem_walk_state))
	
	golem_ranged_state.finish_ranged_attack.connect(func(): if !is_dead: fsm.change_state(golem_idle_state))
	golem_smash_state.finish_smash_attack.connect(func(): if !is_dead: fsm.change_state(golem_idle_state))
	golem_walk_state.finish_walk.connect(func(): if !is_dead: fsm.change_state(golem_idle_state))

##SONIDOS
func _on_animator_frame_changed() -> void:
	##beging
	if animator.animation == "beging" and animator.frame == 2:
		$Sounds/Start1.play()
	if animator.animation == "beging" and animator.frame == 5:
		$Sounds/Start2.play()
	if animator.animation == "beging" and animator.frame == 8:
		$Sounds/Start3.play()
	if animator.animation == "beging" and animator.frame == 11:
		$Sounds/Start4.play()
		#SMASH
	if animator.animation == "smash" and animator.frame == 4:
		$Sounds/Smash1.play()
	if animator.animation == "big_smash" and animator.frame == 1:
		$Sounds/BigSmash.play()
	if animator.animation == "lanzar" and animator.frame == 1:
		$Sounds/SacarPiedra.play()
	if animator.animation == "walk" and animator.frame == 2:
		$Sounds/Paso.play()
	if animator.animation == "walk" and animator.frame == 4:
		$Sounds/Paso.play()
	if animator.animation == "die" and animator.frame == 1:
		$Sounds/GolemDie.play()
	if animator.animation == "die" and animator.frame == 4:
		$Sounds/Start3.play()
