extends Node

signal time_updated(formatted_time: String, hour: int, minute: int)
signal day_started
signal day_ended
signal hour_pass(formatted_time: String, hour: int, minute: int)

var hour: int = 6
var minute: int = 0
var day_duration: float = 1200.0 # 20 minutos reales
var time_accumulator := 0.0

var is_paused: bool = false
var _has_emitted_start := false
var _has_emitted_end := false
var _last_printed_hour := -1
var formatted_time
# 🔹 Primero: función para formatear la hora
func _format_time(h: int, m: int) -> String:
	var period = "AM"
	var display_hour = h

	if h >= 12:
		period = "PM"
		# Si es PM, dejamos la hora en formato 24h
		display_hour = h
	else:
		# AM se mantiene como estaba (12, 01, 02, etc.)
		if h == 0:
			display_hour = 12

	return "%02d:%02d %s" % [display_hour, m, period]


# 🔁 Segundo: actualizar el tiempo en _process
func _process(delta):
	if is_paused:
		return

	var minutes_per_second = 1440.0 / day_duration
	var time_passed = delta * minutes_per_second
	time_accumulator += time_passed

	while time_accumulator >= 1.0:
		time_accumulator -= 1.0
		minute += 1

		if minute >= 60:
			minute = 0
			hour += 1
			if hour >= 24:
				hour = 0

		formatted_time = _format_time(hour, minute)
		emit_signal("time_updated", formatted_time, hour, minute)
		update_npc_data()
		#grow_all_plants()

		if minute == 0 and hour != _last_printed_hour:
			_last_printed_hour = hour
			print("🕒 Hora del juego:", formatted_time)
			emit_signal("hour_pass", formatted_time, hour, minute)
			
			##cambiar tiempo
			if formatted_time == "12:00 PM":
				GlobalStats.timeLights = "afternoon"
			elif formatted_time == "19:00 PM":
				GlobalStats.timeLights = "night"
			elif formatted_time == "01:00 AM":
				GlobalStats.timeLights = "lateNight"

		if hour == 6 and minute == 0 and not _has_emitted_start:
			_has_emitted_start = true
			_has_emitted_end = false
			print("📅 Día iniciado")
			emit_signal("day_started")

		elif hour == 2 and minute == 0 and not _has_emitted_end:
			_has_emitted_end = true
			_has_emitted_start = false
			print("🌙 Día terminado")
			emit_signal("day_ended")
			pause_time()
			GlobalStats.change_scene_async("res://Scenes/new_day/new_day.tscn")
			set_process(false)
				

# 🔹 Pausar el tiempo
func pause_time():
	is_paused = true
	print("⏸️ Tiempo pausado")

# 🔹 Reanudar el tiempo
func resume_time():
	is_paused = false
	print("▶️ Tiempo reanudado")

# 🔄 Reiniciar el día y reanudar automáticamente
func reset_day():
	set_process(true)
	#grow_all_plants()
	GlobalStats.timeLights = "day"
	hour = 6
	minute = 0
	time_accumulator = 0.0
	_last_printed_hour = -1
	_has_emitted_start = false
	_has_emitted_end = false
	is_paused = false # 🟢 Reanuda el tiempo automáticamente
	print("🔁 Día reiniciado y tiempo reanudado")
	var formatted_time = _format_time(hour, minute)
	emit_signal("time_updated", formatted_time, hour, minute)

##aumentar dia de crecimiento
func grow_all_plants():
	for plant_node in get_tree().get_nodes_in_group("plants"):
		if plant_node.has_method("advance_growth"):
			plant_node.advance_growth()

#girls
const girl1 = preload("res://Scenes/Girls/girl_1.tscn")
const girl2 = preload("res://Scenes/Girls/girl_2.tscn")
const girl3 = preload("res://Scenes/Girls/girl_3.tscn")
const girl4 = preload("res://Scenes/Girls/girl_4.tscn")
const girl5 = preload("res://Scenes/Girls/girl_5.tscn")

func update_npc_data():
	if Global.player_node:
		var map = Global.player_node.get_parent()
		var mapname = Global.player_node.get_parent().mapname
		#print(mapname)
		girl("npc_havany", "Girl1", mapname, map, girl1)
		girl("npc_Irla", "Girl2", mapname, map, girl2)
		girl("npc_Chizu", "Girl3", mapname, map, girl3)
		girl("npc_Stelyra", "Girl4", mapname, map, girl4)
		girl("npc_Otziri", "Girl5", mapname, map, girl5)


func girl(npc_name, nodeName, mapname, map, scene):
	##REVISAR QUE DEBERIA ESTAR HACIENDO
	var npc_horarios = NpcManager.all_npc_horarios[npc_name]
	if !npc_horarios.has(hour):
		##no tiene nada que hacer el npc FIN
		return true
	else:
		##SI TIENE ALGO QUE HACER
		##REVISAR SI LA HORA DE LA ACTIVIDAD TIENE QUE VER CON EL MAPA DEL PLAYER
		##mapName mapa actual
		if mapname == npc_horarios[hour].mapName:
			#print("SI ES ESTE MAPA")
			if minute < npc_horarios[hour].arrive_in_minutes:
				## si todavia no llega al punto para cambiar de mapa
					##buscar nodo para ver si existe o no
					var girl_node = get_tree().root.find_child(nodeName, true, false)
					if girl_node:
						#Ya existe hacerla mover 
						if girl_node.position != npc_horarios[hour].position:
							#mover si ya existe hacia el punto que indique
							girl_node.move_to_target(npc_horarios[hour].position)
						#print("Encontrada:", girl_node.name, "en ruta", girl_node.get_path())
						#print("ya existe no hace falta spawn")
					else:
						##spawn y moverla hacia la posicion
						var girl_scene = scene.instantiate()
						girl_scene.position = npc_horarios[hour].start_position
						map.add_child(girl_scene)
						girl_scene.move_to_target(npc_horarios[hour].position)
					#print(girl_node, "este es el nodo")
					
					
		else:
			#si existe en el mapa pero deberia estar en otro lado la ocultamos.
			var girl_node = get_tree().root.find_child(nodeName, true, false)
			if girl_node:
				girl_node.visible = false
			#print("NO ES ESTE MAPA")
			##HACER OTRAS ACCIONES
		#if mapname == npc_horarios
	
