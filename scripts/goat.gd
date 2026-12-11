extends CharacterBody2D

const SPEED = 150.0
const JUMP_VELOCITY = 400.0


func set_hoof_is_disabled(value:bool):
	$LeftHoof.disabled=value
	$RightHoof.disabled=value

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity+=get_gravity()*delta
		rotation=move_toward(rotation,0,delta/2)
	else:
		if $RayCast2D.is_colliding() and $RayCast2D2.is_colliding():
			rotation=lerp(rotation,($RayCast2D2.get_collision_point()-$RayCast2D.get_collision_point()).angle(), 20*delta)
		elif $RayCast2D.is_colliding():
			rotation=lerp(rotation,(Vector2(0,INF)-$RayCast2D.get_collision_point()).angle(), 10*delta)
		else:
			rotation=lerp(rotation,($RayCast2D2.get_collision_point()-Vector2(0,INF)).angle(), 10*delta)
			
		velocity.x= lerp(velocity.x,0.,15*delta)
		var direction := Input.get_axis("left", "right")
		if direction:
			velocity= lerp(velocity.x,direction*SPEED,15*delta)*Vector2.from_angle(rotation)*abs($Sprite2D.scale.x)
			get_tree().create_tween().tween_property($Sprite2D, "scale", Vector2(direction,1), 0.5)
		if Input.is_action_just_pressed("up"):
			velocity+=JUMP_VELOCITY*Vector2.from_angle(rotation-PI/2)
		set_hoof_is_disabled(abs(rotation) > PI/4 and (not $RayCast2D.is_colliding() or not $RayCast2D2.is_colliding()))

	
	move_and_slide()
