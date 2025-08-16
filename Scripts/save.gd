extends Node

var save_data
const SAVE_FILE = "user://memorycard.json"  # Cambiado de res:// a user://

func guardar_progreso():
	var save_data = {
		"stats": {
			"mundo": GlobalStats.mundo,
			"userName": GlobalStats.userName,
			"day": GlobalStats.day,
			"viewers": GlobalStats.viewers,
			"next_chapter": GlobalStats.next_chapter,
			"unlockedScenes": GlobalStats.unlocked_scenes,
			"unlocked_visual_novel": GlobalStats.unlocked_visual_novel,
			"termino": GlobalStats.TERMINO,
		},
	}
	var file = FileAccess.open(SAVE_FILE, FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(save_data, "\t"))
		file.close()
		print("Progreso guardado en:", SAVE_FILE)
	else:
		print("No se pudo guardar el archivo.")

func cargar_progreso():
	if FileAccess.file_exists(SAVE_FILE):
		var file = FileAccess.open(SAVE_FILE, FileAccess.READ)
		if file:
			var content = file.get_as_text()
			file.close()

			save_data = JSON.parse_string(content)
			if save_data:
				GlobalStats.userName = save_data["stats"].get("userName", "")
				GlobalStats.day = save_data["stats"].get("day", 0)
				GlobalStats.viewers = save_data["stats"].get("viewers", 0)
				GlobalStats.next_chapter = save_data["stats"].get("next_chapter", "")
				GlobalStats.unlocked_scenes = save_data["stats"].get("unlockedScenes", [])
				GlobalStats.unlocked_visual_novel = save_data["stats"].get("unlocked_visual_novel", [])
				GlobalStats.mundo = save_data["stats"].get("mundo", "NIVEL 1")
				GlobalStats.TERMINO = save_data["stats"].get("termino", false)
			else:
				print("Error al parsear JSON.")
	else:
		print("Archivo de guardado no existe.")

func borrar_progreso():
	if FileAccess.file_exists(SAVE_FILE):
		DirAccess.remove_absolute(SAVE_FILE)
		print("Progreso eliminado.")
	else:
		print("No hay archivo para borrar.")
