# Lógica principal del tanque
extends CharacterBody3D
class_name Tank

@export var tank_data: Dictionary
@export var team: String = "blue"
@export var is_player: bool = false

var velocity: Vector3 = Vector3.ZERO
var current_health: float
var alive: bool = true
var can_fire: bool = true
var fire_cooldown: float = 0.0

# Referencias de nodos
var turret_pivot: Node3D
var barrels_container: Node3D
var collision_shape: CollisionShape3D
var health_bar: Node3D

# Señales
signal died(killer: Tank)
signal health_changed(new_health: float)
signal fired(projectile: Node3D)

func _ready() -> void:
	current_health = tank_data.get("hp", 100.0)
	_build_tank_mesh()
	_setup_collision()

func _physics_process(delta: float) -> void:
	if not alive:
		return
	
	# Actualizar cooldown de disparo
	if fire_cooldown > 0:
		fire_cooldown -= delta
		can_fire = fire_cooldown <= 0
	
	# Aplicar gravedad y movimiento
	velocity.y -= 9.81 * delta
	move_and_slide()

func move(direction: Vector2, delta: float) -> void:
	if not alive:
		return
	
	var speed = tank_data.get("speed", 8.5)
	var move_direction = Vector3(direction.x, 0, direction.y).normalized()
	
	velocity.x = move_direction.x * speed
	velocity.z = move_direction.z * speed
	
	# Rotar el cuerpo del tanque
	if move_direction != Vector3.ZERO:
		var target_angle = atan2(move_direction.x, move_direction.z)
		rotation.y = lerp_angle(rotation.y, target_angle, 0.1)

func aim(target_position: Vector3) -> void:
	if not alive or turret_pivot == null:
		return
	
	var direction = (target_position - global_position).normalized()
	var target_angle = atan2(direction.x, direction.z)
	
	turret_pivot.rotation.y = lerp_angle(turret_pivot.rotation.y, target_angle, 0.15)

func fire(projectile_pool: Node) -> void:
	if not alive or not can_fire or barrels_container == null:
		return
	
	can_fire = false
	var rps = tank_data.get("rps", 3.0)
	fire_cooldown = 1.0 / rps
	
	# Disparar desde cada cañón
	for barrel in barrels_container.get_children():
		if barrel is Marker3D:
			var projectile = projectile_pool.get_projectile()
			if projectile:
				projectile.global_position = barrel.global_position
				var direction = (barrel.global_transform.basis.z * -1).normalized()
				projectile.set_velocity(direction * 20.0)
				projectile.setup(tank_data.get("damage", 25.0), self, tank_data.get("trait", ""))
				emit_signal("fired", projectile)

func take_damage(amount: float, attacker: Tank = null) -> void:
	if not alive:
		return
	
	# Aplicar trait de escudo
	if tank_data.get("trait") == "shield":
		amount *= 0.7
	
	current_health -= amount
	emit_signal("health_changed", current_health)
	
	if current_health <= 0:
		die(attacker)

func die(killer: Tank = null) -> void:
	alive = false
	emit_signal("died", killer)
	# Aquí se puede agregar animación de muerte, partículas, etc.
	visible = false
	set_physics_process(false)

func _build_tank_mesh() -> void:
	# Crear cuerpo del tanque
	var body = MeshInstance3D.new()
	var body_mesh = CylinderMesh.new()
	body_mesh.radius = tank_data.get("radius", 1.5)
	body_mesh.height = 1.0
	body.mesh = body_mesh
	body.material_override = _create_tank_material()
	add_child(body)
	
	# Crear torreta
	turret_pivot = Node3D.new()
	turret_pivot.name = "TurretPivot"
	add_child(turret_pivot)
	
	var turret = MeshInstance3D.new()
	var turret_mesh = CylinderMesh.new()
	turret_mesh.radius = tank_data.get("radius", 1.5) * 0.6
	turret_mesh.height = 0.5
	turret.mesh = turret_mesh
	turret.position.y = 0.7
	turret.material_override = _create_tank_material()
	turret_pivot.add_child(turret)
	
	# Contenedor de cañones
	barrels_container = Node3D.new()
	barrels_container.name = "BarrelsContainer"
	turret_pivot.add_child(barrels_container)
	
	# Agregar cañones según configuración
	var barrel_count = tank_data.get("barrels", 1)
	var layout = tank_data.get("layout", "circle")
	
	if layout == "cone":
		_add_barrels_cone(barrel_count)
	else:
		_add_barrels_circle(barrel_count)

func _add_barrels_circle(count: int) -> void:
	for i in range(count):
		var angle = (TAU / count) * i
		var marker = Marker3D.new()
		marker.position = Vector3(cos(angle) * 1.0, 0.7, sin(angle) * 1.0)
		barrels_container.add_child(marker)

func _add_barrels_cone(count: int) -> void:
	for i in range(count):
		var offset = float(i - count / 2) * 0.5
		var marker = Marker3D.new()
		marker.position = Vector3(offset, 0.7, 1.5)
		barrels_container.add_child(marker)

func _setup_collision() -> void:
	collision_shape = CollisionShape3D.new()
	var shape = CylinderShape3D.new()
	shape.radius = tank_data.get("radius", 1.5)
	shape.height = 1.0
	collision_shape.shape = shape
	add_child(collision_shape)

func _create_tank_material() -> StandardMaterial3D:
	var material = StandardMaterial3D.new()
	material.albedo_color = tank_data.get("color", Color.WHITE)
	material.metallic = 0.7
	material.roughness = 0.3
	return material
