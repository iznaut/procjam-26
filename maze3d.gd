@tool
extends Node3D

@export var player_scene: PackedScene
@export var block_scene: PackedScene

@export var wall_tile_id: Vector2i = Vector2i(0,0)
@export var floor_tile_id: Vector2i = Vector2i(1,0)

var player_spawned: bool = false


func _on_maze_2d_generated(tilemap: TileMapLayer) -> void:
	var hole_spawn_cell: Vector2i = get_random_cell_coords(tilemap, floor_tile_id)

	for cell in tilemap.get_used_cells():
		var new_floor: Block = block_scene.instantiate()
		new_floor.type = Block.BLOCK_TYPE.FLOOR
		new_floor.position = Vector3(cell.x, -2, cell.y)
		$Floor.add_child(new_floor)
		
		if cell == hole_spawn_cell:
			new_floor.isPassable = true
			new_floor.hole_passed.connect(get_parent()._on_hole_passed)
			print(new_floor.next_maze_spawn)
	
		var current_tile_id := tilemap.get_cell_atlas_coords(cell)
		
		if current_tile_id == wall_tile_id:
			var new_hedge: Node3D = block_scene.instantiate()
			new_floor.type = Block.BLOCK_TYPE.WALL
			new_hedge.position = Vector3i(cell.x, 0, cell.y)
			$Hedges.add_child(new_hedge)
			
	var player: CharacterBody3D = player_scene.instantiate()
	var player_spawn_cell: Vector2i = hole_spawn_cell #get_random_cell_coords(tilemap, floor_tile_id)
	player.position = Vector3i(player_spawn_cell.x, 1, player_spawn_cell.y)
	call_deferred("add_child", player)
	player_spawned = true


func get_random_cell_coords(tilemap: TileMapLayer, tile_id: Vector2i) -> Vector2i:
	var valid_cell_coords: Vector2i
	var used_cells: Array[Vector2i] = tilemap.get_used_cells()
	
	while (!valid_cell_coords):
		var random_cell_coords = used_cells.pick_random()
		var current_tile := tilemap.get_cell_atlas_coords(random_cell_coords)
		if current_tile == floor_tile_id:
			valid_cell_coords = random_cell_coords
	
	return valid_cell_coords
