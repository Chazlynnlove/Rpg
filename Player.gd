extends CharacterBody2D

const max_speed = 300
const accel = 600
const friction = 600
var frames = 0

var input = Vector2.ZERO

func _physics_process(delta):
	player_movement(delta)

func get_input():
	input.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	input.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	return input.normalized()
	
func player_movement(delta):
	input = get_input()
	if $"../CanvasLayer/Crank".track >= 11:
		$"../CanvasLayer/Crank".track = 0
		$"../CanvasLayer/Crank".d = 0.0
		frames = 600
	if frames > 0:
		frames -= 1
		if input.x > 0:
			$AnimatedSprite2D.play("walk 1")
		else:
			$AnimatedSprite2D.play("walk 2")
			
		if input == Vector2.ZERO:
			$AnimatedSprite2D.play("idle")
			if velocity.length() > (friction * delta):
					velocity -= velocity.normalized() * (friction * delta)
			else:
				velocity = Vector2.ZERO
		else:
			velocity += (input * accel * delta)
			velocity = velocity.limit_length(max_speed)
		move_and_slide()
	if frames == 0:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.play("idle")
		$"../CanvasLayer/Crank".spin = false
