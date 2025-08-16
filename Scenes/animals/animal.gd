extends CharacterBody2D

@onready var anim: AnimatedSprite2D = $Animations

var velocidad: float = 40.0
var direction := 0  # -1 izquierda, 1 derecha, 0 sin moverse

@onready var options_container: VBoxContainer = $OptionsContainer

@export var animal_name = "BABY CHICKEN"
@export var feed = false
@export var food = "ANIMAL FOOD"
@export var drop_item = ""
@export var days = 0
@export var gender = "MALE"
@export var sleep = false
var id = 0
var in_farm = true

func _ready():
	$Animations/Label.text = str(id)
	$Animations/Label.visible = false
	GlobalStats.time_changed.connect(light_status)
	light_status()
	check_is_feed()
	comportamiento_random()

func _physics_process(delta):
	if !sleep:
		if direction != 0:
			velocity.x = direction * velocidad
			anim.play("walk")
			anim.flip_h = direction == -1
		else:
			velocity.x = 0
			anim.play("idle")
		
		move_and_slide()

func comportamiento_random() -> void:
	if !sleep:
		await get_tree().create_timer(randf_range(3.0, 7.0)).timeout
		$AnimalSound.pitch_scale = randf_range(1.0, 2.0)
		$AnimalSound.play()
		# Escoge una dirección aleatoria (-1, 1) o quedarse quieto
		direction = [0, -1, 1].pick_random()

		# Si se mueve, espera un poco y vuelve a quedarse quieto
		if direction != 0:
			await get_tree().create_timer(randf_range(1.0, 2.0)).timeout
			direction = 0

		# Repetir ciclo
		comportamiento_random()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Player and !sleep:
		options_container.visible = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is Player:
		options_container.visible = false

func check_is_feed():
	$OptionsContainer/btn_fed.disabled = feed

func _on_btn_fed_pressed() -> void:
	try_feed()

func light_status():
	match GlobalStats.timeLights:
		"night":
			sleep = true
			anim.play("sleep")
			velocity.x = 0
		"lateNight":
			sleep = true
			anim.play("sleep")
			velocity.x = 0

func can_feed() -> bool:
	var inv_qty = get_inventory_quantity(food)
	if inv_qty < 1:
		return false
	return true

func try_feed():
	if not can_feed():
		return
	#for cost in recipe["cost"]:
	Global.remove_item(feed_list()["type"], feed_list()["effect"], 1)
	#for i in range(recipe["output"]["quantity"]):
		#Global.add_item(recipe["output"].duplicate(true))  # deep=true
	#Global.inventory_updated.emit()
	#
	AudioManager.sound.stream = load("res://audio/sound/stardew/eat_animal.ogg")
	AudioManager.sound.play()
	feed = true
	$OptionsContainer/btn_fed.disabled = true
	days += 1
	can_drop()

	
func get_inventory_quantity(item_type: String) -> int:
	var total = 0
	for item in Global.inventory:
		if item != null and item["name"] == item_type:
			total += item["quantity"]
	return total


func feed_list():
	##LO QUE COMEN
	update_animal_by_id_feed(id, true)
	Stats.expend_energy(1)
	match animal_name:
		"BABY CHICKEN":
			return Global.spawnable_items[39]
		_:
			return Global.spawnable_items[39]

func can_drop():
	##LO QUE DROP
	if animal_name == "HEN":
		Global.spawn_item(Global.spawnable_items[6], position)
		$PopSound.play()
	if animal_name == "ROOSTER":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[10], position)
			$PopSound.play()
	if animal_name == "OLD ROOSTER":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[12], position)
			$PopSound.play()
	if animal_name == "OLD HEN":
		Global.spawn_item(Global.spawnable_items[14], position)
		$PopSound.play()
	if animal_name == "COW":
		Global.spawn_item(Global.spawnable_items[17], position)
		$PopSound.play()
	if animal_name == "BULL":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[19], position)
			$PopSound.play()
	if animal_name == "OLD COW":
		Global.spawn_item(Global.spawnable_items[21], position)
		$PopSound.play()
	if animal_name == "OLD BULL":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[23], position)
			$PopSound.play()
	if animal_name == "MALE RABBIT":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[27], position)
			$PopSound.play()
	if animal_name == "MALE SNAKE":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[32], position)
			$PopSound.play()
	if animal_name == "FEMALE SNAKE":
		Global.spawn_item(Global.spawnable_items[34], position)
		$PopSound.play()
	if animal_name == "OLD MALE SNAKE":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 10:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[36], position)
			$PopSound.play()
	if animal_name == "OLD FEMALE SNAKE":
		Global.spawn_item(Global.spawnable_items[38], position)
		$PopSound.play()
	if animal_name == "FEMALE AXOLOTE":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 80:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[42], position)
			$PopSound.play()
	if animal_name == "MALE AXOLOTE":
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 5:  # 30% de probabilidad
			Global.spawn_item(Global.spawnable_items[44], position)
			$PopSound.play()

