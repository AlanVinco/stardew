extends Node2D
@onready var btn_water: Button = $Area2D/btn_water


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		btn_water.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		btn_water.visible = false

func _on_btn_water_pressed() -> void:
	if GlobalStats.money >=50:
		GlobalStats.money -= 50
		Global.add_item(Global.spawnable_items[55])
