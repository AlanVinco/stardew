extends Node

@export var obstacle_scene: PackedScene
@onready var spawn_area: Area2D = $SpawnArea
@onready var fishing_game: Node2D = $".."
@onready var obstacle_timer: Timer = $"../obstacle_timer"

func _ready() -> void:
	obstacle_timer.wait_time = fishing_game.respawn_obstacule_time

func _on_timer_timeout() -> void:
	var obstacle: Node2D = obstacle_scene.instantiate()
	
	# Obtener el rectángulo del área de spawn
	var shape := spawn_area.get_node("CollisionShape2D").shape as RectangleShape2D
	var global_position: Vector2 = spawn_area.global_position
	
	var half_height: float = shape.extents.y
	var top: float = global_position.y - half_height
	var bottom: float = global_position.y + half_height

	# Posición Y aleatoria dentro del área
	var y_pos: float = randf_range(top, bottom)
	obstacle.position = Vector2(1300, y_pos)  # Fuera del lado derecho de la pantalla
	get_tree().current_scene.add_child(obstacle)
	obstacle.move_speed = fishing_game.obstacule_speed
