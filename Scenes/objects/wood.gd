extends Node2D

@onready var audio: AudioStreamPlayer2D = $AudioStreamPlayer2D

@export var object_state = ""

@export var durability = 45

#func _ready() -> void:
	#
	#await get_tree().create_timer(1.0).timeout
	#spawn_item(Global.spawnable_items[0], position)

#func spawn_item(data, position):
	#var item_scene = preload("res://Scenes/Inventory_Item.tscn")
	#var item_instance = item_scene.instantiate()
	#item_instance.initiate_items(data["type"], data["name"], data["effect"], data["texture"])
	#item_instance.global_position = position
	#get_parent().add_child(item_instance)
	#items.add_child(item_instance)
	
	#const plant = preload("res://scenes/plants/plant.tscn")
	#var item_instance = plant.instantiate()
	#item_instance.position = position
	#item_instance.plant_name = "CORN SEED"
	#print("Estoy en el árbol:", is_inside_tree())
	#print("Mi parent es:", get_parent())
#
	#get_parent().add_child(item_instance)
	#print("creas")
	


func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if !Global.player_node.is_dead:
		if (Stats.item_name_selected.contains("AXE") or Stats.item_name_selected == "") and object_state == "" and !Global.player_node.is_dead:
			if event.is_action("mouse_action"):
				if durability > 0:
					Global.use_item("AXE", "")
					durability -= Global.check_durability()
					audio.stream = load("res://sonidos/sounds/hit_wood.ogg")
					audio.pitch_scale = randf_range(1.0, 2.0)
					audio.play() 
					Stats.expend_energy(1)
					$CPUParticles2D.emitting = true
					await get_tree().create_timer(0.5).timeout
					$CPUParticles2D.emitting = false
				else:
					$Area2D/CollisionShape2D.disabled = true
					Stats.expend_energy(1)
					$TextureRect.visible = false
					Global.spawn_item(Global.spawnable_items[1], position)
					object_state = "destroy"
					audio.stream = load("res://sonidos/sounds/wood_destroy.ogg")
					audio.play()
					await get_tree().create_timer(3.0).timeout
					queue_free()
