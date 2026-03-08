extends CharacterBody2D
signal zoom_requested
const SPEED = 120.0
const JUMP_VELOCITY = -240.0
const MAX_JUMPS = 2
@onready var player_ui: AnimatedSprite2D = $AnimatedSprite2D
var jump_count = 0
var is_casting = false

func _input(event):
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_SLASH:
			velocity.y = JUMP_VELOCITY
			emit_signal("zoom_requested")

func _physics_process(delta: float) -> void:
	if is_casting:
		velocity = Vector2.ZERO
		move_and_slide()
		update_animation(0)
		return
		
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		jump_count = 0
		
	if Input.is_action_just_pressed("ui_accept") and jump_count < MAX_JUMPS:
		velocity.y = JUMP_VELOCITY
		jump_count += 1

	var direction := 0
	if Input.is_key_pressed(KEY_A):
		direction -= 1
	if Input.is_key_pressed(KEY_D):
		direction += 1
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	update_animation(direction)

func update_animation(direction):
	var anim = "idle"
	if not is_on_floor():
		if direction != 0:
			anim = "jump_run"
		else:
			anim = "jump"
	else:
		if direction != 0:
			anim = "run"
		else:
			anim = "idle"
	if player_ui.animation != anim:
		player_ui.play(anim)
	player_ui.flip_h = direction < 0
