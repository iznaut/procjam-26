extends Node3D

@export var player_scene: PackedScene
@export var hedge_scene: PackedScene

var player_spawned: bool = false

func _on_maze_2d_generated(tilemap: TileMapLayer) -> void:
	var floor_size: Vector2i = tilemap.get_used_rect().size
	$Floor.size = Vector3i(floor_size.x, 1, floor_size.y)
	$Floor/StaticBody3D/CollisionShape3D.shape.size = Vector3i(floor_size.x, 1, floor_size.y)
	$Floor.position = Vector3(floor_size.x / 2.0, -0.5, floor_size.y / 2.0)

	for cell in tilemap.get_used_cells():
		var current_tile := tilemap.get_cell_atlas_coords(cell)
		
		if current_tile == Vector2i(0,0):
			var new_hedge: Node3D = hedge_scene.instantiate()
			new_hedge.position = Vector3i(cell.x, 0, cell.y)
			$Hedges.add_child(new_hedge)
		elif current_tile == Vector2i(1,0) and !player_spawned:
			var player: CharacterBody3D = player_scene.instantiate()
			player.position = Vector3i(cell.x, 1, cell.y)
			call_deferred("add_child", player)
			player_spawned = true
			$Floor/Hole.global_position = Vector3i(cell.x, 0, cell.y)
