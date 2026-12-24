extends VBoxContainer

@export var current_mode := 1



func _ready() -> void:
	$Mode1.set_pressed_no_signal(current_mode ==1)
	$Mode2.set_pressed_no_signal(current_mode ==2)
	
func _on_mode_1_toggled(toggled_on: bool) -> void:
	if toggled_on and current_mode != 1:
		get_tree().change_scene_to_file("res://3D/main_3d.tscn")

func _on_mode_2_toggled(toggled_on: bool) -> void:
	if toggled_on and current_mode !=2:
		get_tree().change_scene_to_file("res://3D/crank_3d.tscn")
