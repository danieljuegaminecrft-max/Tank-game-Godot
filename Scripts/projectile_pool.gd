# Pool de proyectiles para reutilización eficiente
extends Node

const PROJECTILE_SCENE = preload("res://Scenes/Projectile.tscn")
const POOL_SIZE = 100

var projectile_pool: Array[Projectile] = []
var active_projectiles: Array[Projectile] = []

func _ready() -> void:
	_initialize_pool()

func _initialize_pool() -> void:
	for i in range(POOL_SIZE):
		var projectile = PROJECTILE_SCENE.instantiate()
		projectile.visible = false
		add_child(projectile)
		projectile_pool.append(projectile)

func _process(_delta: float) -> void:
	# Limpiar proyectiles inactivos
	active_projectiles = active_projectiles.filter(func(p): return p.visible)

func get_projectile() -> Projectile:
	if projectile_pool.is_empty():
		return null
	
	var projectile = projectile_pool.pop_front()
	active_projectiles.append(projectile)
	return projectile

func return_projectile(projectile: Projectile) -> void:
	if projectile in active_projectiles:
		active_projectiles.erase(projectile)
	if not projectile in projectile_pool:
		projectile_pool.append(projectile)
