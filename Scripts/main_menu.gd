# Controlador del menú principal
extends Control

func _ready() -> void:
	$Panel/MarginContainer/VBoxContainer/PlayButton.pressed.connect(_on_play_pressed)
	$Panel/MarginContainer/VBoxContainer/GarageButton.pressed.connect(_on_garage_pressed)
	$Panel/MarginContainer/VBoxContainer/SettingsButton.pressed.connect(_on_settings_pressed)
	$Panel/MarginContainer/VBoxContainer/QuitButton.pressed.connect(_on_quit_pressed)

func _on_play_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Game.tscn")

func _on_garage_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Garage.tscn")

func _on_settings_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Settings.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
