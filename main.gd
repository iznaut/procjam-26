extends Node3D

@export var maze_scene: PackedScene

var mazes_cleared: int = 0


func _on_hole_passed(next_maze_spawn_position: Vector3) -> void:
	print('fired')
	mazes_cleared += 1
	$Control/Label.text = "mazes cleared: %s" % mazes_cleared
	
	var next_maze: Node3D = maze_scene.instantiate()
	next_maze.position = next_maze_spawn_position
	add_child(next_maze)