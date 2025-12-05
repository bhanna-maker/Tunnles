extends Camera3D
@export var move_speed: float = 5.0
@export var move_dir: Vector3

@onready var start_pos : Vector3 = global_position
@onready var target_pos : Vector3 = start_pos + move_dir

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_ready(delta: float) -> void:
	global_position = global_position.move_toward(target_pos, move_speed) * delta
	
	if global_position == start_pos:
		target_pos = start_pos + move_dir
	elif global_position == start_pos + move_dir:
		target_pos = start_pos
