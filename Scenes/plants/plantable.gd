extends Node2D

@export var has_seed = false

const plant = preload("res://scenes/plants/plant.tscn")

var ground_state = ""

var plant_selected = ""

@onready var audio = $AudioStreamPlayer2D

var can_plant = true
var tile_key = position.floor()
var saved


func _ready():
	await get_tree().create_timer(0.1).timeout
	tile_key = self.position
	#print(tile_key)
	saved = FarmManager.get_field(tile_key)
	#print(saved, "este es el saved")
	
	if saved:
		ground_state = saved.get("ground_state", "")
		has_seed = saved.get("has_seed", false)
		plant_selected = saved.get("plant_name", "")
		
		update_visual_ground_state()

		if has_seed and plant_selected != "":
			await get_tree().create_timer(0.2).timeout
			var item_instance = plant.instantiate()
			item_instance.position = position - Vector2(-8, -8)
			item_instance.plant_name = plant_selected
			if saved.has("plant_stage"):
				item_instance.start_stage = int(saved["plant_stage"]) 
				#item_instance.update_plant()
				#item_instance.plant.frame = int(saved["plant_stage"]) 
			get_parent().add_child(item_instance)
			item_instance.collected_plant.connect(start_ground)



func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if !Global.player_node.is_dead:
		if !has_seed and Stats.item_selected == "HOE" and ground_state == "" and can_plant:
			if event.is_action("mouse_action"):
				audio.stream = load("res://sonidos/sounds/arar_tierra.ogg")
				audio.play() 
				$Arada.visible = true
				$Normal.visible = false
				$Mojada.visible = false
				ground_state = "arada"
				Stats.expend_energy(2)
				Global.use_item("AXE", "")
				$CPUParticles2D.emitting = true
				$CPUParticles2D.color = Color("534100")
				await get_tree().create_timer(0.5).timeout
				$CPUParticles2D.emitting = false
				
				
		if Stats.item_selected == "BUCKET" and ground_state == "arada":
			if event.is_action("mouse_action"):
				audio.stream = load("res://sonidos/sounds/regar_sound.ogg")
				audio.play()  
				$Arada.visible = false
				$Normal.visible = false
				$Mojada.visible = true
				ground_state = "mojada"
				Stats.expend_energy(2)
				Global.use_item("AXE", "")
				$CPUParticles2D.emitting = true
				$CPUParticles2D.color = Color("1f00c6")
				await get_tree().create_timer(0.5).timeout
				$CPUParticles2D.emitting = false
				Stats.can_plant = true
				
				FarmManager.save_field(global_position, {
				"ground_state": ground_state,
				"has_seed": has_seed,
				"plant_name": plant_selected,
				"plant_stage": saved.get("plant_stage", 0)
				})

				
				
		
		if !has_seed and (Stats.item_name_selected.contains("SEED")) and ground_state == "mojada":
			plant_selected = Stats.item_name_selected
			if event.is_action("mouse_action"):
				use_hotbar_item(Stats.item_hot_bar_index)
				audio.stream = load("res://sonidos/sounds/plantar_sound.ogg")
				audio.play() 
				create_plant()
				
				has_seed = true
				Stats.expend_energy(2)
				$CPUParticles2D.emitting = true
				$CPUParticles2D.color = Color("007f55")
				await get_tree().create_timer(0.5).timeout
				$CPUParticles2D.emitting = false
		FarmManager.save_field(global_position, {
		"ground_state": ground_state,
		"has_seed": has_seed,
		"plant_name": plant_selected,
		"plant_stage": saved.get("plant_stage", 0) if saved else 0
		})
		



func start_ground():
	audio.stream = load("res://sonidos/sounds/plantar_sound.ogg")
	audio.play() 
	$Normal.visible = true
	$Arada.visible = false
	$Mojada.visible = false
	ground_state = ""
	has_seed = false


func _on_area_2d_mouse_entered() -> void:
	cant_plant(true)
	if ground_state == "mojada":
		Stats.can_plant = true
		
		
		
func _on_area_2d_mouse_exited() -> void:
	Stats.can_plant = false
	cant_plant(false)


func use_hotbar_item(slot_index):
	if slot_index < Global.hotbar_inventory.size():
		var item = Global.hotbar_inventory[slot_index]
		if item != null:
			# Use item
			var item_usable = check_item_type(item)
			if item_usable:
				# Remove item
				item["quantity"] -= 1
				if item["quantity"] <= 0:
					Stats.item_selected = ""
					Stats.item_name_selected = ""
					Global.hotbar_inventory[slot_index] = null
					Global.remove_item(item["type"], item["effect"])
				Global.inventory_updated.emit()
				
func check_item_type(item):
	Stats.item_selected = item.type
	Stats.item_name_selected = item.name
	if item.type.contains("SEED"):
		return true
	else:
		return false

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("object"):
		can_plant = false

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("object"):
		can_plant = true

#func has_existing_plant() -> bool:
	#for child in get_parent().get_children():
		#if child is Node2D and child.global_position.distance_to(global_position) < 8:
			#if "plant_name" in child:
				#return true
	#return false

func create_plant():
	var item_instance = plant.instantiate()
	item_instance.position = position - Vector2(-8, -8)
	item_instance.plant_name = plant_selected
	get_parent().add_child(item_instance)
	item_instance.collected_plant.connect(start_ground)

func update_visual_ground_state():
	#print(ground_state)
	$Normal.visible = false
	$Arada.visible = false
	$Mojada.visible = false

	match ground_state:
		"arada":
			$Arada.visible = true
		"mojada":
			$Mojada.visible = true
		_:
			$Normal.visible = true

func cant_plant(value:bool):

	##si ya existe la planta le dice a shovel que no puede plantar 
	if value:
		Global.player_node.shovel_item.exist_plant = true
		##si ya existe la planta le da toda la informacion a item fork
		Global.player_node.fork_item.plantableNode = self
		Global.player_node.fork_item.plantData = global_position
		
	else:
		Global.player_node.shovel_item.exist_plant = false
		
		Global.player_node.fork_item.plantableNode = null
		Global.player_node.fork_item.plantData = ""
	
	
