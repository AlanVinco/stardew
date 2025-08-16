# NpcManager.gd (autoload)
extends Node


##TODOS LOS HORARIOS a donde tiene que ir 
var all_npc_horarios = {
	"npc_havany":{
	6: { "scene": "res://Scenes/map/house_4.tscn", "position": Vector2(402, 436), "start_position":Vector2(402, 436),  "mapName": "HOUSE4", "arrive_in_minutes": 60 },
	7: { "scene": "res://Scenes/map/house_4.tscn", "position": Vector2(402, 436), "start_position":Vector2(402, 436),  "mapName": "HOUSE4", "arrive_in_minutes": 60 },
	8: { "scene": "res://Scenes/map/house_4.tscn", "position": Vector2(402, 436), "start_position":Vector2(402, 436),  "mapName": "HOUSE4", "arrive_in_minutes": 60 },
	9: { "scene": "res://Scenes/map/house_4.tscn", "position": Vector2(324, 542), "start_position":Vector2(402, 436),  "mapName": "HOUSE4", "arrive_in_minutes": 50 },
	10: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(579, 309), "start_position":Vector2(868, 196),  "mapName": "CITY", "arrive_in_minutes": 60 },
	11: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(579, 309), "start_position":Vector2(579, 309),  "mapName": "CITY", "arrive_in_minutes": 60 },
	12: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(36, 57), "start_position":Vector2(579, 309),  "mapName": "CITY", "arrive_in_minutes": 30 },
	13: { "scene": "res://Scenes/Main.tscn", "position": Vector2(672, 329), "start_position":Vector2(1113, 45),  "mapName": "FARM", "arrive_in_minutes": 60 },
	14: { "scene": "res://Scenes/Main.tscn", "position": Vector2(29, 33), "start_position":Vector2(672, 329),  "mapName": "FARM", "arrive_in_minutes": 60 },
	15: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(674, 143), "start_position":Vector2(1129, 34),  "mapName": "PLAZA", "arrive_in_minutes": 30 },
	16: { "scene": "res://Scenes/map/market.tscn", "position": Vector2(477, 339), "start_position":Vector2(544, 397),  "mapName": "MARKET", "arrive_in_minutes": 60 },
	17: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(31,61), "start_position":Vector2(674, 143),  "mapName": "PLAZA", "arrive_in_minutes": 30 },
	18: { "scene": "res://Scenes/map/park.tscn", "position": Vector2(741,240), "start_position":Vector2(1129, 34),  "mapName": "PARK", "arrive_in_minutes": 60 },
	19: { "scene": "res://Scenes/map/park.tscn", "position": Vector2(1129,34), "start_position":Vector2(741,240),  "mapName": "PARK", "arrive_in_minutes": 60 },
	20: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(1129, 34), "start_position":Vector2(31, 61),  "mapName": "PLAZA", "arrive_in_minutes": 30 },
	21: { "scene": "res://Scenes/Main.tscn", "position": Vector2(1113, 45), "start_position":Vector2(29, 33),  "mapName": "FARM", "arrive_in_minutes": 30 },
	22: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(579, 309), "start_position":Vector2(36, 57),  "mapName": "CITY", "arrive_in_minutes": 60 },
	23: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(868, 196), "start_position":Vector2(579, 309),  "mapName": "CITY", "arrive_in_minutes": 30 },

	#30: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(36, 57), "start_position":Vector2(966, 568),  "mapName": "CITY", "arrive_in_minutes": 30 },
	#40: { "scene": "res://Scenes/Main.tscn", "position": Vector2(29, 33), "start_position":Vector2(1113, 45),  "mapName": "FARM", "arrive_in_minutes": 30 },

	},
	"npc_Irla":{
	6: { "scene": "res://Scenes/map/house_2.tscn", "position": Vector2(634, 286), "start_position":Vector2(634, 286),  "mapName": "HOUSE2", "arrive_in_minutes": 60 },
	7: { "scene": "res://Scenes/map/house_2.tscn", "position": Vector2(634, 286), "start_position":Vector2(634, 286),  "mapName": "HOUSE2", "arrive_in_minutes": 60 },
	8: { "scene": "res://Scenes/map/house_2.tscn", "position": Vector2(634, 286), "start_position":Vector2(634, 286),  "mapName": "HOUSE2", "arrive_in_minutes": 60 },
	9: { "scene": "res://Scenes/map/house_2.tscn", "position": Vector2(544, 397), "start_position":Vector2(634, 286),  "mapName": "HOUSE2", "arrive_in_minutes": 30 },
	10: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(649, 228), "start_position":Vector2(449, 175),  "mapName": "CITY", "arrive_in_minutes": 60 },
	11: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(649, 228), "start_position":Vector2(649, 228),  "mapName": "CITY", "arrive_in_minutes": 60 },
	12: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(236, 13), "start_position":Vector2(649, 228),  "mapName": "CITY", "arrive_in_minutes": 60 },
	13: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(150, 346), "start_position":Vector2(32, 623),  "mapName": "RIO", "arrive_in_minutes": 60 },
	14: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(150, 346), "start_position":Vector2(150, 346),  "mapName": "RIO", "arrive_in_minutes": 60 },
	15: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(32, 623), "start_position":Vector2(150, 346),  "mapName": "RIO", "arrive_in_minutes": 60 },
	16: { "scene": "res://Scenes/Main.tscn", "position": Vector2(452, 263), "start_position":Vector2(1113, 45),  "mapName": "FARM", "arrive_in_minutes": 60 },
	17: { "scene": "res://Scenes/Main.tscn", "position": Vector2(452, 263), "start_position":Vector2(452, 263),  "mapName": "FARM", "arrive_in_minutes": 60 },
	18: { "scene": "res://Scenes/Main.tscn", "position": Vector2(29, 33), "start_position":Vector2(452, 263),  "mapName": "FARM", "arrive_in_minutes": 60 },
	19: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(712, 432), "start_position":Vector2(1129, 34),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	20: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(712, 432), "start_position":Vector2(712, 432),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	21: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(712, 432), "start_position":Vector2(712, 432),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	22: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(1129, 34), "start_position":Vector2(712, 432),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	23: { "scene": "res://Scenes/Main.tscn", "position": Vector2(1113,45), "start_position":Vector2(29, 33),  "mapName": "FARM", "arrive_in_minutes": 60 },
	},
	
	"npc_Chizu":{
	6: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(32, 57), "start_position":Vector2(245, 586),  "mapName": "CITY", "arrive_in_minutes": 60 },
	7: { "scene": "res://Scenes/Main.tscn", "position": Vector2(29,33), "start_position":Vector2(1113, 45),  "mapName": "FARM", "arrive_in_minutes": 60 },
	8: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(674, 143), "start_position":Vector2(1129, 34),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	18: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(1129, 34), "start_position":Vector2(674, 143),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	19: { "scene": "res://Scenes/Main.tscn", "position": Vector2(976, 442), "start_position":Vector2(29, 33),  "mapName": "FARM", "arrive_in_minutes": 60 },
	20: { "scene": "res://Scenes/Main.tscn", "position": Vector2(1113, 45), "start_position":Vector2(976, 442),  "mapName": "FARM", "arrive_in_minutes": 60 },
	21: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(660, 120), "start_position":Vector2(32, 623),  "mapName": "RIO", "arrive_in_minutes": 60 },
	22: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(660, 120), "start_position":Vector2(660, 120),  "mapName": "RIO", "arrive_in_minutes": 60 },
	23: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(32, 623), "start_position":Vector2(660, 120),  "mapName": "RIO", "arrive_in_minutes": 60 },
	1: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(245, 586), "start_position":Vector2(236, 13),  "mapName": "CITY", "arrive_in_minutes": 60 },

	},
	"npc_Stelyra":{
	6: { "scene": "res://Scenes/Main.tscn", "position": Vector2(211,467), "start_position":Vector2(1113, 45),  "mapName": "FARM", "arrive_in_minutes": 60 },
	7: { "scene": "res://Scenes/Main.tscn", "position": Vector2(29,33), "start_position":Vector2(211,467),  "mapName": "FARM", "arrive_in_minutes": 60 },
	8: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(297, 383), "start_position":Vector2(1129, 34),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	20: { "scene": "res://Scenes/map/plaza.tscn", "position": Vector2(1129, 34), "start_position":Vector2(297, 383),  "mapName": "PLAZA", "arrive_in_minutes": 60 },
	21: { "scene": "res://Scenes/Main.tscn", "position": Vector2(1129, 34), "start_position":Vector2(29, 33),  "mapName": "FARM", "arrive_in_minutes": 60 },
	22: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(966, 531), "start_position":Vector2(36, 57),  "mapName": "CITY", "arrive_in_minutes": 60 },
	},
	
	"npc_Otziri":{
	6: { "scene": "res://Scenes/map/house_5.tscn", "position": Vector2(413,446), "start_position":Vector2(413,446),  "mapName": "HOUSE5", "arrive_in_minutes": 60 },
	7: { "scene": "res://Scenes/map/house_5.tscn", "position": Vector2(549,635), "start_position":Vector2(413,446),  "mapName": "HOUSE5", "arrive_in_minutes": 60 },
	8: { "scene": "res://Scenes/maps/tile_city.tscn", "position": Vector2(236, 13), "start_position":Vector2(586, 551),  "mapName": "CITY", "arrive_in_minutes": 60 },
	9: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(657, 26), "start_position":Vector2(32, 623),  "mapName": "RIO", "arrive_in_minutes": 60 },
	10: { "scene": "res://Scenes/maps/forest_map.tscn", "position": Vector2(555, 389), "start_position":Vector2(514, 630),  "mapName": "FOREST", "arrive_in_minutes": 60 },
	11: { "scene": "res://Scenes/maps/forest_map.tscn", "position": Vector2(555, 389), "start_position":Vector2(555, 389),  "mapName": "FOREST", "arrive_in_minutes": 60 },
	12: { "scene": "res://Scenes/maps/forest_map.tscn", "position": Vector2(555, 389), "start_position":Vector2(555, 389),  "mapName": "FOREST", "arrive_in_minutes": 60 },
	13: { "scene": "res://Scenes/maps/forest_map.tscn", "position": Vector2(555, 389), "start_position":Vector2(555, 389),  "mapName": "FOREST", "arrive_in_minutes": 60 },
	14: { "scene": "res://Scenes/maps/forest_map.tscn", "position": Vector2(592, 48), "start_position":Vector2(555, 389),  "mapName": "FOREST", "arrive_in_minutes": 60 },
	15: { "scene": "res://Scenes/map/cueva.tscn", "position": Vector2(476, 365), "start_position":Vector2(1112, 62),  "mapName": "CUEVA1", "arrive_in_minutes": 60 },
	16: { "scene": "res://Scenes/map/cueva.tscn", "position": Vector2(476, 365), "start_position":Vector2(476, 365),  "mapName": "CUEVA1", "arrive_in_minutes": 60 },
	18: { "scene": "res://Scenes/map/cueva.tscn", "position": Vector2(1112, 62), "start_position":Vector2(476, 365),  "mapName": "CUEVA1", "arrive_in_minutes": 60 },
	19: { "scene": "res://Scenes/maps/forest_map.tscn", "position": Vector2(514, 630), "start_position":Vector2(592, 48),  "mapName": "FOREST", "arrive_in_minutes": 60 },
	20: { "scene": "res://Scenes/maps/rio_map.tscn", "position": Vector2(32, 623), "start_position":Vector2(657, 26),  "mapName": "RIO", "arrive_in_minutes": 60 },
	21: { "scene": "res://Scenes/Main.tscn", "position": Vector2(769,372), "start_position":Vector2(1113, 45),  "mapName": "FARM", "arrive_in_minutes": 60 },
	22: { "scene": "res://Scenes/Main.tscn", "position": Vector2(769,372), "start_position":Vector2(769,372),  "mapName": "FARM", "arrive_in_minutes": 60 },
	23: { "scene": "res://Scenes/Main.tscn", "position": Vector2(1113,45), "start_position":Vector2(769,372),  "mapName": "FARM", "arrive_in_minutes": 60 },

	}
}

##LA INFORMACION inicial de cada mapa donde spawn si existe o no tambien se tiene que poner arriba
var npc_states = {
	"npc_havany": {
		"scene": "res://Scenes/maps/tile_city.tscn",
		"position": Vector2(966, 568),
		"exist": false,
	},
}

#al iniciar el dia volver a crear estos 

func get_npc_data(name):
	return npc_states.get(name, null)

func update_npc_data(name, scene_path, position, exist):
	#actualizo la informacion para decirle donde tiene que estar. para que el mapa lo tome y sepa como actuar
	npc_states[name] = {
		"scene": scene_path,
		"position": position,
		"exist": position,
	}
