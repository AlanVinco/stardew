class_name GolemBegingState
extends State

@export var actor: Golem
@onready var animator: AnimatedSprite2D = $"../../animator"

signal start_attack

func _ready() -> void:
	set_physics_process(false)

func _enter_state():
	set_physics_process(true)
	animator.play("beging")


func _exit_state() -> void:
	set_physics_process(false)


func _on_animator_animation_finished() -> void:
	if animator.animation == "beging":
		start_attack.emit()
