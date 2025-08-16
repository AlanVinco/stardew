extends Area2D

@export var DAMAGE = 10
@export var push_vector = Vector2(0,0)
@export var animator: AnimatedSprite2D
@export var actor: CharacterBody2D

func _on_body_entered(body: Node2D) -> void:
	#print(body.name)
	if body is Player:
		$Timer.start()
	
func _on_body_exited(body: Node2D) -> void:
	$Timer.stop()

func _on_timer_timeout() -> void:
	Global.player_node.take_damage(DAMAGE)
	Global.player_node.apply_impulse(push_vector)

func _ready():
	Global.player_node.connect("current_target_changed", Callable(self, "_on_target_changed"))

func _on_target_changed(new_target):
	if new_target == actor:
		var select_target_shader := preload("res://Scenes/Enemys/contorno_rojo.gdshader")
		var mat := ShaderMaterial.new()
		mat.shader = select_target_shader
		mat.set_shader_parameter("outline_color", Color.RED)
		mat.set_shader_parameter("blink_color", Color.RED)
		mat.set_shader_parameter("blink_time_scale", 10.0)
		animator.material = mat
		$TimerSelectTarget.start()
	else:
		animator.material = null


func _on_timer_select_target_timeout() -> void:
	if animator.material !=null:
		var select_target_shader := preload("res://Scenes/Enemys/contorno_rojo.gdshader")
		var mat := ShaderMaterial.new()
		mat.shader = select_target_shader
		mat.set_shader_parameter("outline_color", Color.RED)
		animator.material = mat
