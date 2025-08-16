class_name  Bala

extends Area2D
@export var municion = "Normal"
@export var texture = Texture
@onready var animation: Sprite2D = $animation

#const BALA_IMPACTO = preload("res://Framework/objetos/balas/bala_impacto_invisible.tscn")

@export var speed = 100
@export var damage = 25
var direccion := Vector2.RIGHT

func _ready() -> void:
	animation.texture = texture

func _physics_process(delta: float) -> void:
	if municion == "roca":
		animation.rotation = direccion.angle()
	position += direccion * speed * delta


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()


#func _on_area_entered(area: Area2D) -> void:
	#var target_zombie = area.get_parent()
	#if target_zombie is Zombie or target_zombie is Enemy or target_zombie is EnemyShot or target_zombie is Boss:
		#var impacto = BALA_IMPACTO.instantiate()
		#get_tree().current_scene.add_child(impacto)
		#impacto.global_position = global_position
		##await get_tree().create_timer(0.3).timeout
		#target_zombie.recibir_ataque(damage, municion)
		#queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.take_damage(20)
		AudioManager.sound.stream = load("res://audio/sound/stardew/golem/start3.ogg")
		AudioManager.sound.play()
		queue_free()
