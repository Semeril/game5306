extends CharacterBody2D


const SPEED = 150.0
const JUMP_VELOCITY = 300.0


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta
	else:
		rotation = lerp(rotation, get_floor_angle(), .8)

	if Input.is_action_just_pressed("up") and is_on_floor():
		velocity = JUMP_VELOCITY * get_floor_normal()

	var direction := Input.get_axis("left", "right")
	if direction:
		velocity.x = direction * SPEED
		$Sprite2D.scale.x = 1 if direction>0 else -1 
	else:
		velocity.x = lerp(velocity.x, 0., .9)

	move_and_slide()
