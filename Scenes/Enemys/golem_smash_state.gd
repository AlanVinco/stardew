class_name GolemSmashState
extends State
@onready var animator: AnimatedSprite2D = $"../../animator"

@export var actor: Golem

signal finish_smash_attack

var attack_count = 0
#signal hook_attack
#signal explosion_attack

func _ready() -> void:
	set_physics_process(false)

func _enter_state():
	set_physics_process(true)
	actor.is_attack = true
	animator.play("smash")


func _exit_state() -> void:
	attack_count = 0
	actor.is_attack = false
	set_physics_process(false)

func _on_animator_animation_finished() -> void:
	if animator.animation == "smash":
		attack_count +=1
		if attack_count ==2:
			animator.play("big_smash")
		else:
			animator.play("smash")
	elif animator.animation == "big_smash":
		finish_smash_attack.emit()

func _on_animator_frame_changed() -> void:
	if animator.animation == "smash" and animator.frame == 5:
		$"../../HitPlayer/CollisionShape2D".disabled = false
	if animator.animation == "smash" and animator.frame == 9:
		$"../../HitPlayer/CollisionShape2D".disabled = true
	if animator.animation == "big_smash" and animator.frame == 4:
		$"../../HitPlayerBig/CollisionShape2D".disabled = false
	if animator.animation == "big_smash" and animator.frame == 9:
		$"../../HitPlayerBig/CollisionShape2D".disabled  = true
