extends CharacterBody2D


@onready var anim = $AnimationPlayer
@onready var timer = $Timer
@onready var timer_2 = $Timer2
@onready var facing = $Facing
@onready var timer_3 = $Timer3


const SPEED = 600.0
const JUMP_VELOCITY = -700.0
var movementAllowed = true
var dodgeAllowed = true
var swordSwing = false


func _physics_process(delta):
	
	
	
	
	if is_on_floor() and timer_2.is_stopped():
		dodgeAllowed = true
	
	if not is_on_floor():
		if Input.is_action_pressed("down"):
			velocity += get_gravity() * delta * 10
		elif velocity.y > 0:
			velocity += get_gravity() * delta * 1.5
		else:
			velocity += get_gravity() * delta
	
	if movementAllowed:
		# Handle jump.
		if Input.is_action_just_pressed("jump") and is_on_floor():
			velocity.y = JUMP_VELOCITY
		var direction = Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			if swordSwing == false:
				facing.scale.x = sign(direction)
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	
	if Input.is_action_just_pressed("attack"):
		swordSwing = true
		timer_3.start()
		anim.play("Swing")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
		
	var direction = Input.get_axis("ui_left", "ui_right")
	if Input.is_action_just_pressed("dodge") and dodgeAllowed:
		movementAllowed = false
		dodgeAllowed = false
		timer.start()
		timer_2.start()
		velocity.x = 2000 * direction 
		var vertical = Input.get_axis("jump", "ui_down")
		velocity.y = 1000 * vertical
	move_and_slide()

func _on_timer_timeout():
	movementAllowed = true
	
func _on_timer_3_timeout():
	swordSwing = false
