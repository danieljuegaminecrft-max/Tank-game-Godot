# Gestor principal del juego
extends Node

var player_tank: Tank = null
var enemies: Array[Tank] = []
var allies: Array[Tank] = []
var projectile_pool: Node = null
var game_paused: bool = false

signal game_over(winner_team: String)

func _ready() -> void:
	_setup_game()

func _setup_game() -> void:
	# Crear tanque del jugador
	if has_node("Player"):
		player_tank = $Player
		player_tank.is_player = true
	
	# Crear pool de proyectiles
	if has_node("ProjectilePool"):
		projectile_pool = $ProjectilePool
	
	# Conectar señales de tanques
	if player_tank:
		player_tank.died.connect(_on_player_died)

func _physics_process(delta: float) -> void:
	if game_paused or not player_tank or not player_tank.alive:
		return
	
	# Chequear condición de victoria
	_check_win_condition()

func _on_player_died(killer: Tank) -> void:
	game_paused = true
	emit_signal("game_over", "enemy" if killer and killer.team == "red" else "tie")

func _check_win_condition() -> void:
	var alive_enemies = enemies.filter(func(t): return t.alive)
	var alive_allies = allies.filter(func(t): return t.alive)
	
	if alive_enemies.is_empty():
		emit_signal("game_over", "player")
		game_paused = true

func pause_game() -> void:
	game_paused = true
	get_tree().paused = true

func resume_game() -> void:
	game_paused = false
	get_tree().paused = false
