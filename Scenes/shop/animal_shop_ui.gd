extends Node2D

var store_items = {
	"CORN SEED": {"price": 0, "max": 50000, "data": { "quantity": 1, "type": "SEED", "name": "CORN SEED", "effect": "", "texture": load("res://Assets/items/item_5.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"EGGPLANT SEED": {"price": 0, "max": 50000, "data": { "quantity": 1, "type": "SEED1", "name": "EGGPLANT SEED", "effect": "", "texture": load("res://Assets/items/item_8.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"BABY CHICKEN": {"price": 50, "max": 50000, "data": {"quantity": 1, "type": "BABY CHICKEN", "name": "BABY CHICKEN", "effect": "", "texture": preload("res://Assets/items/item_chiken.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",}},
	"BABY COW": {"price": 50, "max": 50000, "data": {"quantity": 1, "type": "BABY COW", "name": "BABY COW", "effect": "", "texture": preload("res://Assets/items/item_baby_cow.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",}},
	"BABY RABBIT": {"price": 50, "max": 50000, "data": {"quantity": 1, "type": "BABY RABBIT", "name": "BABY RABBIT", "effect": "", "texture": preload("res://Assets/items/item_baby_conejo.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",}},
	"BABY SNAKE": {"price": 50, "max": 50000, "data": {"quantity": 1, "type": "BABY SNAKE", "name": "BABY SNAKE", "effect": "", "texture": preload("res://Assets/items/item_baby_snake.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",}},
	"FOOD": {"price": 50, "max": 50000, "data": {"quantity": 1, "type": "ANIMAL FOOD", "name": "ANIMAL FOOD", "effect": "", "texture": preload("res://Assets/items/item_animal_food.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",}},
	"BABY AXOLOTE": {"price": 50, "max": 50000, "data": {"quantity": 1, "type": "BABY AXOLOTE", "name": "BABY AXOLOTE", "effect": "", "texture": preload("res://Assets/items/item_baby_axolote.png"),"scene_path": "res://Scenes/Inventory_Item.tscn",}},
}
var cart = {}  # Diccionario para almacenar los artículos seleccionados
var player_inventory  # Referencia al inventario del jugador
var total = 0
@onready var shop_container = $CanvasLayer/ShopContainer

func _ready() -> void:
	GlobalText.text_end.connect(next_dialogue)
	$AnimatedSprite2D.play("idle")
	player_inventory = Global.inventory

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		$btn_buy.visible = true
		$btn_talk.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		$btn_buy.visible = false
		$btn_talk.visible = false


###ANIMAL

func load_animal_data(data):
	#GlobalStats.ID_animal +=1
	
	var chicken_data = {
	"name": data,
	"feed": false,
	"food": "ANIMAL FOOD",
	"drop_item": "",
	"days": 0,
	"gender": "MALE",
	"sleep": false,
	"in_farm": false,
	"id": get_next_animal_id()
}
	var gender = randi_range(0, 1)
	print(gender)
	if gender == 0:
		chicken_data.gender = "MALE"
	else:
		chicken_data.gender = "FEMALE"
	#print(chicken_data)

	GlobalStats.farm_animals.append(chicken_data)

func get_next_animal_id():
	var max_id = 0
	for animal in GlobalStats.farm_animals:
		max_id = max(max_id, animal.get("id", 0))
	return max_id + 1


func _on_btn_buy_pressed() -> void:
	$CanvasLayer.visible = true


func _on_btn_chicken_pressed() -> void:
	if GlobalStats.money >=800:
		GlobalStats.money -= 800
		load_animal_data("BABY CHICKEN")
		Global.add_item(store_items["BABY CHICKEN"].data)


func _on_btn_exit_pressed() -> void:
	$CanvasLayer.visible = false

func next_dialogue():
	Global.is_gift = false
	GlobalStats.girl_selected = ""

func start_dialog():
	GlobalText.sceneName = "TUTORIAL1"
	GlobalText.sceneCodeTxt = "TUTORIAL"
	GlobalText._on_all_texts_displayed()


func _on_btn_talk_pressed() -> void:
	## talk
	var puntos_reputacion = GlobalStats.girl_points["npc_Stelyra"].points
	
	
	if puntos_reputacion <= 120:
		VisualManager.visual_text_girl_data.girlName = "npc_Stelyra"
		VisualManager.visual_text_girl_data.map = get_parent().scene_file_path
		VisualManager.visual_text_girl_data.sceneName = str("npc_Stelyra")+"_saludo_normal"
		VisualManager.visual_text_girl_data.sceneCodeTxt = str("npc_Stelyra")+"_saludo_normal"
		GlobalStats.change_scene_async("res://Scenes/visual/visualTex.tscn")


func _on_button_pressed() -> void:
	if GlobalStats.money >=1500:
		GlobalStats.money -= 1500
		load_animal_data("BABY COW")
		Global.add_item(store_items["BABY COW"].data)


func _on_btn_rabbit_pressed() -> void:
	if GlobalStats.money >=1000:
		GlobalStats.money -= 1000
		load_animal_data("BABY RABBIT")
		Global.add_item(store_items["BABY RABBIT"].data)


func _on_btn_snake_pressed() -> void:
	if GlobalStats.money >=1800:
		GlobalStats.money -= 1800
		load_animal_data("BABY SNAKE")
		Global.add_item(store_items["BABY SNAKE"].data)

func _on_btn_food_pressed() -> void:
	if GlobalStats.money >=100:
		GlobalStats.money -= 100
		Global.add_item(store_items["FOOD"].data)


func _on_btn_axolo_pressed() -> void:
	if GlobalStats.money >=10000:
		GlobalStats.money -= 10000
		load_animal_data("BABY AXOLOTE")
		Global.add_item(store_items["BABY AXOLOTE"].data)
