extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		Global.player_node.btn_sleep.visible = true


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		Global.player_node.btn_sleep.visible = false
