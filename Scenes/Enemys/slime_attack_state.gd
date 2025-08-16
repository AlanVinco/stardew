extends State
class_name SlimeAttackState

@export var actor: EnemySlime

signal back_to_idle

var direction: Vector2 = Vector2.ZERO
var speed: float = 200.0
var has_attacked = false
var duration = 0.5  # duración máxima del dash
var target_position: Vector2

func _ready():
	set_physics_process(false)

func _enter_state():
	set_physics_process(true)
	actor.update_text("attack")
	actor.animator.play("attack")
	has_attacked = false

	# Calcular dirección y destino
	var player_pos = actor.player_node.global_position
	var slime_pos = actor.global_position
	direction = (player_pos - slime_pos).normalized()
	target_position = slime_pos + direction * 100  # Puedes ajustar esta distancia

	# Iniciar un temporizador de seguridad por si nunca llega
	await get_tree().create_timer(duration).timeout
	stop_attack()

func _physics_process(delta):
	if has_attacked:
		return

	var collision = actor.move_and_collide(direction * speed * delta)
	var push_vector = direction * 100
	$"../../HitPlayer".push_vector = push_vector
	if collision and collision.get_collider().has_method("take_damage"):
		## Aplica daño
		##collision.get_collider().take_damage(actor.damage)
#
		## Empuja al jugador
		#if collision.get_collider().has_method("apply_impulse"):
			#collision.get_collider().apply_impulse(push_vector)
		#elif collision.get_collider().has_variable("velocity"):
			#collision.get_collider().velocity += push_vector

		stop_attack()
		return

	# Verificar si ya llegó a su destino sin colisión
	if actor.global_position.distance_to(target_position) < 10:
		stop_attack()

func stop_attack():
	if has_attacked:
		return
	has_attacked = true
	actor.velocity = Vector2.ZERO
	back_to_idle.emit()

func _exit_state():
	set_physics_process(false)
