extends Node2D

@export var switch_on_texture: Texture2D
@onready var switch_off_texture: Texture2D = $Switch.texture


func turn_on() -> void:
	$Switch.texture = switch_on_texture
func turn_off() -> void:
	$Switch.texture = switch_off_texture
