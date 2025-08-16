extends Node
# res://Data/crafting_recipes.gd
const CRAFTING_RECIPES = [
	{
		"name": "SLIME MEAT",
		"phase": "madera",
		"icon": "res://Assets/cooking/recetas/slime_meat.png",
		"output": {
			"type": "FOOD",
			"name": "SLIME MEAT",
			"effect": "ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/item_slime_meat.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "SLIME BALL", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Espada de Piedra",
		"phase": "piedra",
		"icon": "",
		"output": {
			"type": "HOE",
			"name": "WOODEN HOE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_hoe.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 10,
			"max_durability": 10,          # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1},
			{"type": "ROCK", "effect": "", "quantity": 3}
		]
	}
]
