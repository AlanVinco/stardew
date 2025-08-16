extends Area2D

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Stats.item_selected == "ROD":
		if event.is_action("mouse_action"):
			Global.player_node.can_fishing(true)
	else:
		Global.player_node.can_fishing(false)
