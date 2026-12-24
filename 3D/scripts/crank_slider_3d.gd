extends Node3D

@export var crank_radius := 2.0
@export var rod_length := 4.5
@export var duration := 1.5

var angle := 180.0

func _ready() -> void:
	_update()

func extend() -> void:
	await _turn_to(0.0)

func retract() -> void:
	await _turn_to(180.0)
	
func _turn_to(target: float) -> void:
	var tween := create_tween()
	tween.tween_method(_set_angle, angle, target, duration)
	await tween.finished

func _set_angle(value: float) -> void:
	angle = value
	_update()

func _update() -> void:
	var a := deg_to_rad(angle)
	var centre: Vector3 = $Crank.position
	var pin := centre + crank_radius * Vector3(0, sin(a), -cos(a))
	var drop := pin.y - centre.y
	var reach := sqrt(rod_length * rod_length - drop * drop)
	$Crank.rotation.x = a
	$Pushrod.position = pin
	$Pushrod.rotation.x = -asin(drop / rod_length)
	$Slider.position.z = (pin.z - reach) - (centre.z + crank_radius - rod_length)
	

	
