extends Node3D
@export var sensitivity := 0.3
@export var zoom_step := 4.0
@export var min_distance := 30.0
@export var max_distance := 110.0

@onready var camera: Camera3D = $Camera3D

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		rotation_degrees.y -= event.relative.x * sensitivity
		rotation_degrees.x -= event.relative.y * sensitivity
		rotation_degrees.y = clampf(rotation_degrees.y, -75.0, 75.0)
		rotation_degrees.x = clampf(rotation_degrees.x, -80.0, -5.0)

	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			camera.position.z = maxf(camera.position.z - zoom_step, min_distance)
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			camera.position.z = minf(camera.position.z + zoom_step, max_distance)
		
