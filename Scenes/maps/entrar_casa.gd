extends Node
@onready var door_house_1: Area2D = $"../DoorHouse1"
@onready var door_house_2: Area2D = $"../DoorHouse2"
@onready var door_house_3: Area2D = $"../DoorHouse3"
@onready var door_house_4: Area2D = $"../DoorHouse4"
@onready var door_house_5: Area2D = $"../DoorHouse5"


func _ready() -> void:
	TimeManager.time_updated.connect(_on_time_updated)

func _on_time_updated(_formatted_time: String, hour: int, _minute: int):
	check_house()
		
func check_house():
	if TimeManager.hour == 1 or TimeManager.hour == 2:
		door_house_1.visible = false
		door_house_2.visible = false
		door_house_3.visible = false
		door_house_4.visible = false
		door_house_5.visible = false
	else:
		door_house_1.visible = true
		door_house_2.visible = true
		door_house_3.visible = true
		door_house_4.visible = true
		door_house_5.visible = true
		#spiar
	
