### Global.gd

extends Node

# Scene and node references
@onready var inventory_slot_scene = preload("res://Scenes/Inventory_Slot.tscn")
var player_node: Node = null
var valid_item = false
# Inventory items
var inventory = []
var spawnable_items = [
	{"type": "ROCK", "name": "ROCK", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_4.png")},
	{"type": "WOOD", "name": "WOOD", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_6.png")},
	{"type": "Consumible", "name": "Huevo", "effect": "Stamina", "texture": preload("res://Assets/Sprout Lands - Sprites - Basic pack/Objects/Egg_item.png")},
	{"type": "Casa", "name": "Gallinero", "effect": "Test", "texture": preload("res://Assets/Sprout Lands - Sprites - Basic pack/Objects/Free_Chicken_House.png")},
	{"type": "Objetos", "name": "Objetos", "effect": "Slot Boost", "texture": preload("res://Assets/Sprout Lands - Sprites - Basic pack/Objects/Basic_tools_and_meterials.png")},
	
	{"type": "SLIME BALL", "name": "SLIME BALL", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_slime_ball.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "CHICKEN EGG", "name": "CHICKEN EGG", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_chiken_egg.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BABY CHICKEN", "name": "BABY CHICKEN", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_chiken.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "HEN", "name": "HEN", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_hen.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "ROOSTER", "name": "ROOSTER", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_rooster.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "ROOSTER FEATHER", "name": "ROOSTER FEATHER", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_pluma_gallo.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD ROOSTER", "name": "OLD ROOSTER", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_rooster.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD ROOSTER FEATHER", "name": "OLD ROOSTER FEATHER", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_baby_cow.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD HEN", "name": "OLD HEN", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_gallina.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD CHICKEN EGG", "name": "OLD CHICKEN EGG", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_chiken_egg.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BABY COW", "name": "BABY COW", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_baby_cow.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "COW", "name": "COW", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_cow.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "MILK", "name": "MILK", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_milk.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BULL", "name": "BULL", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_toro.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BULL HORN", "name": "BULL HORN", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_cuerno.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD COW", "name": "OLD COW", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_cow.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BIG MILK", "name": "BIG MILK", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_big_milk.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD BULL", "name": "OLD BULL", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_cow_toro.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD HORN", "name": "OLD HORN", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_cuerno.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BABY RABBIT", "name": "BABY RABBIT", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_baby_conejo.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "FEMALE RABBIT", "name": "FEMALE RABBIT", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_woman_conejo.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "MALE RABBIT", "name": "MALE RABBIT", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_conejo_man.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "RABBIT TAIL", "name": "RABBIT TAIL", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_cola_conejo.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD MALE RABBIT", "name": "OLD MALE RABBIT", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_conejo_man.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD FEMALE RABBIT", "name": "OLD FEMALE RABBIT", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_conejo_woman.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BABY SNAKE", "name": "BABY SNAKE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_baby_snake.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "MALE SNAKE", "name": "MALE SNAKE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_mamba.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "POISON", "name": "POISON", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_posion.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "FEMALE SNAKE", "name": "FEMALE SNAKE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_snake_woman.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "SNAKE EGG", "name": "SNAKE EGG", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_snake_egg.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD MALE SNAKE", "name": "OLD MALE SNAKE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_old_mamba.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BIG POISON", "name": "BIG POISON", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_posion_old.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "OLD FEMALE SNAKE", "name": "OLD FEMALE SNAKE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/old_snake_woman.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "SNAKE SCALE", "name": "SNAKE SCALE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_escama_snake.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "ANIMAL FOOD", "name": "ANIMAL FOOD", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_animal_food.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "BABY AXOLOTE", "name": "BABY AXOLOTE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_baby_axolote.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "FEMALE AXOLOTE", "name": "FEMALE AXOLOTE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_female_axolote.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "FEMALE AXOLOTE SPHERE", "name": "FEMALE AXOLOTE SPHERE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_female_axolo_sphere.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "MALE AXOLOTE", "name": "MALE AXOLOTE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_male_axolote.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "MALE AXOLOTE SPHERE", "name": "MALE AXOLOTE SPHERE", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/item_axolo_sphere.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	
	
	{ "type": "SEED3", "name": "CARROT SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/zanahoria_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED4", "name": "RADISH SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/rabano_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED5", "name": "LETTUCE SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/lechuga_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED6", "name": "ESCAROLE SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/escarole_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED7", "name": "CABAGE SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/col_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED8", "name": "BROCCOLI SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/brocoli_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{ "type": "SEED9", "name": "ONION SEED", "effect": "", "quantity": 1, "texture": load("res://Assets/items/plants/cebolla_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" },
	{"type": "CARROT", "name": "CARROT", "effect": "", "quantity": 1, "texture": preload("res://Assets/items/plants/carrot_item.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	
	{"type": "PLANT ARMOR", "name": "PLANT ARMOR", "effect": "ARMOR LVL 1", "quantity": 1, "texture": preload("res://Assets/crafting/craft_portada/item_armor_1.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "STONE ARMOR", "name": "STONE ARMOR", "effect": "ARMOR LVL 2", "quantity": 1, "texture": preload("res://Assets/crafting/craft_portada/item_armor_2.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},
	{"type": "WATER BOTTLE", "name": "WATER BOTTLE", "effect": "ENERGY", "quantity": 1, "texture": preload("res://Assets/items/water_bottle_item.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",},

#55

]
var is_gift = false
var going_to_sell = false
var spawnable_objects = [
	{"path":preload("res://Scenes/objects/rock.tscn")},
	{"path":preload("res://Scenes/objects/wood.tscn")},
]
# Custom signals
signal inventory_updated
signal item_updated(index)
signal hotbar_updated

# Hotbar items
var hotbar_size = 5
var hotbar_inventory = []
var camera_node: Node = null
func _ready(): 
	# Initializes the inventory with 30 slots (spread over 9 blocks per row)
	inventory.resize(30) 
	hotbar_inventory.resize(hotbar_size)
	
# Sets the player reference for inventory interactions
func set_player_reference(player):
	player_node = player
	
func set_camera_reference(camera):
	camera_node = camera
# Adds an item to the inventory, returns true if successful
#cuando agarras un item del suelo
func add_item(item, to_hotbar := false) -> bool:
	item = item.duplicate(true)  # siempre copia
	#print(item, " item a colocarr")
	var added_to_hotbar := false
	if to_hotbar:
		added_to_hotbar = add_hotbar_item(item)
		if added_to_hotbar:
			hotbar_updated.emit()
			return true

	# ---- PASADA 1: intentar APILAR ----
	for i in range(inventory.size()):
		var existing = inventory[i]
		if existing == null:
			continue
		if not existing.get("stackeable", true):
			continue
		if not item.get("stackeable", true):
			continue

		# Normaliza strings para evitar "Wood" vs "WOOD " etc.
		var type_ok = str(existing.get("type","")).strip_edges().to_lower() \
			== str(item.get("type","")).strip_edges().to_lower()
		var name_ok = str(existing.get("name","")).strip_edges().to_lower() \
			== str(item.get("name","")).strip_edges().to_lower()

		if type_ok and name_ok:
			existing["quantity"] = int(existing.get("quantity", 0)) + int(item.get("quantity", 1))
			# Actualiza SOLO este slot (evita lag)
			item_updated.emit(i)
			return true

	# ---- PASADA 2: si no se pudo apilar, coloca en primer vacío ----
	for i in range(inventory.size()):
		if inventory[i] == null:
			inventory[i] = item
			item_updated.emit(i)  # actualiza solo ese índice
			return true

	return false


# Removes an item from the inventory based on type and effect
func remove_item(item_type, item_effect, quantity = 1):
	for i in range(inventory.size()):
		if inventory[i] != null and inventory[i]["type"] == item_type and inventory[i]["effect"] == item_effect:
			inventory[i]["quantity"] -= quantity
			if inventory[i]["quantity"] <= 0:
				inventory[i] = null
			inventory_updated.emit()
			return true
	return false


# Increase inventory size dynamically
func increase_inventory_size(extra_slots):
	inventory.resize(inventory.size() + extra_slots)
	inventory_updated.emit()

# Drops an item at a specified position, adjusting for nearby items
func drop_item(item_data, drop_position):
	if typeof(item_data) == TYPE_DICTIONARY:
		valid_item = true
		var item_scene = load(item_data["scene_path"])
		var item_instance = item_scene.instantiate()
		item_instance.set_item_data(item_data)
		drop_position = adjust_drop_position(drop_position)
		item_instance.global_position = drop_position
		get_tree().current_scene.add_child(item_instance)
		#print(item_instance)
	else:
		valid_item = false

# Adjusts the drop position to avoid overlapping with nearby items
func adjust_drop_position(position):
	var radius = 100
	var nearby_items = get_tree().get_nodes_in_group("Items")
	for item in nearby_items:
		if item.global_position.distance_to(position) < radius:
			var random_offset = Vector2(randf_range(-radius, radius), randf_range(-radius, radius))
			position += random_offset
			break
	return position

# Try adding to hotbar
func add_hotbar_item(item):
	#print("add_hotbar_item")
	if is_item_assigned_to_hotbar(item, true):
		return false
	for i in range(hotbar_size):
		if hotbar_inventory[i] == null:
			hotbar_inventory[i] = item
			hotbar_updated.emit() # 👈
			return true
	return false


# Removes an item from the hotbar
func remove_hotbar_item(item_type, item_effect):
	for i in range(hotbar_inventory.size()):
		if hotbar_inventory[i] != null and hotbar_inventory[i]["type"] == item_type and hotbar_inventory[i]["effect"] == item_effect:
			if hotbar_inventory[i]["quantity"] <= 0:
				hotbar_inventory[i] = null
			inventory_updated.emit()
			return true
	return false

# Unassigns an item from the hotbar
func unassign_hotbar_item(item_type, item_effect):
	for i in range(hotbar_inventory.size()):
		if hotbar_inventory[i] != null and hotbar_inventory[i]["type"] == item_type and hotbar_inventory[i]["effect"] == item_effect:
			hotbar_inventory[i] = null
			hotbar_updated.emit() # 👈
			return true
	return false

# Prevents duplicate item assignment
func is_item_assigned_to_hotbar(item_to_check, assigned):
	#print(item_to_check)
	#print("is_item_assigned_to_hotbar??")
	if item_to_check and assigned:
		return item_to_check in hotbar_inventory
	else:
		return false

# Swaps items in the inventory based on their indices
func swap_inventory_items(index1, index2):
	if index1 < 0 or index1 >= inventory.size() or index2 < 0 or index2 >= inventory.size():
		return false
	var temp = inventory[index1]
	inventory[index1] = inventory[index2]
	inventory[index2] = temp
	inventory_updated.emit()
	return true

# Swaps items in the hotbar inventory based on their indices
func swap_hotbar_items(index1, index2):
	if index1 < 0 or index1 >= hotbar_inventory.size() or index2 < 0 or index2 >= hotbar_inventory.size():
		return false
	var temp = hotbar_inventory[index1]
	hotbar_inventory[index1] = hotbar_inventory[index2]
	hotbar_inventory[index2] = temp
	inventory_updated.emit()
	return true

func use_item(item_type: String, item_effect: String) -> void:
	item_type = Stats.item_name_selected
	for i in range(inventory.size()):
		var item = inventory[i]
		if item != null and item["name"] == item_type and item["effect"] == item_effect:
			if item.has("durability") and item["durability"] != null:
				item["durability"] -= 1
				#print(item["durability"], "durabilidad del objeto")
				if item["durability"] <= 0:
					inventory[i] = null
					Stats.item_selected = ""
					Stats.item_name_selected = ""
					Global.player_node.check_hand_item()
					AudioManager.sound.stream = load("res://audio/sound/stardew/broken_weapon.ogg")
					AudioManager.sound.play()
					for j in range(hotbar_inventory.size()):
						if hotbar_inventory[j] != null and hotbar_inventory[j]["name"] == item_type and hotbar_inventory[j]["effect"] == item_effect:
							hotbar_inventory[j] = null
					#print(inventory[i])
					#inventory[i] = null
					item_updated.emit(i)
				else:
					item_updated.emit(i)  # 👈 Nueva señal solo para este índice
				return

##fishing

@export var fishing_game_scene: PackedScene = preload("res://Fishing/fishing_game.tscn")

func start_fishing_game():
	var fishing_instance := fishing_game_scene.instantiate()
	
	# Centrar en pantalla o respecto a la cámara
	if Global.camera_node:
		var camera_center = Global.camera_node.get_screen_center_position()
		fishing_instance.position = camera_center - Vector2(355, 200) / 2.0  # Ajusta según tamaño
	
	# Agregar al árbol de escenas
	get_tree().current_scene.add_child(fishing_instance)

func check_desmayo():
	GlobalStats.is_on_event = ""
	AudioManager.check_music()
	Stats.energy = 1
	Stats.life = 1
	Stats.mana = 1
	
	GlobalStats.city_position = GlobalStats.city_position_original
	GlobalStats.farm_position = GlobalStats.farm_position_original
	GlobalStats.plaza_position = GlobalStats.plaza_position_original
	GlobalStats.rio_position = GlobalStats.rio_position_original
	GlobalStats.forest_position = GlobalStats.farm_position_original
	GlobalStats.cueva1_position = GlobalStats.city_position_original
	GlobalStats.cueva2_position = GlobalStats.cueva2_position_original
	GlobalStats.park_position = GlobalStats.park_position_original
	
	GlobalStats.change_scene_async("res://Scenes/map/house_player.tscn")
	
func spawn_item(data, position):
	var item_scene = preload("res://Scenes/Inventory_Item.tscn")
	var item_instance = item_scene.instantiate()
	item_instance.initiate_items(data["type"], data["name"], data["effect"], data["texture"])
	item_instance.global_position = position
	get_parent().add_child(item_instance)

##NEW DAY
func new_day():
	pass

func check_durability():
	if Stats.item_name_selected.contains("WOODEN"):
		return 2
	elif Stats.item_name_selected.contains("STONE"):
		return 3
	else:
		return 1

var mystery_box = true
