extends Node2D

@export var travel := Vector2(0,-150)
@export var duration := 1.5

@onready var slider: Node2D = $Slider
@onready var home: Vector2 = slider.position

func extend() -> void:
	await _slide_to(home + travel)
	
func retract():
	await _slide_to(home)

func _slide_to(target: Vector2) -> void:
	var tween := create_tween()
	tween.tween_property(slider, "position", target, duration)
	await tween.finished
		
		 
	
	
	
