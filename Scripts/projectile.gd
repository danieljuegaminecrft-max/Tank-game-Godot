# Lógica de proyectiles
extends Area3D
class_name Projectile

var velocity: Vector3 = Vector3.ZERO
var damage: float = 25.0
var shooter: Tank = null
var trait: String = ""
var lifetime: float = 10.0
var time_alive: float = 0.0
var bounce_count: int = 0
var max_bounces: int = 3

var collision_shape: CollisionShape3D

func _ready() -> void:
	add_to_group("projectiles")
	if not area_entered.is_connected(_on_area_entered):
		area_entered.connect(_on_area_entered)

func _physics_process(delta: float) -> void:
	if not visible:
		return
	
	time_alive += delta
	if time_alive >= lifetime:
		hide()
		return
	
	# Aplicar gravedad
	velocity.y -= 9.81 * delta
	
	# Mover proyectil
	global_position += velocity * delta
	
	# Rotar hacia dirección de movimiento
	if velocity != Vector3.ZERO:
		look_at(global_position + velocity.normalized(), Vector3.UP)

func set_velocity(new_velocity: Vector3) -> void:
	velocity = new_velocity

func setup(dmg: float, shooter_tank: Tank, trait_type: String) -> void:
	damage = dmg
	shooter = shooter_tank
	trait = trait_type
	time_alive = 0.0
	visible = true

func _on_area_entered(area: Area3D) -> void:
	if not visible or area == self:
		return
	
	if area is Tank:
		var tank = area as Tank
		if tank != shooter and tank.alive:
			tank.take_damage(damage, shooter)
			hide()
		return
	
	# Rebotar contra paredes
	if area.is_in_group("walls") or area.is_in_group("obstacles"):
		bounce_count += 1
		if bounce_count >= max_bounces:
			hide()
			return
		
		# Reflejar velocidad
		var normal = (area.global_position - global_position).normalized()
		velocity = velocity.bounce(normal)

func hide() -> void:
	visible = false
	global_position = Vector3.ZERO
	velocity = Vector3.ZERO
	time_alive = 0.0
	bounce_count = 0
