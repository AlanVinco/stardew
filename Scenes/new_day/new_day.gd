extends Control


@onready var lbl_day: Label = $lbl_day


func _ready() -> void:
	#hace queue free del nodo visual 
	TimeManager.pause_time()
	AudioManager.start_song("NEW DAY")
	GlobalStats.day += 1
	lbl_day.text = tr("text_day") +" "+ str(GlobalStats.day)

	#lbl_day.text = "text_day%d" % GlobalStats.day


func _on_btn_nex_pressed() -> void:
	Stats.energy = Stats.MAX_ENERGY
	Stats.life = Stats.MAX_LIFE
	Stats.mana = 100
	Stats.item_selected = ""
	Stats.item_name_selected = ""
	Global.mystery_box = true
	
	TimeManager.reset_day()
	#TimeManager.grow_all_plants()
	await check_crecer_planta()
	await check_animales_crecen()
	await check_crecer_arbol()
	GlobalStats.change_scene_async("res://Scenes/map/house_player.tscn")

func check_crecer_planta():
	for key in FarmManager.fields_data.keys():
		var field = FarmManager.fields_data[key]

		if field.has("has_seed") and field["has_seed"]:
			if field.get("ground_state", "") == "mojada":
				field["plant_stage"] += 1
				print("CRECIO LA PLANTA!")
			
			field["ground_state"] = "arada"

			# Vuelve a guardar los cambios en el diccionario
			FarmManager.fields_data[key] = field
		else:
			field["ground_state"] = ""


