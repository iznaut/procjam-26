@tool
class_name Block
extends Node3D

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
		
		$StaticBody3D/CollisionShape3D.disabled = new_value
		
		isPassable = new_value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
