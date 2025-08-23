extends Area2D
@onready var btn_mystery: Button = $"../../btn_mystery"
@onready var mystery_box: Sprite2D = $".."

func _ready() -> void:
	if !Global.mystery_box:
		visible = false
		mystery_box.visible = false

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		if Global.mystery_box:
			btn_mystery.visible = true

func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		btn_mystery.visible = false

func _on_btn_mystery_pressed() -> void:
	btn_mystery.visible = false
	Global.mystery_box = false
	random_items()
	visible = false
	$"../../AudioStreamPlayer".play()
	mystery_box.visible = false

func random_items():
	var items = []
	if GlobalStats.crafting_phase == "madera":
		items = [	{"type": "WOOD", "name": "WOOD", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_6.png")},
	{"type": "ROCK", "name": "ROCK", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_4.png")},
	{ "type": "SEED3", "name": "CARROT SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/zanahoria_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED4", "name": "RADISH SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/rabano_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{"type": "WATER BOTTLE", "name": "WATER BOTTLE", "effect": "ENERGY", "quantity": 1, "texture": preload("res://Assets/items/water_bottle_item.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "SLIME BALL", "name": "SLIME BALL", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_slime_ball.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
{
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
{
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
{
			"type": "AXE",
			"name": "WOODEN AXE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_axe.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 80,
			"max_durability": 80,       # ← durabilidad inicial
		},
{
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
{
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
	{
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
{
			"type": "BOW",
			"name": "WOODEN BOW",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_bow.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 60,
			"max_durability": 60,         # ← durabilidad inicial
		},{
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
		]#13
	var randomNumber = randf_range(0, 13)
	Global.add_item(items[randomNumber])
