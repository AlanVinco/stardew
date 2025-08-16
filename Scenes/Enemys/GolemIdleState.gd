class_name GolemIdleState
extends State

@export var actor: Golem

@onready var animator: AnimatedSprite2D = $"../../animator"

signal smash_attack
signal ranged_attack
signal walk

func _ready() -> void:
	set_physics_process(false)

func _enter_state():
	print(actor.player_pos_state)
	set_physics_process(true)
	animator.play("idle")
	await get_tree().create_timer(0.01).timeout
	#await get_tree().create_timer(randf_range(1, 2)).timeout
	#dar el tiempo si el player trae espada o trae arco
	#if Stats.item_name_selected.contains("SWORD"):
		#await get_tree().create_timer(1.0).timeout
	#else:
		#await get_tree().create_timer(0.2).timeout
	
	match actor.player_pos_state:
		"melee":
			smash_attack.emit()
		"ranged":
			ranged_attack.emit()
		"walk":
			walk.emit()

func _exit_state() -> void:
	set_physics_process(false)
