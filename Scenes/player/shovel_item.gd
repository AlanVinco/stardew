extends Node2D

const areaPlantable = preload("res://Scenes/plants/plantable.tscn")
@onready var dirt: TileMapLayer = $Dirt

@onready var player: Player = $".."

var plantable_mouse = false
var item_name = ""
var exist_plant = false

func use_wood_shovel_item():
	plantable_mouse = true
	dirt.visible = true
	set_process(true)
	item_name = "WOOD"
	#var item_instance = areaPlantable.instantiate()
	#item_instance.position = position - Vector2(-8, -8)

func _process(delta: float) -> void:
	if plantable_mouse and item_name == "WOOD":
		dirt.global_position = get_global_mouse_position()
		if exist_plant:
			dirt.self_modulate = Color(0.838, 0.0, 0.5)
		else:
			dirt.self_modulate = Color(1.0, 1.0, 0.5)

func _input(event):
	if player.is_dead:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and plantable_mouse and item_name == "WOOD" and Stats.energy >1 and !exist_plant:
		#print("plantar")
		Stats.expend_energy(20)
		Global.use_item("WOODEN SHOVEL", "")
		create_area()

func create_area():
	if check_map():
		var NodeMap = get_parent().get_parent().area_plantable
		
		var item_instance = areaPlantable.instantiate()
		item_instance.position = get_global_mouse_position()
		NodeMap.add_child(item_instance)
		$Dirt/CrearTerreno.play()
	
func check_map():
	var mapName 
	if get_parent().get_parent().mapname:
		mapName = get_parent().get_parent().mapname
		if mapName == "FARM":
			return true
		else:
			return false
	else:
		return false

func cancel_shovel():
	plantable_mouse = false
	dirt.visible = false
	set_process(false)
	item_name = ""
