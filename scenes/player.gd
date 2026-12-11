extends Node2D


const SPEED = 150.0
const JUMP_VELOCITY = -400.0

func set_hoof_is_disabled(value:bool):
	$Body/LeftHoof.disabled=value
	$Body/RightHoof.disabled=value

func _physics_process(delta: float) -> void:
	position=$Body.position
	set_hoof_is_disabled($Body.rotation > PI/4 or $Body.rotation < PI/4)

	if Input.is_action_just_pressed("up"):
		$Body.apply_central_impulse(Vector2.UP.rotated($Body.rotation)*$Body.mass)
		
	#var direction := Input.get_axis("left", "right")
	#if direction:
		#position += Vector2(direction,0) * SPEED * delta;
