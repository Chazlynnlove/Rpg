extends Node2D

signal cranked(speed: float)

var following := false
var last_angle := 0.0
const MAX_DIST := 7000.0

func _physics_process(delta: float) -> void:
	var mouse_pos := get_global_mouse_position()
	var mouse_dist := mouse_pos.distance_squared_to($knob.global_position)
	
	if mouse_dist < MAX_DIST and Input.is_action_just_pressed("click"):
		following = true
		last_angle = $knob.global_position.angle_to_point(mouse_pos)
		
	if Input.is_action_just_released("click"):
		following = false
		
	if following:
		var target_angle: float = $knob.global_position.angle_to_point(mouse_pos) + PI / 2.0
		var new_rotation: float = lerp_angle($knob.rotation, target_angle, 0.3)

		# Measure how far the crank spun this frame (works for full 360° spins!)
		var delta_spin: float = abs(angle_difference($knob.rotation, new_rotation))
		$knob.rotation = new_rotation
		
		cranked.emit(delta_spin)
