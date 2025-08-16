extends Node
@onready var door_shop: Area2D = $"../DoorShop"
@onready var door_animals: Area2D = $"../DoorAnimals"

func _ready() -> void:
	TimeManager.time_updated.connect(_on_time_updated)

func _on_time_updated(_formatted_time: String, hour: int, _minute: int):
	market_()
	animal_shop()
		
func animal_shop():
	if TimeManager.hour >= 20 or TimeManager.hour <=8:
		door_animals.visible = false
	else:
		door_animals.visible = true
	
func market_():
	print(TimeManager.hour)
	if TimeManager.hour >= 18 or TimeManager.hour <=8:
		door_shop.visible = false
	else:
		door_shop.visible = true
