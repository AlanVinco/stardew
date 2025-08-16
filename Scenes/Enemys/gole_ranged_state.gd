class_name GolemRangedState
extends State

@export var actor: Golem
@onready var animator: AnimatedSprite2D = $"../../animator"
@export var bala_instancia: PackedScene
@onready var marker_2d: Marker2D = $"../../Marker2D"

signal finish_ranged_attack

func _ready() -> void:
	set_physics_process(false)

func _enter_state():
	set_physics_process(true)
	actor.is_attack = true
	animator.play("lanzar")


func _exit_state() -> void:
	actor.is_attack =false
	set_physics_process(false)

func _on_animator_animation_finished() -> void:
	if actor.animator.animation == "lanzar":
		finish_ranged_attack.emit()

func spawnear_bala():
	#$AudioStreamPlayer2D.play()
	var bala: Bala = bala_instancia.instantiate()
	get_tree().current_scene.add_child(bala)
	#bala.damage = daño_por_disparo
	bala.global_position = marker_2d.global_position

	#if (nombreUnidad == "Arquero" or nombreUnidad == "JEFE3") and GlobalStats.objetivo_arquero:
	var dir = (actor.player_node.global_position - bala.global_position).normalized()
	bala.direccion = dir

func _on_animator_frame_changed() -> void:
	if animator.animation == "lanzar" and animator.frame == 3:
		spawnear_bala()
