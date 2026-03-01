extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const MAX_JUMPS = 2

@onready var player_ui: AnimatedSprite2D = $AnimatedSprite2D

var jump_count = 0

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jump_count = 0

	if Input.is_action_just_pressed("ui_accept") and jump_count < MAX_JUMPS:
		velocity.y = JUMP_VELOCITY
		jump_count += 1

	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	update_animation(direction)

func update_animation(direction):
	if direction != 0:
		player_ui.play("run")
	else:
		player_ui.play("idle")

	if direction > 0:
		player_ui.flip_h = false
	elif direction < 0:
		player_ui.flip_h = true
