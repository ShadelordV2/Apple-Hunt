extends CharacterBody2D
@export var audio_stream_player_2d: AudioStreamPlayer2D
@export var animated_sprite_2d: AnimatedSprite2D
var _double_jump_available = true

const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	elif is_on_floor() or is_on_wall_only():
		_double_jump_available = true

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		animated_sprite_2d.play("jumping")
		audio_stream_player_2d.play()
	elif Input.is_action_just_pressed("jump") and not is_on_floor() and _double_jump_available == true:
		velocity.y = JUMP_VELOCITY
		animated_sprite_2d.play("double_jumping")
		audio_stream_player_2d.play()
		_double_jump_available = false
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		if velocity.y == 0:
			animated_sprite_2d.play("running")
		if velocity.x > 0:
			animated_sprite_2d.flip_h = false
		elif velocity.x < 0:
			animated_sprite_2d.flip_h = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if velocity.x  == 0 and velocity.y ==0:
		animated_sprite_2d.play("idle")
	if velocity.y > 0:
		animated_sprite_2d.play("falling")
	if is_on_wall_only():
		_double_jump_available = true
		animated_sprite_2d.play("wall_jumping")
		velocity.y = velocity.y / 1.5

	move_and_slide()
