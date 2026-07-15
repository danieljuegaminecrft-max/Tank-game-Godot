# Gestor de cadáveres para habilidad necromante
extends Node

class_name CorpseHandler

var corpses: Array[Dictionary] = []
var max_corpses: int = 10

func _ready() -> void:
	add_to_group("corpse_handlers")

func add_corpse(tank: Tank, position: Vector3, team: String) -> void:
	if corpses.size() >= max_corpses:
		corpses.pop_front()
	
	var corpse_data = {
		"tank_name": tank.tank_data.get("name", "Unknown"),
		"position": position,
		"team": team,
		"time_dead": 0.0,
		"max_time": 30.0,
		"tank_data": tank.tank_data.duplicate(true)
	}
	
	corpses.append(corpse_data)

func _process(delta: float) -> void:
	for corpse in corpses:
		corpse["time_dead"] += delta
	
	corpses = corpses.filter(func(c): return c["time_dead"] < c["max_time"])

func revive_corpse(necromancer: Tank) -> Tank:
	if corpses.is_empty():
		return null
	
	var corpse = corpses.pop_front()
	var revived_tank = _create_revived_tank(corpse, necromancer)
	
	return revived_tank

func _create_revived_tank(corpse: Dictionary, necromancer: Tank) -> Tank:
	# Crear nueva instancia del tanque revivido
	var tank = Tank.new()
	tank.tank_data = corpse["tank_data"].duplicate(true)
	tank.current_health = tank.tank_data.get("hp", 100.0) * 0.5  # 50% de vida
	tank.team = necromancer.team  # Mismo equipo que el necromante
	tank.global_position = corpse["position"] + Vector3(randf_range(-2, 2), 0, randf_range(-2, 2))
	
	return tank

func get_available_corpses() -> Array[Dictionary]:
	return corpses.duplicate()
