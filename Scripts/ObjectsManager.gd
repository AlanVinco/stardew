extends Node

# Diccionario que almacena la información de TODAS las parcelas del mapa actual
var fields_data: Dictionary = {}

# Formato: fields_data[position_key] = {
#     "ground_state": "mojada",
#     "has_seed": true,
#     "plant_name": "CORN SEED",
#     "plant_stage": 2
# }

# Transforma Vector2 a string para usar como clave
func pos_to_key(pos: Vector2) -> String:
	return str(int(pos.x)) + "," + str(int(pos.y))

# Guardar o actualizar una parcela
func save_field(pos: Vector2, data: Dictionary) -> void:
	fields_data[pos_to_key(pos)] = data

# Leer el estado de una parcela (si existe)
func get_field(pos: Vector2) -> Dictionary:
	var key = pos_to_key(pos)
	return fields_data.get(key, {})

# Limpiar todo (ej. al iniciar un nuevo juego)
func reset():
	fields_data.clear()

# Elimina la parcela de la memoria
func delete_field(pos: Vector2) -> void:
	var key = pos_to_key(pos)
	if fields_data.has(key):
		fields_data.erase(key)
