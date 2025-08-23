extends Node2D

#@export var crafting_phase := "madera"

@onready var crafting_ui: Control = $CanvasLayer/CraftingUI
@onready var btn_craft: Button = $Anvil/btn_craft
@onready var canvas_layer: CanvasLayer = $CanvasLayer

func _ready():
	pass

func load_recipes():
	var all_recipes = preload("res://Scenes/crafting/crafting_recipes.gd").CRAFTING_RECIPES
	var phase_recipes = all_recipes.filter(func(r): return GlobalStats.crafting_phase in r["phase"])
	crafting_ui.display_recipes(phase_recipes)



func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		btn_craft.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		btn_craft.visible = false

func _on_btn_craft_pressed() -> void:
	Global.player_node.can_move = false
	load_recipes()
	btn_craft.visible = false
	canvas_layer.visible = true

func _on_btn_close_pressed() -> void:
	Global.player_node.can_move = true
	canvas_layer.visible = false
	btn_craft.visible = true
