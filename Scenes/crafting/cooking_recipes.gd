extends Node
# res://Data/crafting_recipes.gd
const CRAFTING_RECIPES = [
		{
		"name": "SLIME MEAT",
		"phase": ["madera", "piedra"],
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
		"name": "FISH LVL 1",
		"phase": ["madera", "piedra"],
		"icon": "res://Assets/cooking/recetas/item_fish1_port.png",
		"output": {
			"type": "FISH LVL 1",
			"name": "FISH LVL 1",
			"effect": "HEAL ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/item_fish1_cook.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "GOLD FISH", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "FISH LVL 2",
		"phase": ["madera", "piedra"],
		"icon": "res://Assets/cooking/recetas/item_fish2_port.png",
		"output": {
			"type": "FISH LVL 2",
			"name": "FISH LVL 2",
			"effect": "HEAL ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/item_fish2_cook.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "MUD FISH", "effect": "", "quantity": 1}
		]
	},
		{
		"name": "FISH LVL 3",
		"phase": ["madera", "piedra"],
		"icon": "res://Assets/cooking/recetas/fish/fish_3_port.png",
		"output": {
			"type": "FISH LVL 3",
			"name": "FISH LVL 3",
			"effect": "HEAL ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/fish/fish_3_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "GRAY TROUT", "effect": "", "quantity": 1}
		]
	},
			{
		"name": "FISH LVL 4",
		"phase": ["piedra"],
		"icon": "res://Assets/cooking/recetas/fish/fish_4_port.png",
		"output": {
			"type": "FISH LVL 4",
			"name": "FISH LVL 4",
			"effect": "HEAL ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/fish/fish_4_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "LEMON LAB", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "FISH LVL 5",
		"phase": ["piedra"],
		"icon": "res://Assets/cooking/recetas/fish/fish_5_port.png",
		"output": {
			"type": "FISH LVL 5",
			"name": "FISH LVL 5",
			"effect": "HEAL ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/fish/fish_5_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "PLRECOSTOMUS", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "FISH LVL 6",
		"phase": ["piedra"],
		"icon": "res://Assets/cooking/recetas/fish/fish_6_port.png",
		"output": {
			"type": "FISH LVL 6",
			"name": "FISH LVL 6",
			"effect": "HEAL ENERGY",
			"quantity": 1,
			"texture": preload("res://Assets/cooking/recetas/fish/fish_6_ITEM.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": true,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "MOON CATFISH", "effect": "", "quantity": 1}
		]
	},

]
