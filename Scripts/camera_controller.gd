# Control de cámara
extends Camera3D

var target: Node3D = null
var offset: Vector3 = Vector3(0, 10, 15)
var free_mode: bool = false
var current_zoom: float = 1.0
var zoom_speed: float = 0.1
var follow_speed: float = 0.08

var free_camera_speed: float = 20.0
var free_camera_pos: Vector3 = Vector3.ZERO

func _ready() -> void:
	if get_parent().has_node("Player"):
		target = get_parent().get_node("Player")
	free_camera_pos = global_position

func _process(delta: float) -> void:
	if free_mode:
		_update_free_camera(delta)
	elif target:
		_follow_target()

func _follow_target() -> void:
	if not target:
		return
	
	var target_pos = target.global_position + offset * current_zoom
	global_position = global_position.lerp(target_pos, follow_speed)
	look_at(target.global_position + Vector3(0, 5, 0), Vector3.UP)

func _update_free_camera(delta: float) -> void:
	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	
	if Input.is_key_pressed(KEY_Q):
		input_dir.y += 1
	if Input.is_key_pressed(KEY_E):
		input_dir.y -= 1
	
	free_camera_pos += input_dir.normalized() * free_camera_speed * delta
	global_position = free_camera_pos

func zoom(factor: float) -> void:
	current_zoom = clamp(current_zoom * factor, 0.3, 3.0)

func toggle_free_mode() -> void:
	free_mode = !free_mode
	if free_mode:
		free_camera_pos = global_position
