extends Node3D

func turn_on() -> void:
	$Led.visible = true
	var tween := create_tween()
	tween.tween_property($Rocket, "rotation_degrees:x", -10.0, 0.15)

func turn_off() -> void:
	$Led.visible = false
	var tween :=create_tween()
	tween.tween_property($Rocket, "rotation_degrees:x", 10.0, 0.15)
