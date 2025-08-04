extends CharacterBody2D


#const SPEED = 130.0
#const JUMP_VELOCITY = -300.0

@export var SPEED = 130.0
@export var JUMP_VELOCITY = -300.0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity");
var can_move := true
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	if can_move:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY

		# Get the input direction and handle the movement/deceleration.
		# As good practice, you should replace UI actions with custom gameplay actions.
		
		#if we press left, direction = -1, if right direction = 1, else if nothing direction = 0
		var direction := Input.get_axis("move_left", "move_right") 
		
			#Flip the sprite
		if direction > 0:
			animated_sprite.flip_h = false
		elif direction < 0:
			animated_sprite.flip_h = true
			
		#Play animations
		if is_on_floor():
			if direction == 0:
				animated_sprite.play("idle")
			else:
				animated_sprite.play("run")
		else:
			animated_sprite.play("jump")
		
		#Apply the movement
		if direction:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
	else:
		velocity.x = 0 #stop moving

	move_and_slide()

func set_can_move(value: bool) -> void:
	can_move = value
	
func apply_bounce(force: float) -> void:
	velocity.y = force
