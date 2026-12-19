extends Node3D

@export var step_angle := 18.0
@export var steps :=2
@onready var knob: Node3D = $Knob
@onready var display: Label3D = $Display

func turn_knob_one_step():
	var tween := create_tween()
	tween.tween_property(knob, "rotation_degrees:z", knob.rotation_degrees.z - step_angle * steps, 0.8)
	await tween.finished
	_on_timer_timeout()
	$Timer.start()
	
func turn_knob_back() -> void:
	$Timer.stop()
	display.text = ""
	var tween := create_tween()
	tween.tween_property(knob, "rotation_degrees:z", knob.rotation_degrees.z + step_angle * steps, 0.8)
	await tween.finished

func _on_timer_timeout() -> void:
	display.text = "%.1f V~" % randf_range(220.0, 240.0)
	
