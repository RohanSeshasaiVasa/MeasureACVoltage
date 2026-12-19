extends Node3D

func turn_on() -> void:
	var tween := create_tween()
	tween.tween_property($Rocker, "rotation_degrees:x", 5.0, 0.15)

func turn_off() -> void:
	var tween :=create_tween()
	tween.tween_property($Rocker, "rotation_degrees:x", -5.0, 0.15)
