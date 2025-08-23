### Inventory_Slot.gd

extends Control

# Scene-Tree Node references
@onready var icon = $InnerBorder/ItemIcon
@onready var quantity_label = $InnerBorder/ItemQuantity
@onready var details_panel = $DetailsPanel
@onready var item_name = $DetailsPanel/ItemName
@onready var item_type = $DetailsPanel/ItemType
@onready var item_effect = $DetailsPanel/ItemEffect
@onready var usage_panel = $UsagePanel
@onready var assign_button = $UsagePanel/AssignButton
@onready var outer_border = $OuterBorder
@onready var durability_bar: ProgressBar = $DurabilityBar

# Slot item
var item = null
var slot_index = -1
var is_assigned = false

signal drag_start(slot)
signal drag_end()

func _ready():
	Global.item_updated.connect(_on_item_updated)
	#Global.inventory_updated.connect(_on_inventory_updated) # si quieres mantenerlo

func _on_item_updated(index: int) -> void:
	# Solo actualiza si este slot correspondie al índice actualizado
	#if slot_index != index:
		#if get_parent():
			#if get_parent().is_in_group("hotbar"):
				#var hotbar_item = Global.hotbar_inventory[slot_index]
				#if hotbar_item != null:
					#if hotbar_item["quantity"] > 0 or (hotbar_item.has("durability") and hotbar_item["durability"] != null and hotbar_item["durability"] >= 1):
						#set_hot_bar_item(hotbar_item)
						#update_durability_bar(hotbar_item)
					#else:
						##si quantity es menor igual a 
						#Global.hotbar_inventory[slot_index] = null
						#item = null
						#set_empty()
				#else:
					#set_empty()

	# ¿De dónde viene el update? inventario o hotbar
	if not get_parent():
		set_empty()
		return

	# --- INVENTORY ---
	elif get_parent().is_in_group("inventory"):
		var updated_item = Global.inventory[slot_index]
		if updated_item != null:
			set_item(updated_item)
			update_durability_bar(updated_item)
		else:
			set_empty()

	# --- HOTBAR ---
	elif get_parent().is_in_group("hotbar"):
		var item_to_update = Global.inventory[index]
		var find_index_hotbar = Global.hotbar_inventory.find(item_to_update)
		var item_on_index_hotbar = Global.hotbar_inventory[slot_index]
		if slot_index == find_index_hotbar:
			if item_to_update:
				if item_to_update["quantity"] > 0 or (item_to_update.has("durability") and item_to_update["durability"] != null and item_to_update["durability"] >= 1):
					set_hot_bar_item(item_to_update)
					update_durability_bar(item_to_update)
			else:
				#Global.hotbar_inventory[slot_index] = null
				item = null
				set_empty()
		else:
			#si no es el index pero ya contiene un objeto no hagas nada, 
			if item_on_index_hotbar == null:
				pass
			elif item_on_index_hotbar["quantity"] > 0 or (item_on_index_hotbar.has("durability") and item_on_index_hotbar["durability"] != null and item_on_index_hotbar["durability"] >= 1):
				if item_to_update and Global.hotbar_inventory[slot_index].name:
					if item_to_update.name == Global.hotbar_inventory[slot_index].name:
						update_durability_bar_new(item_to_update)
					#print(item_to_update.name)
					#print(Global.hotbar_inventory[slot_index].name)
				#if item_to_update == Global.hotbar_inventory[find_index_hotbar]:
					#update_durability_bar(item_to_update)
				#else:
					#print(item_to_update, "item to update")
					#print(Global.hotbar_inventory[slot_index], "hotbar_item")
					#print(Global.hotbar_inventory, "hotar_inventory global")
					#update_durability_bar_new(item_to_update)
					
				
			else:
				Global.hotbar_inventory[slot_index] = null
				item = null
				set_empty()

#func _ready() -> void:
	#durability_bar.get("theme_override_styles/fill").bg_color = Color("fb6000")
# Show usage panel for player to use/remove item
#func _on_item_button_pressed():
	#if item != null:
		#usage_panel.visible = !usage_panel.visible
func set_slot_index(new_index):
	slot_index = new_index

# Show item details on hover enter
func _on_item_button_mouse_entered():
	if item != null:
		usage_panel.visible = false
		details_panel.visible = true

# Hide item details on hover exit
func _on_item_button_mouse_exited():
	details_panel.visible = false

# Default empty slot
func set_empty():
	#print("vuelvelo empty")
	item = null
	icon.texture = null
	quantity_label.text = ""
	usage_panel.visible = false
	durability_bar.visible = false
	#item_name.text = ""
	#item_type.text = ""

