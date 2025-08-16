extends Control

@onready var recipe_container = $ScrollContainer/VBoxContainer
var current_phase_recipes: Array = []



func display_recipes(recipes: Array):
	current_phase_recipes = recipes
	# limpiar y mostrar recetas...

	# Eliminar recetas previas del UI
	for child in recipe_container.get_children():
		child.queue_free()

	# Crear botones nuevos
	for recipe in recipes:
		var has_all = can_craft(recipe)
		var btn = Button.new()
		btn.icon = load(recipe["icon"])
		btn.theme = load("res://Scenes/crafting/crafting_button.tres")
		#btn.text = recipe["name"]
		btn.disabled = not has_all

		# Generar descripción de la receta para el tooltip
		var tooltip_text = "Cost:\n"
		for c in recipe["cost"]:
			tooltip_text += "- x%s %s\n" % [c["quantity"], c["type"]]
		btn.tooltip_text = tooltip_text

		btn.connect("pressed", func(): try_craft(recipe))
		recipe_container.add_child(btn)



func show_recipe_cost(recipe):
	var cost = recipe["cost"]
	var text = "Costo:\n"
	for c in cost:
		text += "- x%s %s\n" % [c["quantity"], c["type"]]
	# Mostrar esto en un Tooltip o Label visible

func can_craft(recipe) -> bool:
	for cost in recipe["cost"]:
		var inv_qty = get_inventory_quantity(cost["type"], cost["effect"])
		if inv_qty < cost["quantity"]:
			return false
	return true

func try_craft(recipe):
	display_recipes(current_phase_recipes)
	if not can_craft(recipe):
		return
	for cost in recipe["cost"]:
		Global.remove_item(cost["type"], cost["effect"], cost["quantity"])
	for i in range(recipe["output"]["quantity"]):
		Global.add_item(recipe["output"].duplicate(true))  # deep=true
	Global.inventory_updated.emit()
	display_recipes(current_phase_recipes)
	AudioManager.sound.stream = load("res://audio/sound/stardew/craft_sound.ogg")
	AudioManager.sound.play()

	
func get_inventory_quantity(item_type: String, item_effect: String) -> int:
	var total = 0
	for item in Global.inventory:
		if item != null and item["type"] == item_type and item["effect"] == item_effect:
			total += item["quantity"]
	return total
