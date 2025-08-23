extends Node
# res://Data/crafting_recipes.gd
const CRAFTING_RECIPES = [
	{
		"name": "Wood Armor",
		"phase": ["madera","piedra"],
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
			{"type": "WOOD", "effect": "", "quantity": 50}
		]
	},
	{
		"name": "Wood Shovel",
		"phase": ["madera","piedra"],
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
			{"type": "WOOD", "effect": "", "quantity": 3}
		]
	},
	{
		"name": "Wood Digging Fork",
		"phase": ["madera","piedra"],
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
			{"type": "WOOD", "effect": "", "quantity": 5}
		]
	},
	{
		"name": "Wood Axe",
		"phase": ["madera","piedra"],
		"icon": "res://Assets/crafting/craft_portada/wood/axe_wood.png",
		"output": {
			"type": "AXE",
			"name": "WOODEN AXE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_axe.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 90,
			"max_durability": 90,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 2}
		]
	},
	{
		"name": "Wood Sword",
		"phase": ["madera","piedra"],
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
			{"type": "WOOD", "effect": "", "quantity": 10}
		]
	},
	{
		"name": "Wood Hoe",
		"phase": ["madera","piedra"],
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
			{"type": "WOOD", "effect": "", "quantity": 3}
		]
	},
	{
		"name": "Wood Fishing Rod",
		"phase": ["madera","piedra"],
		"icon": "res://Assets/crafting/craft_portada/wood/fishing_wood.png",
		"output": {
			"type": "ROD",
			"name": "WODEN FISHING ROD",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_fishing.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 10,
			"max_durability": 10,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 5}
		]
	},
	{
		"name": "Wood Bow",
		"phase": ["madera","piedra"],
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
			{"type": "WOOD", "effect": "", "quantity": 15}
		]
	},
		{
		"name": "BUCKET",
		"phase": ["madera","piedra"],
		"icon": "res://Assets/crafting/craft_portada/wood/bucket_portrait.png",
		"output": {
			"type": "BUCKET",
			"name": "BUCKET",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_bucket.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 60,
			"max_durability": 60,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 5}
		]
	},
	{
		"name": "Stone Armor",
		"phase": "piedra",
		"icon": "res://Assets/crafting/craft_portada/item_armor_2_expand.png",
		"output": {
			"type": "STONE ARMOR",
			"name": "STONE ARMOR",
			"effect": "ARMOR LVL 2",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/item_armor_2.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 0},
			{"type": "ROCK", "effect": "", "quantity": 0}
		]
	},
		{
		"name": "Stone Pickaxe",
		"phase": "piedra",
		"icon": "res://Assets/crafting/craft_portada/stone/stone_pickaxe_portrait.png",
		"output": {
			"type": "STONE PICKAXE",
			"name": "STONE PICKAXE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_pickaxe_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 160,
			"max_durability": 160,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 30},
			{"type": "ROCK", "effect": "", "quantity": 30}
		]
	},
		{
		"name": "Stone Shovel",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/stone/stone_shovel_portrait.png",
		"output": {
			"type": "STONE SHOVEL",
			"name": "STONE SHOVEL",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_shovel_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 40,
			"max_durability": 40,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 5},
			{"type": "ROCK", "effect": "", "quantity": 5}
		]
	},
		{
		"name": "Stone Digging Fork",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/stone/stone_drig_port.png",
		"output": {
			"type": "STONE DIGGING FORK",
			"name": "STONE DIGGING FORK",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_drig_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 40,
			"max_durability": 40,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 5},
			{"type": "ROCK", "effect": "", "quantity": 5}
		]
	},
		{
		"name": "Stone Axe",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/stone/stone_axe_portrait.png",
		"output": {
			"type": "STONE AXE",
			"name": "STONE AXE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_axe_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 160,
			"max_durability": 160,       # ← durabilidad inicial
		},

		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 5},
			{"type": "ROCK", "effect": "", "quantity": 5}
			
		]
	},
		{
		"name": "Stone Sword",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/stone/stone_sword_port.png",
		"output": {
			"type": "STONE SWORD",
			"name": "STONE SWORD",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_sword_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 120,
			"max_durability": 120,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 10},
			{"type": "ROCK", "effect": "", "quantity": 10},
		]
	},
		{
		"name": "Stone Hoe",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/stone/stone_hoe_port.png",
		"output": {
			"type": "STONE HOE",
			"name": "STONE HOE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_hoe_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 10,
			"max_durability": 10,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 5},
			{"type": "ROCK", "effect": "", "quantity": 5},
		]
	},
		{
		"name": "Stone Fishing Rod",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/wood/fishing_wood.png",
		"output": {
			"type": "STONE ROD",
			"name": "STONE FISHING ROD",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_fishing.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 20,
			"max_durability": 20,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 10},
			{"type": "ROCK", "effect": "", "quantity": 10},
		]
	},
		{
		"name": "Stone Bow",
		"phase": ["piedra"],
		"icon": "res://Assets/crafting/craft_portada/stone/stone_bow_port.png",
		"output": {
			"type": "STONE BOW",
			"name": "STONE BOW",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/stone/stone_bow_item.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 120,
			"max_durability": 120,         # ← durabilidad inicial
		},
		"cost": [
			{"type": "WOOD", "effect": "", "quantity": 20},
			{"type": "ROCK", "effect": "", "quantity": 20},
		]
	},
]
