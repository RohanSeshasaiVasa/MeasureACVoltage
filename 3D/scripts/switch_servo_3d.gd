extends Node3D

@export var travel := 1.25
@export var gear_turn := 90.0
@export var duration := 0.8

func push_bottom() -> void:
	await _turn(1.0)

func push_top() -> void:
	await _turn(-1.0)
	
func go_middle() -> void:
	await _turn(0.0)

func _turn(dir: float) -> void:
	var tween := create_tween().set_parallel()
	tween.tween_property($Gear, "rotation_degrees:x", gear_turn * dir, duration)
	tween.tween_property($BottomRod, "position:z", -travel * dir, duration)
	tween.tween_property($TopRod, "position:z", travel * dir, duration)
	await tween.finished
	
