class_name Enemy
extends CharacterBody2D

@export var is_enemy = true

@export var health = 100

@export var actor:CharacterBody2D

# Dentro de tu Enemy.gd
@export var damage_number_scene: PackedScene

func take_damage(amount: int):
	print("RECIBIÓ UN GOLPE DE ", amount)

	var damage_number = damage_number_scene.instantiate()
	get_tree().current_scene.add_child(damage_number)
	damage_number.global_position = global_position + Vector2(0, -20)

	var color 
	if amount > 500:
		color = Color.YELLOW
	elif amount < 10:
		color = Color.WHITE
	else:
		color = Color.RED

	var direction
	if Global.player_node.animated_sprite.flip_h == true:
		direction = 1
	else:
		direction = -1
	damage_number.set_damage(amount, color, direction)
	
	actor.take_damage(amount)