func can_pick():
	#CUANDO LOS AGARRAS
	AudioManager.sound.stream = load("res://audio/sound/stardew/pick_sound.ogg")
	AudioManager.sound.play()
	if animal_name == "BABY CHICKEN":
		Global.add_item(Global.spawnable_items[7], false)
		update_animal_by_id_in_farm(id, false)
		#$PopSound.play()
	if animal_name == "HEN":
		Global.add_item(Global.spawnable_items[8], false)
		update_animal_by_id_in_farm(id, false)
		#$PopSound.play()
	if animal_name == "ROOSTER":
		Global.add_item(Global.spawnable_items[9], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD ROOSTER":
		Global.add_item(Global.spawnable_items[11], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD HEN":
		Global.add_item(Global.spawnable_items[13], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "BABY COW":
		Global.add_item(Global.spawnable_items[15], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "COW":
		Global.add_item(Global.spawnable_items[16], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "BULL":
		Global.add_item(Global.spawnable_items[18], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD COW":
		Global.add_item(Global.spawnable_items[20], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD BULL":
		Global.add_item(Global.spawnable_items[22], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "BABY RABBIT":
		Global.add_item(Global.spawnable_items[24], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "FEMALE RABBIT":
		Global.add_item(Global.spawnable_items[25], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "MALE RABBIT":
		Global.add_item(Global.spawnable_items[26], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD MALE RABBIT":
		Global.add_item(Global.spawnable_items[28], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD FEMALE RABBIT":
		Global.add_item(Global.spawnable_items[29], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "BABY SNAKE":
		Global.add_item(Global.spawnable_items[30], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "MALE SNAKE":
		Global.add_item(Global.spawnable_items[31], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "FEMALE SNAKE":
		Global.add_item(Global.spawnable_items[33], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD MALE SNAKE":
		Global.add_item(Global.spawnable_items[35], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "OLD FEMALE SNAKE":
		Global.add_item(Global.spawnable_items[37], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "BABY AXOLOTE":
		Global.add_item(Global.spawnable_items[40], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "FEMALE AXOLOTE":
		Global.add_item(Global.spawnable_items[41], false)
		update_animal_by_id_in_farm(id, false)
	if animal_name == "MALE AXOLOTE":
		Global.add_item(Global.spawnable_items[43], false)
		update_animal_by_id_in_farm(id, false)
		
	GlobalStats.farm_animals.erase(animal_name)

func _on_btn_pick_pressed() -> void:
	can_pick()
	queue_free()

func remove_animal(animal_name: String):
	for i in range(GlobalStats.farm_animals.size()):
		if GlobalStats.farm_animals[i]["name"] == animal_name:
			GlobalStats.farm_animals.remove_at(i)
			break

func setup(animal_data: Dictionary):
	print(animal_data, "ES LA DATA DE ANIMAL DATA")
	if animal_data:
		name = animal_data.name
		feed = animal_data.feed
		food = animal_data.food
		drop_item = animal_data.drop_item
		days = animal_data.days
		gender = animal_data.gender
		sleep = animal_data.sleep
		in_farm = animal_data.in_farm
		id = animal_data.id
		
		check_is_feed()

func update_animal_by_id_feed(id: int, new_feed_value: bool) -> void:
	for animal in GlobalStats.farm_animals:
		if animal.has("id") and animal["id"] == id:
			animal["feed"] = new_feed_value
			print(animal)
			print("ANIMALES DE GRANJA ", GlobalStats.farm_animals)
			return
	print("Animal con ID %s no encontrado." % id)

func update_animal_by_id_in_farm(id: int, new_farm_value: bool) -> void:
	for animal in GlobalStats.farm_animals:
		if animal.has("id") and animal["id"] == id:
			animal["in_farm"] = new_farm_value
			print("ACTUALIZO YA NO ESTA EN LA GRANJA, ", GlobalStats.farm_animals)
			return
	print("Animal con ID %s no encontrado." % id)
