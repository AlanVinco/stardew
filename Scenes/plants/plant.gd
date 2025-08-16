extends Node2D

@onready var plant: AnimatedSprite2D = $AnimatedSprite2D

@onready var audio = $AudioStreamPlayer2D

signal collected_plant

@onready var inventory_item: Node2D = $Inventory_Item
@onready var inventory_item_2: Node2D = $Inventory_Item2
@onready var inventory_item_3: Node2D = $Inventory_Item3
@onready var inventory_item_4: Node2D = $Inventory_Item4
@onready var inventory_item_5: Node2D = $Inventory_Item5
@onready var inventory_item_6: Node2D = $Inventory_Item6
@onready var inventory_item_7: Node2D = $Inventory_Item7

@export var start_stage: int = 0

@export var plant_name = ""
@export var days_crecer = 0

func _ready() -> void:
	
	#days_crecer = plant.sprite_frames.get_frame_count(plant_name)
	#print("Total de frames:", days_crecer)
	plants_info(plant_name)
	plant.frame = start_stage
	days_crecer = plant.sprite_frames.get_frame_count(plant_name) -1
	print("Total de frames:", days_crecer)
	inventory_item.picked_item.connect(collect_item)
	inventory_item_2.picked_item.connect(collect_item)
	inventory_item_3.picked_item.connect(collect_item)
	inventory_item_4.picked_item.connect(collect_item)
	inventory_item_5.picked_item.connect(collect_item)
	inventory_item_6.picked_item.connect(collect_item)
	inventory_item_7.picked_item.connect(collect_item)
	print(plant.global_position)

	$Inventory_Item/Area2D/CollisionShape2D.disabled = true
	$Inventory_Item2/Area2D/CollisionShape2D.disabled = true
	check_if_can_pick()
	# Guarda su estado actual cuando inicia (en caso de haber sido restaurada)
	#print(global_position + Vector2(-8, -8), {
			#"ground_state": "mojada",
			#"has_seed": true,
			#"plant_name": plant_name,
			#"plant_stage": plant.frame
		#})
		## Guardar el progreso exacto en FarmManager
	#FarmManager.save_field(global_position + Vector2(-8, -8), {
			#"ground_state": "mojada",
			#"has_seed": true,
			#"plant_name": plant_name,
			#"plant_stage": plant.frame
		#})


func _on_animated_sprite_2d_frame_changed() -> void:
	if plant.frame == days_crecer:
		audio.stream = load("res://sonidos/sounds/pop_sound.ogg")
		audio.play()
		print(plant_name)
		if plant_name == "CARROT SEED":
			$Inventory_Item/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item.visible = true
		elif plant_name == "RADISH SEED":
			$Inventory_Item2/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item2.visible = true
		elif plant_name == "LETTUCE SEED":
			$Inventory_Item3/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item3.visible = true
		elif plant_name == "ESCAROLE SEED":
			$Inventory_Item4/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item4.visible = true
		elif plant_name == "CABAGE SEED":
			$Inventory_Item5/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item5.visible = true
		elif plant_name == "BROCCOLI SEED":
			$Inventory_Item6/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item6.visible = true
		elif plant_name == "ONION SEED":
			$Inventory_Item7/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item7.visible = true

func collect_item():
	FarmManager.delete_field(global_position + Vector2(-8, -8))
	collected_plant.emit()
	queue_free()

func plants_info(plant_name):
	plant.animation = plant_name

func advance_growth():
	print("LLAMO A ADVANCE GROTWH")
	if plant.frame < days_crecer:
		plant.frame += 1
		
		print(global_position + Vector2(-8, -8), {
			"ground_state": "mojada",
			"has_seed": true,
			"plant_name": plant_name,
			"plant_stage": plant.frame
		})
		# Guardar el progreso exacto en FarmManager
		FarmManager.save_field(global_position + Vector2(-8, -8), {
			"ground_state": "mojada",
			"has_seed": true,
			"plant_name": plant_name,
			"plant_stage": plant.frame
		})

func check_if_can_pick():
	if plant.frame == days_crecer:
		audio.stream = load("res://sonidos/sounds/pop_sound.ogg")
		audio.play()
		if plant_name == "CARROT SEED":
			$Inventory_Item/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item.visible = true
		elif plant_name == "RADISH SEED":
			$Inventory_Item2/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item2.visible = true
		elif plant_name == "LETTUCE SEED":
			$Inventory_Item3/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item3.visible = true
		elif plant_name == "ESCAROLE SEED":
			$Inventory_Item4/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item4.visible = true
		elif plant_name == "CABAGE SEED":
			$Inventory_Item5/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item5.visible = true
		elif plant_name == "BROCCOLI SEED":
			$Inventory_Item6/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item6.visible = true
		elif plant_name == "ONION SEED":
			$Inventory_Item7/Area2D/CollisionShape2D.disabled = false
			$Inventory_Item7.visible = true
