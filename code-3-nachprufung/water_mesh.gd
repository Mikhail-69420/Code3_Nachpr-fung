@tool

extends MeshInstance3D

@export var grid_size : int = 100
@export var quad_size : float = 0.2

func _ready():
	var array_mesh = ArrayMesh.new()

	var vertices = PackedVector3Array()
	var indices = PackedInt32Array()
	var arrays = []

	# Vertices
	for z in range(grid_size + 1):
		for x in range(grid_size + 1):
			var vx = x * quad_size
			var vz = z * quad_size
			vertices.append(Vector3(vx, 0, vz))

	# Indices
	for z in range(grid_size):
		for x in range(grid_size):
			var i0 = z * (grid_size + 1) + x
			var i1 = i0 + 1
			var i2 = i0 + (grid_size + 1)
			var i3 = i2 + 1

			# 2 triangles per individual Quad
			indices.append_array([i0, i1, i2])
			indices.append_array([i1, i3, i2])

	arrays.resize(Mesh.ARRAY_MAX)
	arrays[Mesh.ARRAY_VERTEX] = vertices
	arrays[Mesh.ARRAY_INDEX] = indices

	array_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	mesh = array_mesh