func check_animales_crecen():
	var has_rooster = false
	var has_hen = false
	var has_bull = false
	var has_cow = false
	var has_male_rabbit = false
	var has_female_rabbit = false
	var has_female_snake = false
	var has_male_snake = false
	var has_female_axolote = false
	var has_male_axolote = false
	
	#cuantass parejas hay
	var male_rabbit_count = 0
	var female_rabbit_count = 0
	var male_chicken_count = 0
	var female_chicken_count = 0
	var male_cow_count = 0
	var female_cow_count = 0
	var male_snake_count = 0
	var female_snake_count = 0
	var male_axolote_count = 0
	var female_axolote_count = 0
	#var male_

	# Primero revisamos si hay al menos un gallo y una gallina
	for animal in GlobalStats.farm_animals:
		if animal["in_farm"]:
			if animal["name"] == "ROOSTER":
				has_rooster = true
				male_chicken_count += 1
			elif animal["name"] == "HEN":
				has_hen = true
				female_chicken_count += 1
			elif animal["name"] == "COW":
				has_cow = true
				female_cow_count +=1
			elif animal["name"] == "BULL":
				has_bull = true
				male_cow_count +=1
			elif animal["name"] == "FEMALE RABBIT":
				has_female_rabbit = true
				female_rabbit_count += 1
			elif animal["name"] == "MALE RABBIT":
				has_male_rabbit = true
				male_rabbit_count += 1
			elif animal["name"] == "MALE SNAKE":
				has_male_snake = true
				male_snake_count += 1
			elif animal["name"] == "FEMALE SNAKE":
				has_female_snake = true
				female_snake_count += 1
			elif animal["name"] == "FEMALE AXOLOTE":
				has_female_axolote = true
				female_axolote_count += 1
			elif animal["name"] == "MALE AXOLOTE":
				has_male_axolote = true
				male_axolote_count += 1

	# Ahora revisamos los animales uno por uno para hacerlos crecer
	
	for i in GlobalStats.farm_animals.size():
		var animal = GlobalStats.farm_animals[i]

		if animal["in_farm"] and animal["name"] == "BABY CHICKEN":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 10:
					if animal["gender"] == "FEMALE":
						animal["name"] = "HEN"
					elif animal["gender"] == "MALE":
						animal["name"] = "ROOSTER"
					print("¡El animal ha crecido a: ", animal["name"], "!")
					
		#SI CRECIO LA GALLINA O EL HEN, ENTONCES SE CONVIERTEN EN VIEJOS
		if animal["in_farm"] and animal["name"] == "HEN":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 30:
					animal["name"] = "OLD HEN"
		if animal["in_farm"] and animal["name"] == "ROOSTER":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 30:
					animal["name"] = "OLD ROOSTER"
					#vacaS
		if animal["in_farm"] and animal["name"] == "BABY COW":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 18:
					if animal["gender"] == "FEMALE":
						animal["name"] = "COW"
					elif animal["gender"] == "MALE":
						animal["name"] = "BULL"
					print("¡El animal ha crecido a: ", animal["name"], "!")
		if animal["in_farm"] and animal["name"] == "COW":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 30:
					animal["name"] = "OLD COW"
		if animal["in_farm"] and animal["name"] == "BULL":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 30:
					animal["name"] = "OLD BULL"
		
		if animal["in_farm"] and animal["name"] == "BABY RABBIT":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 12:
					if animal["gender"] == "FEMALE":
						animal["name"] = "FEMALE RABBIT"
					elif animal["gender"] == "MALE":
						animal["name"] = "MALE RABBIT"
					print("¡El animal ha crecido a: ", animal["name"], "!")
		if animal["in_farm"] and animal["name"] == "MALE RABBIT":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 25:
					animal["name"] = "OLD MALE RABBIT"
		if animal["in_farm"] and animal["name"] == "FEMALE RABBIT":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 25:
					animal["name"] = "OLD FEMALE RABBIT"

		animal["feed"] = false
		GlobalStats.farm_animals[i] = animal
		
		if animal["in_farm"] and animal["name"] == "BABY SNAKE":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 15:
					if animal["gender"] == "FEMALE":
						animal["name"] = "FEMALE SNAKE"
					elif animal["gender"] == "MALE":
						animal["name"] = "MALE SNAKE"
					print("¡El animal ha crecido a: ", animal["name"], "!")
		if animal["in_farm"] and animal["name"] == "FEMALE SNAKE":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 40:
					animal["name"] = "OLD FEMALE SNAKE"
		if animal["in_farm"] and animal["name"] == "MALE SNAKE":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 40:
					animal["name"] = "OLD MALE SNAKE"
		if animal["in_farm"] and animal["name"] == "BABY AXOLOTE":
			if animal["feed"]:
				animal["days"] += 1

				if animal["days"] >= 30:
					if animal["gender"] == "FEMALE":
						animal["name"] = "FEMALE AXOLOTE"
					elif animal["gender"] == "MALE":
						animal["name"] = "MALE AXOLOTE"
					print("¡El animal ha crecido a: ", animal["name"], "!")

	var chicken_pair_count = min(male_chicken_count, female_chicken_count)
	# Si hay al menos un gallo y una gallina, chance de que nazca un nuevo BABY CHICKEN
	for i in chicken_pair_count:
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 30:  # 30% de probabilidad
			var new_chicken = {
				"name": "BABY CHICKEN",
				"feed": false,
				"food": "ANIMAL FOOD",
				"drop_item": "",
				"days": 0,
				"gender": "FEMALE",
				"sleep": false,
				"in_farm": true,
				"id": get_next_animal_id()
			}
			var gender = randi_range(0, 1)
			if gender == 0:
				new_chicken.gender = "MALE"
			else:
				new_chicken.gender = "FEMALE"
			GlobalStats.farm_animals.append(new_chicken)
			print("¡Ha nacido un nuevo pollito!")
	
	var cow_pair_count = min(male_cow_count, female_cow_count)
	for i in cow_pair_count:
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 20:  # 30% de probabilidad
			var new_chicken = {
				"name": "BABY COW",
				"feed": false,
				"food": "ANIMAL FOOD",
				"drop_item": "",
				"days": 0,
				"gender": "FEMALE",
				"sleep": false,
				"in_farm": true,
				"id": get_next_animal_id()
			}
			var gender = randi_range(0, 1)
			if gender == 0:
				new_chicken.gender = "MALE"
			else:
				new_chicken.gender = "FEMALE"
			GlobalStats.farm_animals.append(new_chicken)
			print("¡Ha nacido un nuevo pollito!")
	
	var rabbit_pair_count = min(male_rabbit_count, female_rabbit_count)

	for i in rabbit_pair_count:
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 90:  # 30% de probabilidad
			var new_chicken = {
				"name": "BABY RABBIT",
				"feed": false,
				"food": "ANIMAL FOOD",
				"drop_item": "",
				"days": 0,
				"gender": "FEMALE",
				"sleep": false,
				"in_farm": true,
				"id": get_next_animal_id()
			}
			var gender = randi_range(0, 1)
			if gender == 0:
				new_chicken.gender = "MALE"
			else:
				new_chicken.gender = "FEMALE"
			GlobalStats.farm_animals.append(new_chicken)
			print("¡Ha nacido un nuevo pollito!")
	
	var snake_pair_count = min(male_snake_count, female_snake_count)
	for i in snake_pair_count:
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 20:  # 30% de probabilidad
			var new_chicken = {
				"name": "BABY SNAKE",
				"feed": false,
				"food": "ANIMAL FOOD",
				"drop_item": "",
				"days": 0,
				"gender": "FEMALE",
				"sleep": false,
				"in_farm": true,
				"id": get_next_animal_id()
			}
			var gender = randi_range(0, 1)
			if gender == 0:
				new_chicken.gender = "MALE"
			else:
				new_chicken.gender = "FEMALE"
			GlobalStats.farm_animals.append(new_chicken)
			print("¡Ha nacido un nuevo pollito!")
			
	var axolote_pair_count = min(male_axolote_count, female_axolote_count)
	for i in axolote_pair_count:
		var chance = randi() % 100  # Número entre 0 y 99
		if chance < 5:  # 30% de probabilidad
			var new_chicken = {
				"name": "BABY AXOLOTE",
				"feed": false,
				"food": "ANIMAL FOOD",
				"drop_item": "",
				"days": 0,
				"gender": "FEMALE",
				"sleep": false,
				"in_farm": true,
				"id": get_next_animal_id()
			}
			var gender = randi_range(0, 1)
			if gender == 0:
				new_chicken.gender = "MALE"
			else:
				new_chicken.gender = "FEMALE"
			GlobalStats.farm_animals.append(new_chicken)
			print("¡Ha nacido un nuevo pollito!")

func get_next_animal_id():
	var max_id = 0
	for animal in GlobalStats.farm_animals:
		max_id = max(max_id, animal.get("id", 0))
	return max_id + 1

func check_crecer_arbol():
	for key in ObjectsManager.fields_data.keys():
		var field = ObjectsManager.fields_data[key]

		if field["object_name"]== "tree":
			if field["days"] <=4:
				field["days"] += 1
			# Vuelve a guardar los cambios en el diccionario
				ObjectsManager.fields_data[key] = field
			else:
				ObjectsManager.fields_data.erase(key)  # ✅ Aquí borras el dato
			
