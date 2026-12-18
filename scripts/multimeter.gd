extends Node2D

@export var step_angle := 45.0

@onready var knob: Sprite2D = $Knob
@onready var display: Label = $Display

func turn_knob_one_step() -> void:
	var tween := create_tween()
	tween.tween_property(knob, "rotation_degrees", knob.rotation_degrees + step_angle, 0.8)
	await tween.finished
	_on_timer_timeout()
	$Timer.start()

func _on_timer_timeout() -> void:
	display.text = "%.1f V~" % randf_range(220.0, 240.0)

func turn_knob_back() -> void:
	$Timer.stop()
	display.text = ""
	var tween:=create_tween()
	tween.tween_property(knob, "rotation_degrees", knob.rotation_degrees - step_angle, 0.8)
	await tween.finished
	
