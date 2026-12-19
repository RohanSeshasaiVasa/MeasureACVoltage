extends Node3D
@onready var info: Label = $UI/Info
@onready var reset_button: Button = $UI/Buttons/Reset
var steps_done :=0

func _on_step_1_pressed() -> void:
	$UI/Buttons/Step1.disabled = true
	reset_button.disabled = true
	info.text = "Servo is pushing the leads into the socket"
	await $LeadServo.extend()
	info.text = "Leads are in. Press Step 2."
	$UI/Buttons/Step2.disabled = false
	steps_done = 1
	reset_button.disabled = false

func _on_step_2_pressed() -> void:
	$UI/Buttons/Step2.disabled = true
	reset_button.disabled = true
	info.text = "Rod is pressing the switch..."
	await $SwitchServo.push_bottom()
	$Socket.turn_on()
	await $SwitchServo.go_middle()
	info.text = "Socket is ON. Press step 3."
	$UI/Buttons/Step3.disabled = false
	steps_done = 2
	reset_button.disabled = false

func _on_step_3_pressed() -> void:
	$UI/Buttons/Step3.disabled = true
	reset_button.disabled = true
	info.text = "Turning the knob to AC volts(V~)..."
	await $Multimeter.turn_knob_one_step()
	info.text = "Measuring AC voltage!"
	steps_done = 3
	reset_button.disabled = false

func _on_reset_pressed() -> void:
	for button in $UI/Buttons.get_children():
		button.disabled = true
	if steps_done >= 3:
		info.text = "Turning the knob back to OFF..."
		await $Multimeter.turn_knob_back()
	if steps_done >= 2:
		info.text = "Top Rod is switching the socket OFF"
		await $SwitchServo.push_top()
		$Socket.turn_off()
		await $SwitchServo.go_middle() 
	if steps_done >= 1:
		info.text = "Pulling the leads out.."
		await $LeadServo.retract()
	steps_done = 0
	info.text = "Press step 1 to start."
	$UI/Buttons/Step1.disabled = false
	reset_button.disabled = false
