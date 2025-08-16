
class_name Obstacule_fish

extends Area2D

@export var move_speed := 250.0

func _ready() -> void:
	$Animation.play("idle")

func _process(delta):
	position.x -= move_speed * delta
