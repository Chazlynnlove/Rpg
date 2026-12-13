extends CharacterBody2D

const max_speed = 300
const accel = 600
const friction = 600

var input = Vector2.ZERO

func _physics_process(delta):
	player_movement(delta)

func get_input():
	input.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	input.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	return input.normalized()
	
func player_movement(delta):
	input = get_input()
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
	move_and_slide()
