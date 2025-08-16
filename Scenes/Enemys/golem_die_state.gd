class_name GolemDieState
extends State

@export var actor: Golem

@onready var animator: AnimatedSprite2D = $"../../animator"

signal boss_die
#signal hook_attack
#signal explosion_attack

func _ready() -> void:
	set_physics_process(false)

func _enter_state():
	set_physics_process(true)
	animator.play("die")
	if GlobalStats.crafting_phase == "madera":
		GlobalStats.crafting_phase = "piedra"
		Global.player_node.check_phase()
	$"../../HitPlayer/CollisionShape2D".disabled = true
	$"../../HitPlayerBig/CollisionShape2D".disabled = true
	boss_die.emit()
	
func _exit_state() -> void:
	set_physics_process(false)
