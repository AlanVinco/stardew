extends Node2D

var tween = create_tween()
var direction = 1
@onready var label: Label = $Label


func set_damage(amount: int, color: Color, dir: int):
	label.text = str(amount)
	modulate = color
	direction = dir

	# Tamaño proporcional al daño (clamp para no crecer demasiado)
	var scale_factor = clamp(amount / 100.0, 1.0, 3.0)
	scale = Vector2(scale_factor, scale_factor)

	# Iniciar la animación
	start_animation()

func start_animation():
	tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)

	# Movimiento en curva (izquierda/derecha, arriba, luego abajo)
	var start_pos = position
	var up_pos = position + Vector2(30 * direction, -20)
	var end_pos = position + Vector2(40 * direction, 20)

	tween.tween_property(self, "position", up_pos, 0.3)
	tween.tween_property(self, "position", end_pos, 0.3).set_delay(0.3)

	# Escalar hacia pequeño
	tween.tween_property(self, "scale", Vector2(0.2, 0.2), 0.6)

	# Opcional: desvanecerse
	tween.tween_property(self, "modulate:a", 0, 0.6)

	tween.tween_callback(Callable(self, "queue_free")).set_delay(0.6)
