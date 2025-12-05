extends MeshInstance3D

@export var move_speed : float = 2.0
@export var move_dir : Vector3
@export var spin_speed : float = 900.0

@onready var start_pos : Vector3 = global_position
@onready var target_pos : Vector3 = start_pos + move_dir
@onready var model = $"."

func _process(delta: float) -> void:
	global_position = global_position.move_toward(target_pos, move_speed * delta)
	
	if global_position == start_pos:
		target_pos = start_pos + move_dir
	elif global_position == start_pos + move_dir:
		target_pos = start_pos
		
	model.rotation.z += deg_to_rad(spin_speed) * delta
