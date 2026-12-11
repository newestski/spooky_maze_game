class_name PlayerStateWalk
extends PlayerStateBase

var speed: float = 0
const WALK_SPEED: float = 5
const RUN_SPEED: float = 7

#head bob
var bob_t: float = 0
var BOB_FREQ: float = 2
var BOB_AMP: float = 0.1


func on_physics_proccess(delta):
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (player.head.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if Input.is_action_pressed("sprint"):
		speed = RUN_SPEED
	else:
		speed = WALK_SPEED
	if direction:
		player.velocity.x = direction.x * speed
		player.velocity.z = direction.z * speed
	else:
		player.velocity.x = 0.0
		player.velocity.z = 0.0
	
	# Animate head bob
	bob_t += delta * player.velocity.length()
	var bob_pos = Vector3.ZERO
	bob_pos.y = sin(bob_t * BOB_FREQ) * BOB_AMP
	bob_pos.x = cos(bob_t * BOB_FREQ/2) * BOB_AMP
	player.camera.transform.origin = bob_pos
	
