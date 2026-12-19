class_name PlayerStateWalk
extends PlayerStateBase

var max_speed: float = 0



func on_physics_proccess(delta):
	
	#do movement
	if Input.is_action_pressed("sprint"):
		max_speed = player.run_speed
	else:
		max_speed = player.walk_speed
	var input_vector: Vector3 =  get_input_vector() * player.ground_accel
	if input_vector == Vector3.ZERO or player.velocity.length() >= max_speed:
		player.velocity *= player.ground_friction
	else:
		var potential_speed = (player.velocity + (input_vector*delta)).length()
		if potential_speed <= max_speed:
			player.velocity += input_vector * delta
		else:
			player.velocity = (player.velocity + input_vector * delta).normalized() * player.velocity.length()
	
	#head bob
	player.head.animate_head_bob(delta * player.velocity.length())
	
	#foot step sfx
	player.sound_manager.animate_foot_step_sfx.rpc(delta * player.velocity.length())
	
	#do jump
	if Input.is_action_just_pressed("jump"):
		player.sound_manager.jump_sfx.rpc()
		player.velocity += Vector3(0, player.jump_strength, 0)
		state_machine.change_state(get_state("PlayerStateAir"))
	
	if !player.is_on_floor():
		state_machine.change_state(get_state("PlayerStateAir"))
