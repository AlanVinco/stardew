extends Node2D

@onready var btn_sell: Button = $btn_sell

@onready var canvas_layer: CanvasLayer = $CanvasLayer

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		btn_sell.visible = true


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		btn_sell.visible = false


func _on_btn_sell_pressed() -> void:
	Global.going_to_sell = true
	Global.player_node.can_move = false
	canvas_layer.visible = true


func _on_btn_close_pressed() -> void:
	Global.going_to_sell = false
	canvas_layer.visible = false
	Global.player_node.can_move = true
