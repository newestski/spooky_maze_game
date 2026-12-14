class_name PlayerStateWalk
extends PlayerStateBase

var speed: float = 0
const WALK_SPEED: float = 5
const WALK_ACEL: float = 100
const RUN_SPEED: float = 7
const RUN_ACEL: float = 100
const FRICTION: float = 0.9
const JUMP_STRENGTH: float = 4

#head bob
var bob_t: float = 0
var BOB_FREQ: float = 2
var BOB_AMP: float = 0.1


func on_physics_proccess(delta):
	
	#do movement
	if Input.is_action_pressed("sprint"):
		speed = RUN_SPEED
	else:
		speed = WALK_SPEED
	var input_vector: Vector3 = get_input_vector() * speed
	if input_vector == Vector3.ZERO:
		player.velocity *= FRICTION
	else:
		player.velocity = input_vector
	
	#do jump
	if Input.is_action_just_pressed("jump"):
		player.velocity += Vector3(0, JUMP_STRENGTH, 0)
		state_machine.change_state(get_state("PlayerStateAir"))
	
	if !player.is_on_floor():
		state_machine.change_state(get_state("PlayerStateAir"))
