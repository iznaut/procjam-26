extends Camera3D

const RAY_LENGTH = 1000
var last_sighted_block: Block


func _physics_process(delta):
	var space_state = get_world_3d().direct_space_state
	var cam = self
	var mousepos = get_viewport().get_mouse_position()

	var origin = cam.project_ray_origin(mousepos)
	var end = origin + cam.project_ray_normal(mousepos) * RAY_LENGTH
	var query = PhysicsRayQueryParameters3D.create(origin, end)
	query.collide_with_areas = true

	var result = space_state.intersect_ray(query)
	
	if result:
		var other: Node3D = result.collider.get_parent()
		
		if other is not Block:
			return

		if last_sighted_block != other:
			if last_sighted_block:
				last_sighted_block.sighted.emit(false)
			last_sighted_block = other
		
		other.sighted.emit(true)
