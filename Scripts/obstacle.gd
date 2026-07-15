# Obstacio en la arena
extends StaticBody3D

func _ready() -> void:
	add_to_group("obstacles")
	
	# Crear malla visual
	var mesh_instance = MeshInstance3D.new()
	var box_mesh = BoxMesh.new()
	box_mesh.size = Vector3(3, 2, 3)
	mesh_instance.mesh = box_mesh
	
	var material = StandardMaterial3D.new()
	material.albedo_color = Color(0.5, 0.5, 0.5)
	material.metallic = 0.3
	mesh_instance.material_override = material
	add_child(mesh_instance)
	
	# Crear colisionador
	var collision_shape = CollisionShape3D.new()
	var box_shape = BoxShape3D.new()
	box_shape.size = Vector3(3, 2, 3)
	collision_shape.shape = box_shape
	add_child(collision_shape)
