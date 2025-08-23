### Inventory_UI.gd

extends Control

# Scene-Tree Node references
@onready var grid_container = $GridContainer
@onready var line_money_edit: LineEdit = $LineMoneyEdit
var old_text := ""

#Drag and drop
var dragged_slot = null

func _ready():
	line_money_edit.text_changed.connect(_only_numbers)
	# Connect function to signal to update inventory UI
#func _ready():
	Global.inventory_updated.connect(_on_inventory_updated)
	Global.item_updated.connect(_on_item_updated) # ← actualizaciones finas por índice
	_on_inventory_updated()

func _on_item_updated(index):
	#print("item_update")
	# Actualiza solo el slot afectado
	if index < 0 or index >= grid_container.get_child_count():
		return
	var slot := grid_container.get_child(index)
	slot.set_slot_index(index)
	var item = Global.inventory[index]
	if item != null:
		slot.set_item(item)
	else:
		slot.set_empty()


# Update inventory UI
func _on_inventory_updated():
	#print("inventory_update")
	# Deja exactamente el mismo número de slots que el inventario
	clear_grid_container()

	# Recorremos por índice para poder asignar slot_index
	for i in range(Global.inventory.size()):
		var slot = Global.inventory_slot_scene.instantiate()

		# MUY IMPORTANTE: cada slot debe saber qué índice representa
		slot.set_slot_index(i)

		# Conexiones de drag & drop
		slot.drag_start.connect(_on_drag_start)
		slot.drag_end.connect(_on_drag_end)

		# Añadir a la grilla
		grid_container.add_child(slot)

		# Pintar el contenido del slot según el inventario
		var item = Global.inventory[i]
		if item != null:
			slot.set_item(item)
		else:
			slot.set_empty()

				
# Clear inventory UI grid	
func clear_grid_container():
	while grid_container.get_child_count() > 0:
		var child = grid_container.get_child(0)
		grid_container.remove_child(child)
		child.queue_free()
		
# Store dragged slot reference
func _on_drag_start(slot_control : Control):
	dragged_slot = slot_control
	print("Drag started fro slot: ", dragged_slot)

func _on_drag_end():
	var target_slot = get_slot_under_mouse()
	if target_slot and dragged_slot != target_slot:
		drop_slot(dragged_slot, target_slot)
	elif dragged_slot != target_slot:
		var drop_position = Global.player_node.global_position
		var drop_offset = Vector2(50, 0)
		drop_offset = drop_offset.rotated(Global.player_node.rotation)
		if Global.valid_item:
			Global.drop_item(dragged_slot.item, drop_position + drop_offset)
			Global.unassign_hotbar_item(dragged_slot.item["type"], dragged_slot.item["effect"])
			Global.remove_item(dragged_slot.item["type"], dragged_slot.item["effect"])
	dragged_slot = null
		
# Get the current mouse position in the grid_container's coordinate system
func get_slot_under_mouse() -> Control:
	var mouse_position = get_global_mouse_position()
	for slot in grid_container.get_children():
		var slot_rect = Rect2(slot.global_position, slot.size)
		if slot_rect.has_point(mouse_position):
			return slot
	return null
	
# Find the index of a slot	
func get_slot_index(slot: Control) -> int:
	for i in range(grid_container.get_child_count()):
		if grid_container.get_child(i) == slot:
			# Valid slot found
			return i
	# Invalid slot
	return -1
	
# Drop slots
func drop_slot(slot1: Control, slot2: Control):
	var slot1_index = get_slot_index(slot1)	
	var slot2_index = get_slot_index(slot2)	
	if slot1_index == -1 or slot2_index == -1:
		print("Invalid slots found")
		return
	else:
		if Global.swap_inventory_items(slot1_index, slot2_index):
			print("Drpping slot items: ", slot1, slot2_index)
			_on_inventory_updated()

func _only_numbers(text: String) -> void:
	if text.is_empty() or text.is_valid_int():
		old_text = text
	else:
		line_money_edit.text = old_text
