# Manejo de entrada (teclado, ratón, táctil)
extends Node

var player_tank: Tank = null
var camera_controller: Camera3D = null
var is_mobile: bool = false

func _ready() -> void:
	is_mobile = DisplayServer.is_touchscreen_available()
	if get_parent().has_node("Player"):
		player_tank = get_parent().get_node("Player")
	if get_parent().has_node("Camera3D"):
		camera_controller = get_parent().get_node("Camera3D")

func _process(_delta: float) -> void:
	if not player_tank or not player_tank.alive:
		return
	
	_handle_movement()
	_handle_aiming()
	_handle_firing()
	_handle_camera()

func _handle_movement() -> void:
	var direction = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	if direction != Vector2.ZERO:
		player_tank.move(direction, get_physics_process_delta_time())

func _handle_aiming() -> void:
	var mouse_pos = get_global_mouse_position()
	var viewport = get_viewport()
	var camera = viewport.get_camera_3d()
	
	if camera:
		var ray_origin = camera.project_ray_origin(mouse_pos)
		var ray_normal = camera.project_ray_normal(mouse_pos)
		
		# Encontrar punto en el plano y=0
		if ray_normal.y != 0:
			var t = -ray_origin.y / ray_normal.y
			var target_pos = ray_origin + ray_normal * t
			player_tank.aim(target_pos)

func _handle_firing() -> void:
	if Input.is_action_just_pressed("fire"):
		if get_parent().has_node("ProjectilePool"):
			var pool = get_parent().get_node("ProjectilePool")
			player_tank.fire(pool)

func _handle_camera() -> void:
	if Input.is_action_just_pressed("zoom_in"):
		if camera_controller:
			camera_controller.zoom(0.9)
	
	if Input.is_action_just_pressed("zoom_out"):
		if camera_controller:
			camera_controller.zoom(1.1)
	
	if Input.is_action_just_pressed("toggle_free_camera"):
		if camera_controller:
			camera_controller.toggle_free_mode()
