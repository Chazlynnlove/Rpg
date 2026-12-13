extends CharacterBody2D

const max_speed = 300
const accel = 600
const friction = 600
var frames = 0

var input = Vector2.ZERO
@onready var crank = $"../CanvasLayer/Crank"

func _ready() -> void:
	crank.max_track_reached.connect(_on_crank_finished)

func _on_crank_finished() -> void:
	frames = 100

func _physics_process(delta: float) -> void:
	player_movement(delta)

func get_input() -> Vector2:
	input.x = int(Input.is_action_pressed("right")) - int(Input.is_action_pressed("left"))
	input.y = int(Input.is_action_pressed("down")) - int(Input.is_action_pressed("up"))
	return input.normalized()

func player_movement(delta: float) -> void:
	input = get_input()

	if frames > 0:
		frames -= 1
		if input == Vector2.ZERO:
			$AnimatedSprite2D.play("idle")
			velocity = velocity.move_toward(Vector2.ZERO, friction * delta)
		else:
			if input.x > 0:
				$AnimatedSprite2D.play("walk 1")
			elif input.x < 0:
				$AnimatedSprite2D.play("walk 2")
			velocity = velocity.move_toward(input * max_speed, accel * delta)
		move_and_slide()
	else:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.play("idle")
		crank.spin = false


func _on_crank_max_track_reached() -> void:
	pass # Replace with function body.
