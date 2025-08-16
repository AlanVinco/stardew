extends Node2D

const areaPlantable = preload("res://Scenes/plants/plantable.tscn")
@onready var cross_pixel: Sprite2D = $CrossPixel

@onready var player: Player = $".."
@onready var shovel_item: Node2D = $"../ShovelItem"

var plantable_mouse = false
var item_name = ""

var plantableNode: Node = null
var plantData = ""

func use_wood_fork():
	plantable_mouse = true
	cross_pixel.visible = true
	set_process(true)
	item_name = "WOOD"
	#var item_instance = areaPlantable.instantiate()
	#item_instance.position = position - Vector2(-8, -8)

func _process(delta: float) -> void:
	if plantable_mouse and item_name == "WOOD":
		cross_pixel.global_position = get_global_mouse_position()

func _input(event):
	if player.is_dead:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed and plantable_mouse and item_name == "WOOD" and Stats.energy >1 and shovel_item.exist_plant and plantableNode:
		#print("plantar")
		Stats.expend_energy(20)
		Global.use_item("WOODEN SHOVEL", "")
		destroy_area()

func destroy_area():
	$CrossPixel/DestroyPlantSound.play()
	print("PLANT DATA, ", plantData)
	print(FarmManager.fields_data)
	FarmManager.delete_field(plantData)
	print(FarmManager.fields_data)
	plantableNode.queue_free()
	
func cancel_fork():
	plantable_mouse = false
	cross_pixel.visible = false
	set_process(false)
	item_name = ""
	
