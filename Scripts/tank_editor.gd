# Editor de tanques personalizados
extends Control

class_name TankEditor

var current_tank_data: Dictionary = {}
var preview_tank: Tank = null
var preview_viewport: SubViewport = null
var selected_barrel_index: int = 0

signal tank_saved(tank_data: Dictionary)

func _ready() -> void:
	_setup_ui()

func _setup_ui() -> void:
	# Panel principal
	var main_panel = PanelContainer.new()
	add_child(main_panel)
	main_panel.anchor_right = 1.0
	main_panel.anchor_bottom = 1.0
	
	# VBoxContainer para organizar elementos
	var vbox = VBoxContainer.new()
	main_panel.add_child(vbox)
	
	# Título
	var title = Label.new()
	title.text = "Editor de Tanque"
	title.add_theme_font_size_override("font_size", 32)
	vbox.add_child(title)
	
	# Nombre
	var name_label = Label.new()
	name_label.text = "Nombre:"
	vbox.add_child(name_label)
	
	var name_input = LineEdit.new()
	name_input.placeholder_text = "Nombre del tanque"
	vbox.add_child(name_input)
	
	# HP
	var hp_label = Label.new()
	hp_label.text = "Vida (HP):"
	vbox.add_child(hp_label)
	
	var hp_spinbox = SpinBox.new()
	hp_spinbox.min_value = 50
	hp_spinbox.max_value = 300
	hp_spinbox.value = 100
	vbox.add_child(hp_spinbox)
	
	# Daño
	var damage_label = Label.new()
	damage_label.text = "Daño:"
	vbox.add_child(damage_label)
	
	var damage_spinbox = SpinBox.new()
	damage_spinbox.min_value = 5
	damage_spinbox.max_value = 100
	damage_spinbox.value = 25
	vbox.add_child(damage_spinbox)
	
	# Velocidad
	var speed_label = Label.new()
	speed_label.text = "Velocidad:"
	vbox.add_child(speed_label)
	
	var speed_spinbox = SpinBox.new()
	speed_spinbox.min_value = 2
	speed_spinbox.max_value = 20
	speed_spinbox.value = 8.5
	vbox.add_child(speed_spinbox)
	
	# Cadencia de disparo
	var rps_label = Label.new()
	rps_label.text = "Disparos por segundo:"
	vbox.add_child(rps_label)
	
	var rps_spinbox = SpinBox.new()
	rps_spinbox.min_value = 0.5
	rps_spinbox.max_value = 10
	rps_spinbox.value = 3.0
	rps_spinbox.step = 0.5
	vbox.add_child(rps_spinbox)
	
	# Color
	var color_label = Label.new()
	color_label.text = "Color:"
	vbox.add_child(color_label)
	
	var color_picker = ColorPickerButton.new()
	color_picker.color = Color.BLUE
	vbox.add_child(color_picker)
	
	# Número de cañones
	var barrels_label = Label.new()
	barrels_label.text = "Número de cañones:"
	vbox.add_child(barrels_label)
	
	var barrels_spinbox = SpinBox.new()
	barrels_spinbox.min_value = 1
	barrels_spinbox.max_value = 6
	barrels_spinbox.value = 1
	vbox.add_child(barrels_spinbox)
	
	# Botón guardar
	var save_button = Button.new()
	save_button.text = "Guardar Tanque"
	save_button.pressed.connect(_on_save_pressed.bindv([name_input, hp_spinbox, damage_spinbox, speed_spinbox, rps_spinbox, color_picker, barrels_spinbox]))
	vbox.add_child(save_button)

func _on_save_pressed(name_input: LineEdit, hp_spinbox: SpinBox, damage_spinbox: SpinBox, speed_spinbox: SpinBox, rps_spinbox: SpinBox, color_picker: ColorPickerButton, barrels_spinbox: SpinBox) -> void:
	var tank_data = {
		"name": name_input.text if name_input.text != "" else "Personalizado",
		"category": "Personalizado",
		"color": color_picker.color,
		"hp": hp_spinbox.value,
		"speed": speed_spinbox.value,
		"damage": damage_spinbox.value,
		"rps": rps_spinbox.value,
		"radius": 1.5,
		"scale": 1.0,
		"barrels": int(barrels_spinbox.value),
		"trait": "",
		"description": "Tanque personalizado en el editor.",
		"layout": "circle"
	}
	
	# Guardar a archivo
	var file = FileAccess.open("user://custom_tank.json", FileAccess.WRITE)
	file.store_string(JSON.stringify(tank_data))
	
	emit_signal("tank_saved", tank_data)
	print("Tanque guardado: ", tank_data["name"])
