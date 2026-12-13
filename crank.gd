extends Node2D

signal cranked(speed: float)
signal max_track_reached

var following := false
var last_angle := 0.0
var spin := false

const MAX_DIST := 7000.0
const MAX_TRACKS := 11

var d := 0.0
var track := 0

func _physics_process(delta: float) -> void:
	if Input.is_action_just_released("click"):
		following = false

	if spin:
		following = false
		return

	var mouse_pos := get_global_mouse_position()
	var mouse_dist := mouse_pos.distance_squared_to($knob.global_position)

	if mouse_dist < MAX_DIST and Input.is_action_just_pressed("click"):
		following = true
		last_angle = $knob.global_position.angle_to_point(mouse_pos)

	if following:
		var current_angle: float = $knob.global_position.angle_to_point(mouse_pos)
		var delta_spin: float = angle_difference(last_angle, current_angle)
		last_angle = current_angle

		# Strictly forward only (delta_spin > 0.0) and ignore center-cross jumps
		if delta_spin > 0.0 and delta_spin < PI / 2.0:
			var total_rot: float = (track * TAU) + d + delta_spin
			total_rot = clampf(total_rot, 0.0, MAX_TRACKS * TAU)

			var actual_delta: float = total_rot - ((track * TAU) + d)
			if actual_delta > 0.0:
				cranked.emit(actual_delta / delta)

			track = int(total_rot / TAU)
			d = fmod(total_rot, TAU)
			$knob.rotation = d

			if track >= MAX_TRACKS:
				track = 0
				d = 0.0
				$knob.rotation = 0.0
				following = false
				spin = true
				max_track_reached.emit()
