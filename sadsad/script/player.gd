extends KinematicBody2D
var speed = 150
var grv = 900
var velocity = Vector2.ZERO
var jump =  -350
func _physics_process(delta):
	velocity.y += grv * delta
	if Input.is_action_pressed("ui_right"):
		velocity.x = speed
		$AnimatedSprite.flip_h = false
		$AnimatedSprite.play("run")
	elif Input.is_action_pressed("ui_left"):
		velocity.x = -speed
		$AnimatedSprite.flip_h = true
		$AnimatedSprite.play("run")
	else:
		velocity.x = 0
		$AnimatedSprite.play("idle")
	if Input.is_action_just_pressed("ui_up") and is_on_floor():
		velocity.y = jump
	if not is_on_floor():
		$AnimatedSprite.play("jump")
	velocity = move_and_slide(velocity, Vector2.UP)
	
	
	pass