# Set slot item with its values from the dictionary
func set_hot_bar_item(new_item):
	item = new_item
	icon.texture = item["texture"]
	quantity_label.text = str(item["quantity"])
	item_name.text = str(item["name"])
	item_type.text = str(item["type"])

	if item["effect"] != "":
		item_effect.text = str("+ ", item["effect"])
	else:
		item_effect.text = ""

	update_assignament_status()


func set_item(new_item):
	item = new_item
	icon.texture = item["texture"]
	quantity_label.text = str(item["quantity"])
	item_name.text = str(item["name"])
	item_type.text = str(item["type"])

	if item["effect"] != "":
		item_effect.text = str("+ ", item["effect"])
	else:
		item_effect.text = ""

	update_assignament_status()
	update_durability_bar(new_item)


## Remove item from inventory and drop it back into the world        		
func _on_drop_button_pressed():
	if item != null:
		AudioManager.sound.stream = load("res://audio/sound/stardew/tirar_sound.ogg")
		AudioManager.sound.play()
		
		if item["type"] == "BABY CHICKEN":
			var animal_data = find_animal_data_to_spawn("BABY CHICKEN")
			if animal_data != null:
				spawn_animal("BABY CHICKEN", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un BABY CHICKEN libre para instanciar")
		elif item["type"] == "HEN":
			var animal_data = find_animal_data_to_spawn("HEN")
			if animal_data != null:
				spawn_animal("HEN", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un HEN libre para instanciar")
		elif item["type"] == "ROOSTER":
			var animal_data = find_animal_data_to_spawn("ROOSTER")
			if animal_data != null:
				spawn_animal("ROOSTER", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un ROOSTER libre para instanciar")
		elif item["type"] == "OLD ROOSTER":
			var animal_data = find_animal_data_to_spawn("OLD ROOSTER")
			if animal_data != null:
				spawn_animal("OLD ROOSTER", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD ROOSTER libre para instanciar")
		elif item["type"] == "OLD HEN":
			var animal_data = find_animal_data_to_spawn("OLD HEN")
			if animal_data != null:
				spawn_animal("OLD HEN", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD HEN libre para instanciar")
		elif item["type"] == "BABY COW":
			var animal_data = find_animal_data_to_spawn("BABY COW")
			if animal_data != null:
				spawn_animal("BABY COW", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un BABY COW libre para instanciar")
		elif item["type"] == "COW":
			var animal_data = find_animal_data_to_spawn("COW")
			if animal_data != null:
				spawn_animal("COW", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un COW libre para instanciar")
		elif item["type"] == "BULL":
			var animal_data = find_animal_data_to_spawn("BULL")
			if animal_data != null:
				spawn_animal("BULL", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un BULL libre para instanciar")
		elif item["type"] == "OLD COW":
			var animal_data = find_animal_data_to_spawn("OLD COW")
			if animal_data != null:
				spawn_animal("OLD COW", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD COW libre para instanciar")
		elif item["type"] == "OLD BULL":
			var animal_data = find_animal_data_to_spawn("OLD BULL")
			if animal_data != null:
				spawn_animal("OLD BULL", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD BULL libre para instanciar")
		elif item["type"] == "BABY RABBIT":
			var animal_data = find_animal_data_to_spawn("BABY RABBIT")
			if animal_data != null:
				spawn_animal("BABY RABBIT", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un BABY RABBIT libre para instanciar")
		elif item["type"] == "FEMALE RABBIT":
			var animal_data = find_animal_data_to_spawn("FEMALE RABBIT")
			if animal_data != null:
				spawn_animal("FEMALE RABBIT", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un FEMALE RABBIT libre para instanciar")
		elif item["type"] == "MALE RABBIT":
			var animal_data = find_animal_data_to_spawn("MALE RABBIT")
			if animal_data != null:
				spawn_animal("MALE RABBIT", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un MALE RABBIT libre para instanciar")
		elif item["type"] == "OLD MALE RABBIT":
			var animal_data = find_animal_data_to_spawn("OLD MALE RABBIT")
			if animal_data != null:
				spawn_animal("OLD MALE RABBIT", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD MALE RABBIT libre para instanciar")
		elif item["type"] == "OLD FEMALE RABBIT":
			var animal_data = find_animal_data_to_spawn("OLD FEMALE RABBIT")
			if animal_data != null:
				spawn_animal("OLD FEMALE RABBIT", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD FEMALE RABBIT libre para instanciar")
		elif item["type"] == "BABY SNAKE":
			var animal_data = find_animal_data_to_spawn("BABY SNAKE")
			if animal_data != null:
				spawn_animal("BABY SNAKE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un BABY SNAKE libre para instanciar")
		elif item["type"] == "MALE SNAKE":
			var animal_data = find_animal_data_to_spawn("MALE SNAKE")
			if animal_data != null:
				spawn_animal("MALE SNAKE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un MALE SNAKE libre para instanciar")
		elif item["type"] == "FEMALE SNAKE":
			var animal_data = find_animal_data_to_spawn("FEMALE SNAKE")
			if animal_data != null:
				spawn_animal("FEMALE SNAKE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un FEMALE SNAKE libre para instanciar")
		elif item["type"] == "OLD MALE SNAKE":
			var animal_data = find_animal_data_to_spawn("OLD MALE SNAKE")
			if animal_data != null:
				spawn_animal("OLD MALE SNAKE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD MALE SNAKE libre para instanciar")
		elif item["type"] == "OLD FEMALE SNAKE":
			var animal_data = find_animal_data_to_spawn("OLD FEMALE SNAKE")
			if animal_data != null:
				spawn_animal("OLD FEMALE SNAKE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un OLD FEMALE SNAKE libre para instanciar")
		elif item["type"] == "BABY AXOLOTE":
			var animal_data = find_animal_data_to_spawn("BABY AXOLOTE")
			if animal_data != null:
				spawn_animal("BABY AXOLOTE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un BABY AXOLOTE libre para instanciar")
		elif item["type"] == "FEMALE AXOLOTE":
			var animal_data = find_animal_data_to_spawn("FEMALE AXOLOTE")
			if animal_data != null:
				spawn_animal("FEMALE AXOLOTE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un FEMALE AXOLOTE libre para instanciar")
		elif item["type"] == "MALE AXOLOTE":
			var animal_data = find_animal_data_to_spawn("MALE AXOLOTE")
			if animal_data != null:
				spawn_animal("MALE AXOLOTE", animal_data)
				Global.remove_item(item["type"], item["effect"])
				Global.remove_hotbar_item(item["type"], item["effect"])
			else:
				print("❌ No se encontró un MALE AXOLOTE libre para instanciar")
		else:
			var drop_position = Global.player_node.global_position
			var drop_offset = Vector2(0, 50)
			drop_offset = drop_offset.rotated(Global.player_node.rotation)
			Global.drop_item(item, drop_position + drop_offset)
			Global.remove_item(item["type"], item["effect"])
			Global.remove_hotbar_item(item["type"], item["effect"])
			usage_panel.visible = false
	else:
		pass
#
## Remove item from inventory, use it, and apply its effect (if possible)		
func _on_use_button_pressed():
	usage_panel.visible = false
	if item != null and item["effect"] != "":
		if Global.player_node:
			Global.player_node.apply_item_effect(item)
			Global.remove_item(item["type"], item["effect"])
			Global.remove_hotbar_item(item["type"], item["effect"])
		else:
			print("Player could not be found")

func update_assignament_status():
	
	is_assigned = Global.is_item_assigned_to_hotbar(item, is_assigned)
	if is_assigned:
		assign_button.text = "txt_desasig"
	else:
		assign_button.text = "txt_asing"

func _on_assign_button_pressed() -> void:
	if item != null:
		if is_assigned:
			Global.unassign_hotbar_item(item["type"], item["effect"])
			is_assigned = false
		else:
			# No uses add_item, solo asigna al hotbar
			Global.add_hotbar_item(item)
			is_assigned = true
		update_assignament_status()

# ItemButtons pressed events
func _on_item_button_gui_input(event):
	if event is InputEventMouseButton:
		# Usage panel
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			if item != null:
				usage_panel.visible = !usage_panel.visible
				##si es regalo
				if Global.is_gift:
					$UsagePanel/UseButton.visible = false
					$UsagePanel/AssignButton.visible = false
					$UsagePanel/DropButton.visible = false
					$UsagePanel/GiftButton.visible = true
					$UsagePanel/btn_sell.visible = false
				elif Global.going_to_sell:
					$UsagePanel/UseButton.visible = false
					$UsagePanel/AssignButton.visible = false
					$UsagePanel/DropButton.visible = false
					$UsagePanel/GiftButton.visible = false
					$UsagePanel/btn_sell.visible = true
				else:
					$UsagePanel/UseButton.visible = true
					$UsagePanel/AssignButton.visible = true
					$UsagePanel/DropButton.visible = true
					$UsagePanel/GiftButton.visible = false
					$UsagePanel/btn_sell.visible = false
		# Dragging item
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.is_pressed():
				outer_border.modulate = Color(1, 1, 0)
				drag_start.emit(self)
			else:
				outer_border.modulate = Color(1, 1, 1)
				drag_end.emit()

## SI ES REGALO

func _on_gift_button_pressed() -> void:
	usage_panel.visible = false
	if item != null:
		if Global.player_node:
			Global.remove_item(item["type"], item["effect"])
			Global.remove_hotbar_item(item["type"], item["effect"])
			GlobalStats.item_gift = item["name"]

func update_durability_bar(new_item):
	#print(item)
	#durability_bar.get("theme_override_styles/fill").bg_color = Color(0, 1, 0)
	if item.has("durability") and item["durability"] != null:
		durability_bar.visible = true
		var max_durability = float(item["max_durability"]) # Puedes definir max_durability si quieres
		#print(item["durability"], "DURABILIDAD EN PORCENT")
		var percent = (float(item["durability"]) / float(item["max_durability"])) * 100.0
		durability_bar.value = float(percent)
		## Colorea según porcentaje
		durability_bar.get("theme_override_styles/fill").bg_color = Color(0, 1, 0) # verde
		#if percent > 60:
			#durability_bar.get("theme_override_styles/fill").bg_color = Color(0, 1, 0) # verde
		#elif percent > 30:
			#durability_bar.get("theme_override_styles/fill").bg_color = Color(1, 1, 0) # amarillo
		#else:
			#durability_bar.get("theme_override_styles/fill").bg_color = Color(1, 0, 0) # rojo
	else:
		durability_bar.visible = false

func update_durability_bar_new(new_item):
	#print(item)
	#durability_bar.get("theme_override_styles/fill").bg_color = Color(0, 1, 0)
	if new_item.has("durability") and new_item["durability"] != null:
		durability_bar.visible = true
		var max_durability = float(new_item["max_durability"]) # Puedes definir max_durability si quieres
		#print(new_item["durability"], "DURABILIDAD EN PORCENT")
		var percent = (float(new_item["durability"]) / float(new_item["max_durability"])) * 100.0
		durability_bar.value = float(percent)
		## Colorea según porcentaje
		durability_bar.get("theme_override_styles/fill").bg_color = Color(0, 1, 0) # verde
		#if percent > 60:
			#durability_bar.get("theme_override_styles/fill").bg_color = Color(0, 1, 0) # verde
		#elif percent > 30:
			#durability_bar.get("theme_override_styles/fill").bg_color = Color(1, 1, 0) # amarillo
		#else:
			#durability_bar.get("theme_override_styles/fill").bg_color = Color(1, 0, 0) # rojo
	else:
		durability_bar.visible = false




##vender
func _on_btn_sell_pressed() -> void:
	#usage_panel.visible = false
	if item != null:
		if Global.player_node:
			Global.remove_item(item["type"], item["effect"])
			Global.remove_hotbar_item(item["type"], item["effect"])
			GlobalStats.money += check_value(item["name"])

func check_value(data):
	
	match data:
		"WOOD", "PLAYERVISUAL":
			return 1
		"CARROT":
			return 80
		"RADISH":
			return 120
		"LETTUCE":
			return 160
		"ESCAROLE":
			return 210
		"ONION":
			return 270
		"CABAGE":
			return 350
		"BROCCOLI":
			return 440
		"ANIMAL FOOD":
			return 50
		"BABY CHICKEN":
			return 500
		"HEN":
			return 2000
		"ROOSTER":
			return 2200
		"OLD HEN":
			return 1000
		"OLD ROOSTER":
			return 1000
		"CHICKEN EGG":
			return 150
		"ROOSTER FEATHER":
			return 500
		"OLD CHICKEN EGG":
			return 115
		"OLD ROOSTER FEATHER":
			return 700
		"BABY COW":
			return 1200
		"COW":
			return 3500
		"BULL":
			return 3700
		"OLD COW":
			return 2000
		"OLD BULL":
			return 2000
		"MILK":
			return 220
		"BIG MILK":
			return 180
		"BULL HORN":
			return 1200
		"OLD BULL HORN":
			return 1500
		"BABY RABBIT":
			return 2500
		"MALE RABBIT":
			return 2700
		"OLD FEMALE RABBIT":
			return 1500
		"OLD MALE RABBIT":
			return 1500
		"RABBIT TAIL":
			return 900
		"BABY SNAKE":
			return 1600
		"FEMALE SNAKE":
			return 3500
		"MALE SNAKE":
			return 3800
		"SNAKE EGG":
			return 250
		"OLD FEMALE SNAKE":
			return 3000
		"OLD MALE SNAKE":
			return 3200
		"POISON":
			return 1200
		"SNAKE SCALE":
			return 200
		"BIG POISON":
			return 950
		"BABY AXOLOTE":
			return 9500
		"FEMALE AXOLOTE":
			return 15000
		"MALE AXOLOTE":
			return 18000
		"FEMALE AXOLOTE SPHERE":
			return 300
		"MALE AXOLOTE SPHERE":
			return 5000
		"GOLD FISH":
			return 20
		"MUD FISH":
			return 30
		"GRAY TROUT":
			return 40
		"LEMON LAB":
			return 100
		"PLRECOSTOMUS":
			return 110
		"MOON CATFISH":
			return 120
		"SLIME BALL":
			return 20
		
		_:
			return 1

func spawn_animal(animal: String, animal_data: Dictionary):
	var animal_scene = ""
	match animal:
		"BABY CHICKEN":
			animal_scene = preload("res://Scenes/animals/baby_chicken.tscn")
	match animal:
		"HEN":
			animal_scene = preload("res://Scenes/animals/hen.tscn")
	match animal:
		"ROOSTER":
			animal_scene = preload("res://Scenes/animals/rooster.tscn")
	match animal:
		"OLD ROOSTER":
			animal_scene = preload("res://Scenes/animals/old_rooster.tscn")
	match animal:
		"OLD HEN":
			animal_scene = preload("res://Scenes/animals/old_hen.tscn")
	match animal:
		"BABY COW":
			animal_scene = preload("res://Scenes/animals/baby_cow.tscn")
	match animal:
		"COW":
			animal_scene = preload("res://Scenes/animals/cow.tscn")
	match animal:
		"BULL":
			animal_scene = preload("res://Scenes/animals/bull.tscn")
	match animal:
		"BULL":
			animal_scene = preload("res://Scenes/animals/bull.tscn")
	match animal:
		"OLD COW":
			animal_scene = preload("res://Scenes/animals/old_cow.tscn")
	match animal:
		"OLD BULL":
			animal_scene = preload("res://Scenes/animals/old_bull.tscn")
	match animal:
		"BABY RABBIT":
			animal_scene = preload("res://Scenes/animals/baby_rabbit.tscn")
	match animal:
		"FEMALE RABBIT":
			animal_scene = preload("res://Scenes/animals/female_rabbit.tscn")
	match animal:
		"MALE RABBIT":
			animal_scene = preload("res://Scenes/animals/male_rabbit.tscn")
	match animal:
		"OLD MALE RABBIT":
			animal_scene = preload("res://Scenes/animals/old_male_rabbit.tscn")
	match animal:
		"OLD FEMALE RABBIT":
			animal_scene = preload("res://Scenes/animals/old_female_rabbit.tscn")
	match animal:
		"BABY SNAKE":
			animal_scene = preload("res://Scenes/animals/baby_snake.tscn")
	match animal:
		"MALE SNAKE":
			animal_scene = preload("res://Scenes/animals/male_snake.tscn")
	match animal:
		"FEMALE SNAKE":
			animal_scene = preload("res://Scenes/animals/female_snake.tscn")
	match animal:
		"OLD MALE SNAKE":
			animal_scene = preload("res://Scenes/animals/old_male_snake.tscn")
	match animal:
		"OLD FEMALE SNAKE":
			animal_scene = preload("res://Scenes/animals/old_female_snake.tscn")
	match animal:
		"BABY AXOLOTE":
			animal_scene = preload("res://Scenes/animals/baby_axolote.tscn")
	match animal:
		"FEMALE AXOLOTE":
			animal_scene = preload("res://Scenes/animals/female_axolote.tscn")
	match animal:
		"MALE AXOLOTE":
			animal_scene = preload("res://Scenes/animals/male_axolote.tscn")

	var animal_instance = animal_scene.instantiate()
	animal_instance.global_position = Global.player_node.position
	
	# Usar método setup para pasar los datos
	animal_instance.setup(animal_data)
	
	get_tree().current_scene.add_child(animal_instance)


func find_animal_data_to_spawn(animal_type: String) -> Dictionary:
	print("TRATANDO DE ENCONTRAR: ", animal_type)
	for animal_data in GlobalStats.farm_animals:
		print("PASO EL FILTRO: si hay animales", animal_data)
		if animal_data.name == animal_type and not animal_data.in_farm:
			print("ENCONTRO UN ANIMAL QUE NO ESTA EN LA GRANJA ES ESTE: ", animal_data)
			animal_data.in_farm = true  # marcar como ya spawneado
			return animal_data
	return {}
