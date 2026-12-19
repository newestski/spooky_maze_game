class_name PlayerStateAir
extends PlayerStateBase

var wall_run_cooldown_timer: float = 0

func on_enter_state(last_state):
	if last_state is PlayerStateWallRun:
		wall_run_cooldown_timer = player.wall_run_cooldown


func on_physics_proccess(delta):
	# gravity
	player.velocity += player.get_gravity() * delta
	
	# air movement
	var max_speed: float = 0
	if Input.is_action_pressed("sprint"):
		max_speed = player.run_speed
	else:
		max_speed = player.walk_speed
	var input_vector: Vector3 =  get_input_vector() * player.air_accel
	if input_vector != Vector3.ZERO:
		var potential_speed = (player.velocity + (input_vector*delta)).length()
		if potential_speed <= max_speed or potential_speed <= player.velocity.length():
			player.velocity += input_vector * delta
		else:
			player.velocity = (player.velocity + input_vector * delta).normalized() * player.velocity.length()
	
	# checks for wall run
	wall_run_cooldown_timer -= delta
	if player.is_on_wall_only() and player.velocity.slide(player.get_wall_normal()).slide(Vector3.UP).length() >= player.min_wall_run_speed_start and wall_run_cooldown_timer <= 0:
		player.sound_manager.wall_run_sound.play()
		state_machine.change_state(get_state("PlayerStateWallRun"))
	
	# check for touching floor
	if player.is_on_floor():
		state_machine.change_state(get_state("PlayerStateWalk"))
	
