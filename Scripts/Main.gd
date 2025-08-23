extends Node2D

## Scene-Tree Node references
@onready var items = $Items
@onready var objectsNode: Node2D = $Objects
@onready var item_spawn_area = $ItemSpawnArea
@onready var collision_shape = $ItemSpawnArea/CollisionShape2D
@onready var player: Player = $Player
@export var mapname = "FARM"
@onready var area_plantable: Node2D = $AreaPlantable
#
## Called when the node enters the scene tree for the first time.
func _ready():
	spawn_plantable_area()
	light_status()
	GlobalStats.time_changed.connect(light_status)
	spawn_random_objects(10)
	player_position()
	check_animals()
	is_first_time()
	
	##saber si esta o no en el mapa
	var data = NpcManager.get_npc_data("npc_havany")
	if data and data.scene == get_tree().current_scene.scene_file_path:
		var npc = preload("res://Scenes/Girls/girl_1.tscn").instantiate()
		npc.global_position = data.position
		add_child(npc)
#
## Get random position for item within the collision shape in spawn area 
func get_random_position():
	var area_rect = collision_shape.shape.get_rect()
	var x = randf_range(0, area_rect.position.x)
	var y = randf_range(0, area_rect.position.y)
	return item_spawn_area.to_global(Vector2(x, y))
	
func spawn_random_items(count):
	var attempts = 0
	var spawned_count = 0
	while  spawned_count < count and attempts < 100:
		var position = get_random_position()		
		spawn_item(Global.spawnable_items[randi() % Global.spawnable_items.size()], position)
		spawned_count += 1
		attempts += 1
		
## Create a physical instance of the Item scene on the map underneath /Items node	
func spawn_item(data, position):
	var item_scene = preload("res://Scripts/Inventory_Item.gd")
	var item_instance = item_scene.instantiate()
	item_instance.initiate_items(data["type"], data["name"], data["effect"], data["texture"])
	item_instance.global_position = position
	items.add_child(item_instance)

func spawn_random_objects(count):
	var attempts = 0
	var spawned_count = 0
	while  spawned_count < count and attempts < 100:
		var position = get_random_position()		
		spawn_objects(Global.spawnable_objects[randi() % Global.spawnable_objects.size()], position)
		spawned_count += 1
		attempts += 1
		
func spawn_objects(data, position):
	var object_scene = data.path
	var object_instance = object_scene.instantiate()
	object_instance.global_position = position
	objectsNode.add_child(object_instance)

func light_status():
	match GlobalStats.timeLights:
		"day":
			$LightsDay.visible = true
			$LightsAfternoon.visible = false
			$LightsNight.visible = false
			$LightsNightLate.visible = false
		"afternoon":
			$LightsDay.visible = false
			$LightsAfternoon.visible = true
			$LightsNight.visible = false
			$LightsNightLate.visible = false
		"night":
			$LightsDay.visible = false
			$LightsAfternoon.visible = false
			$LightsNight.visible = true
			$LightsNightLate.visible = false
		"lateNight":
			$LightsDay.visible = false
			$LightsAfternoon.visible = false
			$LightsNight.visible = false
			$LightsNightLate.visible = true

func player_position():
	if mapname == "CITY":
		player.position = GlobalStats.city_position
	elif mapname == "FARM":
		player.position = GlobalStats.farm_position

