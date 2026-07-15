# HUD y UI de juego
extends CanvasLayer

var player_tank: Tank = null
var health_label: Label = null
var score_label: Label = null
var fps_label: Label = null
var game_over_panel: PanelContainer = null

func _ready() -> void:
	_create_ui()

func _create_ui() -> void:
	# Control raiz
	var root = Control.new()
	root.anchor_right = 1.0
	root.anchor_bottom = 1.0
	add_child(root)
	
	# HUD en la esquina superior izquierda
	var hud_panel = PanelContainer.new()
	hud_panel.anchor_right = 0.3
	hud_panel.anchor_bottom = 0.15
	hud_panel.position = Vector2(10, 10)
	root.add_child(hud_panel)
	
	var vbox = VBoxContainer.new()
	hud_panel.add_child(vbox)
	
	health_label = Label.new()
	health_label.text = "Vida: 100/100"
	health_label.add_theme_font_size_override("font_size", 20)
	vbox.add_child(health_label)
	
	score_label = Label.new()
	score_label.text = "Enemigos eliminados: 0"
	score_label.add_theme_font_size_override("font_size", 16)
	vbox.add_child(score_label)
	
	fps_label = Label.new()
	fps_label.text = "FPS: 60"
	fps_label.add_theme_font_size_override("font_size", 14)
	vbox.add_child(fps_label)
	
	# Panel de Game Over (oculto inicialmente)
	game_over_panel = PanelContainer.new()
	game_over_panel.anchor_left = 0.5
	game_over_panel.anchor_top = 0.5
	game_over_panel.anchor_right = 0.5
	game_over_panel.anchor_bottom = 0.5
	game_over_panel.offset_left = -150
	game_over_panel.offset_top = -100
	game_over_panel.offset_right = 150
	game_over_panel.offset_bottom = 100
	game_over_panel.visible = false
	root.add_child(game_over_panel)
	
	var go_vbox = VBoxContainer.new()
	game_over_panel.add_child(go_vbox)
	
	var game_over_label = Label.new()
	game_over_label.text = "GAME OVER"
	game_over_label.add_theme_font_size_override("font_size", 32)
	game_over_label.alignment = TextServer.HORIZONTAL_CENTER
	go_vbox.add_child(game_over_label)
	
	var menu_button = Button.new()
	menu_button.text = "VOLVER AL MENÚ"
	menu_button.pressed.connect(_on_menu_pressed)
	go_vbox.add_child(menu_button)

func _process(_delta: float) -> void:
	if player_tank:
		health_label.text = "Vida: %.0f/%.0f" % [player_tank.current_health, player_tank.tank_data.get("hp", 100.0)]
	
	fps_label.text = "FPS: %d" % Engine.get_frames_per_second()

func show_game_over() -> void:
	if game_over_panel:
		game_over_panel.visible = true

func _on_menu_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/Main.tscn")
