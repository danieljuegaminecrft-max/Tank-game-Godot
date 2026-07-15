# Generador de arena con obstaculos
extends Node3D

func _ready() -> void:
	_generate_obstacles()

func _generate_obstacles() -> void:
	var obstacle_scene = preload("res://Scenes/Obstacle.tscn")
	
	# Generar 25 obstaculos distribuidos
	var grid_size = 5
	var spacing = 20
	var offset = Vector3(-50, 0, -50)
	
	for i in range(grid_size):
		for j in range(grid_size):
			var obstacle = obstacle_scene.instantiate()
			var pos = offset + Vector3(i * spacing, 1, j * spacing)
			pos += Vector3(randf_range(-5, 5), 0, randf_range(-5, 5))
			obstacle.position = pos
			add_child(obstacle)
