# IA de enemigos
extends Node

var tank: Tank = null
var behavior: String = "wander"  # wander, pursue, flee
var decision_timer: float = 0.0
var decision_interval: float = 2.0
var target: Tank = null

func _ready() -> void:
	tank = get_parent()

func _process(delta: float) -> void:
	if not tank or not tank.alive:
		return
	
	decision_timer -= delta
	if decision_timer <= 0:
		_make_decision()
		decision_timer = decision_interval
	
	match behavior:
		"wander":
			_wander(delta)
		"pursue":
			_pursue(delta)
		"flee":
			_flee(delta)

func _make_decision() -> void:
	# Lógica simple de decisión
	if tank.current_health < tank.tank_data.get("hp", 100.0) * 0.3:
		behavior = "flee"
	else:
		behavior = "wander"

func _wander(delta: float) -> void:
	var random_dir = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	tank.move(random_dir, delta)
	
	# Apuntar a direccion aleatoria
	var random_target = tank.global_position + Vector3(randf_range(-20, 20), 0, randf_range(-20, 20))
	tank.aim(random_target)
	
	if randf() > 0.95 and tank.can_fire:
		if get_parent().get_parent().has_node("ProjectilePool"):
			tank.fire(get_parent().get_parent().get_node("ProjectilePool"))

func _pursue(delta: float) -> void:
	if not target or not target.alive:
		target = null
		return
	
	var direction = (target.global_position - tank.global_position).normalized()
	tank.move(Vector2(direction.x, direction.z), delta)
	tank.aim(target.global_position)
	
	if tank.global_position.distance_to(target.global_position) < 30 and tank.can_fire:
		if get_parent().get_parent().has_node("ProjectilePool"):
			tank.fire(get_parent().get_parent().get_node("ProjectilePool"))

func _flee(delta: float) -> void:
	var flee_dir = (tank.global_position - Vector3(0, 0, 0)).normalized()
	tank.move(Vector2(flee_dir.x, flee_dir.z), delta)
