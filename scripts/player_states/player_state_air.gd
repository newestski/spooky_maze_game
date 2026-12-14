class_name PlayerStateAir
extends PlayerStateBase

const AIR_ACCEL = 10
const MAX_SPEED = 10

func on_physics_proccess(delta):
	if player.is_on_wall_only():
		state_machine.change_state(get_state("PlayerStateWallRun"))
	
	# gravity
	player.velocity += player.get_gravity() * delta
	
	# air movement
	var input_vector: Vector3 =  get_input_vector() * AIR_ACCEL
	if input_vector != Vector3.ZERO:
		var potential_speed = (player.velocity + (input_vector*delta)).length()
		if potential_speed <= MAX_SPEED:
			player.velocity += input_vector * delta
		else:
			player.velocity = (player.velocity + input_vector * delta).normalized() * MAX_SPEED
	
	# checks for wall ru
	if player.is_on_wall_only():
		state_machine.change_state(get_state("PlayerStateWallRun"))
	
	# check for touching floor
	if player.is_on_floor():
		state_machine.change_state(get_state("PlayerStateWalk"))
	
