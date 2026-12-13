extends Node2D

signal cranked(speed: float)

var following := false
var last_angle := 0.0

const MAX_DIST := 7000.0
const ROTATION_SPEED := 0.3

var d := 0.0
var track := 0
var spin := false

func _physics_process(delta: float) -> void:
	if Input.is_action_just_released("click"):
		following = false

	if spin:
		return

	var mouse_pos := get_global_mouse_position()
	var mouse_dist := mouse_pos.distance_squared_to($knob.global_position)

	if mouse_dist < MAX_DIST and Input.is_action_just_pressed("click"):
		following = true
		last_angle = $knob.global_position.angle_to_point(mouse_pos)

	if following:
		var target_angle = $knob.global_position.angle_to_point(mouse_pos) + PI / 2.0

		var new_rotation = lerp_angle(
			$knob.rotation,
			target_angle,
			ROTATION_SPEED
		)

		var delta_spin = angle_difference($knob.rotation, new_rotation)

		if abs(delta_spin) < PI / 2.0 and track < 11:
			d = max(0.0, d + delta_spin)
			$knob.rotation = fmod(d, TAU)

			if d >= TAU:
				d -= TAU
				track += 1

				print("Track is now:", track)

				if track >= 11:
					$knob.rotation = 0.0
					following = false
					spin = true
