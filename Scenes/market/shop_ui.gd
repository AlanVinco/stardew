extends Node2D
@onready var options_container: VBoxContainer = $OptionsContainer
@onready var shop_canvas_layer: CanvasLayer = $ShopCanvasLayer


var store_items = {
	"CARROT SEED": {"price": 20, "max": 50000, "data": { "quantity": 1, "type": "SEED3", "name": "CARROT SEED", "effect": "", "texture": load("res://Assets/items/plants/zanahoria_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"RADISH SEED": {"price": 30, "max": 50000, "data": { "quantity": 1, "type": "SEED4", "name": "RADISH SEED", "effect": "", "texture": load("res://Assets/items/plants/rabano_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"LETTUCE SEED": {"price": 40, "max": 50000, "data": { "quantity": 1, "type": "SEED5", "name": "LETTUCE SEED", "effect": "", "texture": load("res://Assets/items/plants/lechuga_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"ESCAROLE SEED": {"price": 50, "max": 50000, "data": { "quantity": 1, "type": "SEED6", "name": "ESCAROLE SEED", "effect": "", "texture": load("res://Assets/items/plants/escarole_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"CABAGE SEED": {"price": 60, "max": 50000, "data": { "quantity": 1, "type": "SEED7", "name": "CABAGE SEED", "effect": "", "texture": load("res://Assets/items/plants/col_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"BROCCOLI SEED": {"price": 70, "max": 50000, "data": { "quantity": 1, "type": "SEED8", "name": "BROCCOLI SEED", "effect": "", "texture": load("res://Assets/items/plants/brocoli_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
	"ONION SEED": {"price": 100, "max": 50000, "data": { "quantity": 1, "type": "SEED9", "name": "ONION SEED", "effect": "", "texture": load("res://Assets/items/plants/cebolla_seed.png"), "scene_path": "res://Scenes/Inventory_Item.tscn" }},
}
var cart = {}  # Diccionario para almacenar los artículos seleccionados
var player_inventory  # Referencia al inventario del jugador

@onready var shop_container: VBoxContainer = $ShopCanvasLayer/ScrollContainer/ShopContainer

func _ready() -> void:
	GlobalText.text_end.connect(next_dialogue)
	$AnimatedSprite2D.play("idle")
	player_inventory = Global.inventory
	update_shop_ui()
	
func update_shop_ui():
	#$Control.visible = true
	# Limpia la tienda antes de actualizar
	for child in shop_container.get_children():
		child.queue_free()
	
	for item in store_items.keys():
		var hbox = HBoxContainer.new()
		var label = Label.new()
		label.theme = load("res://Scenes/UI/label_shop.tres")
		label.text = str(store_items[item]["price"])+"$ " + item
		
		var minus_button = Button.new()
		minus_button.text = "-"
		minus_button.connect("pressed", Callable(self, "_decrease_quantity").bind(item))
		minus_button.theme = load("res://Scenes/UI/button_talk.tres")
		minus_button.set("theme_override_font_sizes/font_size", 50)
		
		var quantity_label = Label.new()
		quantity_label.theme = load("res://Scenes/UI/label_shop.tres")
		quantity_label.text = str(cart.get(item, 0))
		var green = Color("#33de00")
		quantity_label.set("theme_override_colors/font_color",green)
		
		var plus_button = Button.new()
		plus_button.theme = load("res://Scenes/UI/button_talk.tres")
		plus_button.text = "+"
		plus_button.set("theme_override_font_sizes/font_size", 50)
		plus_button.connect("pressed", Callable(self, "_increase_quantity").bind(item, quantity_label))
		
		hbox.add_child(label)
		hbox.add_child(minus_button)
		hbox.add_child(quantity_label)
		hbox.add_child(plus_button)
		shop_container.add_child(hbox)

func _increase_quantity(item, quantity_label):
	var max_stack = store_items[item]["max"]
	if cart.get(item, 0) < max_stack:
		cart[item] = cart.get(item, 0) + 1
		quantity_label.text = str(cart[item])

func _decrease_quantity(item):
	if cart.get(item, 0) > 0:
		cart[item] -= 1
		if cart[item] == 0:
			cart.erase(item)
	update_shop_ui()


#func _on_button_pressed() -> void:
	#var total_cost = 0
	#for item in cart:
		#total_cost += cart[item] * store_items[item]["price"]
	#
	#if GlobalInventoryItems.totalItems.get("Dinero", 0) >= total_cost:
		#player.use_item("Dinero", total_cost)
		#for item in cart:
			##print("item que se agregara ", item)
			#player.collect_item(item, cart[item])
		#cart.clear()
		#update_shop_ui()
		#print("Compra realizada con éxito")
		#$Control.visible = false
	#else:
		#print("No tienes suficiente dinero")
		#$Control.visible = false

func _on_button_buy_pressed() -> void:
	#activa para que se vea y carga los botones para comprar
	update_shop_ui()


func _on_btn_shop_pressed() -> void:
	var total_cost = 0
	for item in cart:
		total_cost += cart[item] * store_items[item]["price"]
	
	if GlobalStats.money >= total_cost:
		GlobalStats.money -= total_cost
		for item in cart:
			#cart[item] = total de productos
			#print("cantidad  que se agregara", cart[item])
			#print("item que se agregara", item)
			#print(store_items[item].data)
			#player.collect_item(item, cart[item])
			var item_to_add = store_items[item].data
			item_to_add.quantity = cart[item]
			Global.add_item(store_items[item].data)
		cart.clear()
		update_shop_ui()
		print("Compra realizada con éxito")
		#$Control.visible = false
	else:
		print("No tienes suficiente dinero")
		#$Control.visible = false


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player:
		options_container.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		options_container.visible = false

func _on_btn_buy_pressed() -> void:
	Global.player_node.can_move = false
	shop_canvas_layer.visible = true

func _on_btn_sell_pressed() -> void:
	$SellContainer/CanvasLayer.visible = true
	Global.going_to_sell = true
	Global.player_node.can_move = false


func _on_btn_exit_pressed() -> void:
	Global.player_node.can_move = true
	shop_canvas_layer.visible = false

func _on_btn_talk_pressed() -> void:
	## talk
	var puntos_reputacion = GlobalStats.girl_points["npc_Chizu"].points
	
	
	if puntos_reputacion <= 120:
		VisualManager.visual_text_girl_data.girlName = "npc_Chizu"
		VisualManager.visual_text_girl_data.map = get_parent().scene_file_path
		VisualManager.visual_text_girl_data.sceneName = str("npc_Chizu")+"_saludo_normal"
		VisualManager.visual_text_girl_data.sceneCodeTxt = str("npc_Chizu")+"_saludo_normal"
		GlobalStats.change_scene_async("res://Scenes/visual/visualTex.tscn")

func next_dialogue():
	Global.is_gift = false
	GlobalStats.girl_selected = ""

func start_dialog():
	GlobalText.sceneName = "TUTORIAL1"
	GlobalText.sceneCodeTxt = "TUTORIAL"
	GlobalText._on_all_texts_displayed()
