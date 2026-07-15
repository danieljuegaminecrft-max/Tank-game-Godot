# Controlador de configuración
extends Control

func _ready() -> void:
	# Cargar configuración
	Global.load_game_settings()
	
	# Conectar señales
	$Panel/MarginContainer/VBoxContainer/MusicCheckBox.toggled.connect(_on_music_toggled)
	$Panel/MarginContainer/VBoxContainer/SFXCheckBox.toggled.connect(_on_sfx_toggled)
	$Panel/MarginContainer/VBoxContainer/ThemeOptionButton.item_selected.connect(_on_theme_changed)
	$Panel/MarginContainer/VBoxContainer/DifficultyOptionButton.item_selected.connect(_on_difficulty_changed)
	$Panel/MarginContainer/VBoxContainer/BackButton.pressed.connect(_on_back_pressed)
	
	# Establecer valores actuales
	$Panel/MarginContainer/VBoxContainer/MusicCheckBox.button_pressed = Global.music_enabled
	$Panel/MarginContainer/VBoxContainer/SFXCheckBox.button_pressed = Global.sfx_enabled
	$Panel/MarginContainer/VBoxContainer/ThemeOptionButton.selected = 0 if Global.theme_name == "dark" else (1 if Global.theme_name == "light" else 2)
	$Panel/MarginContainer/VBoxContainer/DifficultyOptionButton.selected = 0 if Global.difficulty == "easy" else (1 if Global.difficulty == "normal" else 2)

func _on_music_toggled(toggled_on: bool) -> void:
	Global.music_enabled = toggled_on

func _on_sfx_toggled(toggled_on: bool) -> void:
	Global.sfx_enabled = toggled_on

func _on_theme_changed(index: int) -> void:
	var themes = ["dark", "light", "custom"]
	Global.theme_name = themes[index]

func _on_difficulty_changed(index: int) -> void:
	var difficulties = ["easy", "normal", "hard"]
	Global.difficulty = difficulties[index]

func _on_back_pressed() -> void:
	Global.save_game_settings()
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")
