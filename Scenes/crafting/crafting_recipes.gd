extends Node
# res://Data/crafting_recipes.gd
const CRAFTING_RECIPES = [
	{
		"name": "Wood Armor",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/armor_1_expand.png",
		"output": {
			"type": "ARMOR",
			"name": "PLANT ARMOR",
			"effect": "ARMOR LVL 1",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/item_armor_1.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 2}
		]
	},
	{
		"name": "Wood Shovel",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/shovel_wood.png",
		"output": {
			"type": "WOODEN SHOVEL",
			"name": "WOODEN SHOVEL",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_shovel.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 20,
			"max_durability": 20,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Digging Fork",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/digging_fork_wood.png",
		"output": {
			"type": "WOODEN DIGGING FORK",
			"name": "WOODEN DIGGING FORK",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_digging_fork.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 20,
			"max_durability": 20,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Axe",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/axe_wood.png",
		"output": {
			"type": "AXE",
			"name": "WOODEN AXE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_axe.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 20,
			"max_durability": 20,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Sword",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/sword_wood.png",
		"output": {
			"type": "SWORD",
			"name": "WOODEN SWORD",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_sword.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 60,
			"max_durability": 60,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Hoe",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/hoe_wood.png",
		"output": {
			"type": "HOE",
			"name": "WOODEN HOE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_hoe.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 10,
			"max_durability": 10,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Fishing Rod",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/fishing_wood.png",
		"output": {
			"type": "ROD",
			"name": "WODEN FISHING ROD",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_fishing.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 60,
			"max_durability": 60,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Bow",
		"phase": "madera",
		"icon": "res://Assets/crafting/craft_portada/wood/bow_wood.png",
		"output": {
			"type": "BOW",
			"name": "WOODEN BOW",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_bow.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 60,
			"max_durability": 60,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1}
		]
	},
	{
		"name": "Wood Bow",
		"phase": "piedra",
		"icon": "res://Assets/crafting/craft_portada/wood/bow_wood.png",
		"output": {
			"type": "BOW",
			"name": "WOODEN BOW",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_bow.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 60,
			"max_durability": 60,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 1},
			{"type": "ROCK", "effect": "", "quantity": 3}
		]
	}
]
