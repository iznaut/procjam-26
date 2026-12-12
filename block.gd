@tool
class_name Block
extends Node3D

signal sighted(isSighted: bool)
signal hole_passed(next_maze_spawn_position)

enum BLOCK_TYPE {
	NONE,
	WALL,
	FLOOR
}

@export var type: BLOCK_TYPE = BLOCK_TYPE.NONE
@export var isPassable: bool = false:
	set(new_value):
		if type == BLOCK_TYPE.WALL:
			visible = !new_value
		elif type == BLOCK_TYPE.FLOOR:
			$CSGBox3D/Hole.visible = new_value
			$Tunnel.visible = new_value
		
		$StaticBody3D/CollisionShape3D.disabled = new_value
		
		isPassable = new_value
@export var highlight_material: Material

@onready var next_maze_spawn: Vector3 = $NextMazeSpawn.global_position


func _ready() -> void:
	sighted.connect(_on_sighted)


func _on_sighted(isSighted: bool) -> void:
	if isSighted:
		$CSGBox3D.material_overlay = highlight_material
	else:
		$CSGBox3D.material_overlay = null


func _on_area_3d_body_entered(body: Node3D) -> void:
	hole_passed.emit(next_maze_spawn)
