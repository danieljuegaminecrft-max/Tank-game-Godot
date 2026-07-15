# Autoload global - Variables y datos compartidos
extends Node

# Datos de tanques
var tank_data: Array[Dictionary] = []
var selected_tank: int = 0
var player_team: String = "blue"
var enemy_team: String = "red"

# Configuración
var music_enabled: bool = true
var sfx_enabled: bool = true
var theme_name: String = "dark"
var difficulty: String = "normal"  # easy, normal, hard

# Estado del juego
var current_scene: String = "main"
var game_running: bool = false

func _ready() -> void:
	load_tank_data()

# Cargar datos de tanques
func load_tank_data() -> void:
	tank_data = [
		{
			"name": "Recluta",
			"category": "Base",
			"color": Color(0.231, 0.49, 0.902),
			"hp": 100.0,
			"speed": 8.5,
			"damage": 25.0,
			"rps": 3.0,
			"radius": 1.5,
			"scale": 1.0,
			"barrels": 1,
			"trait": "",
			"description": "Balanceado y normal.",
			"layout": "circle"
		},
		{
			"name": "Artillero",
			"category": "Poder",
			"color": Color(0.902, 0.231, 0.231),
			"hp": 80.0,
			"speed": 6.0,
			"damage": 50.0,
			"rps": 1.5,
			"radius": 1.8,
			"scale": 1.2,
			"barrels": 1,
			"trait": "",
			"description": "Cañones potentes, lento.",
			"layout": "circle"
		},
		{
			"name": "Escorpión",
			"category": "Velocidad",
			"color": Color(0.902, 0.902, 0.231),
			"hp": 60.0,
			"speed": 12.0,
			"damage": 15.0,
			"rps": 5.0,
			"radius": 1.0,
			"scale": 0.8,
			"barrels": 1,
			"trait": "",
			"description": "Rápido y ágil.",
			"layout": "circle"
		},
		{
			"name": "Centinela",
			"category": "Defensa",
			"color": Color(0.231, 0.902, 0.231),
			"hp": 150.0,
			"speed": 5.0,
			"damage": 20.0,
			"rps": 2.5,
			"radius": 2.0,
			"scale": 1.3,
			"barrels": 1,
			"trait": "shield",
			"description": "Tanque resistente con escudo.",
			"layout": "circle"
		},
		{
			"name": "Trípode",
			"category": "Especial",
			"color": Color(0.702, 0.231, 0.902),
			"hp": 90.0,
			"speed": 7.0,
			"damage": 20.0,
			"rps": 4.0,
			"radius": 1.5,
			"scale": 1.0,
			"barrels": 3,
			"trait": "",
			"description": "Tres cañones simultáneamente.",
			"layout": "cone"
		}
	]

func get_tank_by_index(index: int) -> Dictionary:
	if index >= 0 and index < tank_data.size():
		return tank_data[index].duplicate(true)
	return tank_data[0].duplicate(true)

func save_game_settings() -> void:
	var config = ConfigFile.new()
	config.set_value("audio", "music_enabled", music_enabled)
	config.set_value("audio", "sfx_enabled", sfx_enabled)
	config.set_value("graphics", "theme", theme_name)
	config.set_value("game", "difficulty", difficulty)
	config.save("user://tank_arena_settings.cfg")

func load_game_settings() -> void:
	var config = ConfigFile.new()
	var error = config.load("user://tank_arena_settings.cfg")
	if error == OK:
		music_enabled = config.get_value("audio", "music_enabled", true)
		sfx_enabled = config.get_value("audio", "sfx_enabled", true)
		theme_name = config.get_value("graphics", "theme", "dark")
		difficulty = config.get_value("game", "difficulty", "normal")
