class_name EnemySlime
extends CharacterBody2D

@export var is_enemy = true

@export var health = 100
@onready var life_bar: ProgressBar = $LifeBar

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

@export var max_speed = 40.0
@export var acceleration = 50.0

@onready var label = $Label
@onready var fsm: FiniteStateMachine = $FiniteStateMachine as FiniteStateMachine

@export var damage = 5
#@export var life = 100
@export var animator: AnimatedSprite2D

var is_dead = false  # Nueva variable
@export var is_invulnerable = false

@onready var slime_idle_state: SlimeIdleState = $FiniteStateMachine/SlimeIdleState
@onready var slime_attack_state: SlimeAttackState = $FiniteStateMachine/SlimeAttackState
@onready var slime_die_state: SlimeDieState = $FiniteStateMachine/SlimeDieState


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
	posicion_original = animator.position
	player_node = Global.player_node
	#updateHPbar()
	
	# No cambiar estados si está muerto
	slime_idle_state.start_attack.connect(func(): if !is_dead: fsm.change_state(slime_attack_state))
	slime_attack_state.back_to_idle.connect(func(): if !is_dead: fsm.change_state(slime_idle_state))
	life_bar.max_value = health
	updateHPbar()
	#chain_idle_state.explosion_attack.connect(func(): if !is_dead: fsm.change_state(explosion_state))
	#chain_idle_state.hook_attack.connect(func(): if !is_dead: fsm.change_state(hook_attack_state))
	#spin_attack_state.termino_de_girar.connect(func(): if !is_dead: fsm.change_state(chain_idle_state))
	#hook_attack_state.termino_de_hookear.connect(func(): if !is_dead: fsm.change_state(chain_idle_state))
	#explosion_state.termino_de_explotar.connect(func(): if !is_dead: fsm.change_state(chain_idle_state))

	
@onready var ray_cast_2d = $RayCast2D

func _process(delta: float) -> void:
	if player_node:
		# Convierte la posición global del jugador a coordenadas locales del enemigo
		player_local_position = to_local(player_node.global_position)
		ray_cast_2d.target_position = player_local_position
		#update_sprite_direction()

func update_text(txt):
	if label:
		label.text = str(txt)

func updateHPbar():
	life_bar.value = health
	#$CanvasLayer/ProgressBar.value = life

#func _on_area_baja_salud_area_entered(area: Area2D) -> void:
	#if area.name == "Hitbox":
		#decrease_boos_life()


func check_death():
	if health <= 0 and !is_dead:
		is_dead = true  
		fsm.set_physics_process(false)  # 🔴 Desactivar FSM
		fsm.change_state(slime_die_state)
		await get_tree().create_timer(1.0).timeout
		endScene.emit()
		


func _on_enemy_died():
	await get_tree().create_timer(1.0).timeout
	endScene.emit()


func _on_animations_animation_finished() -> void:
	if animator.animation == "die":
		Global.spawn_item(Global.spawnable_items[5], position)
		queue_free()


#func _on_make_damage_timeout() -> void:
	#player_node.decrease_life(damage)

#func _on_areaa_daño_player_body_entered(body: Node2D) -> void:
	#if body.name == "Player":
		#$makeDamage.start()
		#body.decrease_life(damage)
#
#
#func _on_areaa_daño_player_body_exited(body: Node2D) -> void:
	#if body.name == "Player":
		#$makeDamage.stop()


#func _on_area_entra_daño_area_entered(area: Area2D) -> void:
	#if area.name == "Hitbox":
		#print(player_node.damage)
		#life -= player_nde.damage
		#updateHPbar()
#
		#if life <= 0:  # Si la vida llega a 0, activa el estado de muerte
			#check_death()


#func decrease_boos_life():
	#if is_invulnerable == false:
		#life -= player_node.damage
		#updateHPbar()
#
		#if life <= 0:  # Si la vida llega a 0, activa el estado de muerte
			#check_death()


#func _on_explosion_body_entered(body: Node2D) -> void:
	#if body.name == "Player":
		#body.decrease_life(damage + 30)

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


func _on_animations_animation_changed() -> void:
	if animator.animation == "attack":
		$AttackSound.pitch_scale = randf_range(1.0, 2.0)
		$AttackSound.play()
		$HitPlayer/CollisionShape2D.disabled = false
	else:
		$HitPlayer/CollisionShape2D.disabled = true
