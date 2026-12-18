extends Node3D

@export var travel :=Vector3(0,0,-4)
@export var duration := 1.5

@onready var slider: Node3D = $Slider
@onready var home: Vector3 = slider.position

func extend() -> void:
	await _slide_to(home + travel)
	
func retract() -> void:
	await _slide_to(home)
	
func _slide_to(target: Vector3) -> void:
	var tween := create_tween()
	tween.tween_property(slider, "position", target, duration)
	await tween.finished
	 
	
	