func check_animals():
	for animal_data in GlobalStats.farm_animals:
		if animal_data["in_farm"]:
			var animal_scene = ""
			if animal_data["name"] == "BABY CHICKEN":
				animal_scene = preload("res://Scenes/animals/baby_chicken.tscn")
			elif animal_data["name"] == "ROOSTER":
				animal_scene = preload("res://Scenes/animals/rooster.tscn")
			elif animal_data["name"] == "HEN":
				animal_scene = preload("res://Scenes/animals/hen.tscn")
			elif animal_data["name"] == "OLD ROOSTER":
				animal_scene = preload("res://Scenes/animals/old_rooster.tscn")
			elif animal_data["name"] == "OLD HEN":
				animal_scene = preload("res://Scenes/animals/old_hen.tscn")
			elif animal_data["name"] == "BABY COW":
				animal_scene = preload("res://Scenes/animals/baby_cow.tscn")
			elif animal_data["name"] == "COW":
				animal_scene = preload("res://Scenes/animals/cow.tscn")
			elif animal_data["name"] == "BULL":
				animal_scene = preload("res://Scenes/animals/bull.tscn")
			elif animal_data["name"] == "OLD COW":
				animal_scene = preload("res://Scenes/animals/old_cow.tscn")
			elif animal_data["name"] == "OLD BULL":
				animal_scene = preload("res://Scenes/animals/old_bull.tscn")
			elif animal_data["name"] == "BABY RABBIT":
				animal_scene = preload("res://Scenes/animals/baby_rabbit.tscn")
			elif animal_data["name"] == "FEMALE RABBIT":
				animal_scene = preload("res://Scenes/animals/female_rabbit.tscn")
			elif animal_data["name"] == "MALE RABBIT":
				animal_scene = preload("res://Scenes/animals/male_rabbit.tscn")
			elif animal_data["name"] == "OLD MALE RABBIT":
				animal_scene = preload("res://Scenes/animals/old_male_rabbit.tscn")
			elif animal_data["name"] == "OLD FEMALE RABBIT":
				animal_scene = preload("res://Scenes/animals/old_female_rabbit.tscn")
			elif animal_data["name"] == "BABY SNAKE":
				animal_scene = preload("res://Scenes/animals/baby_snake.tscn")
			elif animal_data["name"] == "MALE SNAKE":
				animal_scene = preload("res://Scenes/animals/male_snake.tscn")
			elif animal_data["name"] == "FEMALE SNAKE":
				animal_scene = preload("res://Scenes/animals/female_snake.tscn")
			elif animal_data["name"] == "OLD MALE SNAKE":
				animal_scene = preload("res://Scenes/animals/old_male_snake.tscn")
			elif animal_data["name"] == "OLD FEMALE SNAKE":
				animal_scene = preload("res://Scenes/animals/old_female_snake.tscn")
			elif animal_data["name"] == "BABY AXOLOTE":
				animal_scene = preload("res://Scenes/animals/baby_axolote.tscn")
			elif animal_data["name"] == "FEMALE AXOLOTE":
				animal_scene = preload("res://Scenes/animals/female_axolote.tscn")
			elif animal_data["name"] == "MALE AXOLOTE":
				animal_scene = preload("res://Scenes/animals/male_axolote.tscn")
				
			var animal_instance = animal_scene.instantiate()
			
			# Asignar los datos al animal instanciado
			animal_instance.animal_name = animal_data["name"]
			animal_instance.feed = animal_data["feed"]
			animal_instance.food = animal_data["food"]
			animal_instance.drop_item = animal_data["drop_item"]
			animal_instance.days = animal_data["days"]
			animal_instance.gender = animal_data["gender"]
			animal_instance.sleep = animal_data["sleep"]
			animal_instance.id = animal_data["id"]
			
			# Spawnear en una posición aleatoria dentro del área designada
			animal_instance.global_position = get_random_spawn_position()
			add_child(animal_instance)

func get_random_spawn_position() -> Vector2:
	var spawn_area := $ItemSpawnArea
	var shape_node := spawn_area.get_node("CollisionShape2D")

	if not spawn_area or not shape_node:
		push_error("Spawn area o CollisionShape2D no existen.")
		return Vector2.ZERO

	var shape = shape_node.shape
	if shape is RectangleShape2D:
		var extents = shape.extents
		var top_left = spawn_area.global_position - extents

		return Vector2(
			randf_range(top_left.x, top_left.x + extents.x * 2),
			randf_range(top_left.y, top_left.y + extents.y * 2)
		)
	else:
		push_error("La shape no es un RectangleShape2D.")
		return Vector2.ZERO

@onready var plantable_area_scene = preload("res://Scenes/plants/plantable.tscn")

func spawn_plantable_area():
	#print(FarmManager.fields_data)
	for coord_string in FarmManager.fields_data.keys():
		var coord_parts = coord_string.split(",")
		if coord_parts.size() == 2:
			var x = coord_parts[0].to_int()
			var y = coord_parts[1].to_int()
			var position = Vector2(x, y)

			var area_instance = plantable_area_scene.instantiate()
			area_instance.position = position
			area_plantable.add_child(area_instance)

func is_first_time():
	if GlobalStats.first_time:
		GlobalStats.first_time = false
		Global.add_item({
			"type": "AXE",
			"name": "WOODEN AXE",
			"effect": "",
			"quantity": 1,
			"texture": preload("res://Assets/crafting/craft_portada/wood/item_wood_axe.png"),
			"scene_path": "res://Scenes/Inventory_Item.tscn",
			"stackeable": false,    # ← herramienta no stackeable
			"durability": 90,
			"max_durability": 90,       # ← durabilidad inicial
		})
		#Global.add_item({
			#"type": "FISH LVL 1",
			#"name": "FISH LVL 1",
			#"effect": "HEAL ENERGY",
			#"quantity": 1,
			#"texture": preload("res://Assets/cooking/recetas/item_fish1_cook.png"),
			#"scene_path": "res://Scenes/Inventory_Item.tscn",
			#"stackeable": true,    # ← herramienta no stackeable
		#},)
