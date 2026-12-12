extends Node2D

signal turnedKnob

var following := false
const MAX_DIST := 7000

func _physics_process(delta: float) -> void:
	var mouseDist := get_global_mouse_position().distance_squared_to($crank.global_position)
	if mouseDist < MAX_DIST and Input.is_action_just_pressed("click"):
		following = true
	if Input.is_action_just_released("click"):
		following = false
		
		
	if following:
		var ang := get_global_mouse_position().angle_to_point( $crank.global_position ) + PI/2
		var d :Vector2= ($crank/crankpoint.position.rotated( $crank.rotation))
		var a = $middlepoint.position.angle_to(d)
		var finalAng :float= remap( a, -3.14, 3.14, 0, 100 )
		print(finalAng)
		var fang :float= lerp_angle( $crank.rotation, ang, 0.3  )
		$crank.rotation = clamp(fang, -2,2)
		emit_signal("turnedKnob", finalAng)
