class_name GolemWalkState
extends State

@export var actor: Golem
@onready var animator: AnimatedSprite2D = $"../../animator"


signal finish_walk
#signal hook_attack
#signal explosion_attack

func _ready() -> void:
	set_physics_process(false)

func _enter_state():
	set_physics_process(true)
	animator.play("walk")


func _exit_state() -> void:
	set_physics_process(false)
	actor.velocity = Vector2.ZERO

func _physics_process(delta):
	if actor.player_node and actor.player_pos_state =="walk":
		actor.animator.flip_h = actor.player_node.global_position.x < actor.global_position.x
		var direction = (actor.player_node.global_position - actor.global_position).normalized()
		actor.velocity = direction * actor.max_speed
		
	#elif actor.player_pos_state !="walk":
		#finish_walk.emit()
	else:
		actor.velocity = Vector2.ZERO
		finish_walk.emit()

	actor.move_and_slide()
