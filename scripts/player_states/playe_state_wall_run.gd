class_name PlayerStateWallRun
extends PlayerStateBase

@onready var ray_cast: RayCast3D = $RayCast3D
var wall_normal: Vector3
var wall_up: Vector3
var wall_forward: Vector3

func on_enter_state(_previous_state):
	update_normal()


func on_exit_state(_next_state):
	player.head.unlean()


func on_physics_proccess(delta):
	update_normal()
	
	#sounds
	player.sound_manager.animate_foot_step_sfx.rpc(delta * player.velocity.length())
	
	# passive movement
	player.velocity = player.velocity.slide(wall_normal)
	player.velocity *= player.wall_friction
	player.velocity += Vector3(0, -(player.gravity * player.wall_gravity_coefficent), 0) * delta
	
	# player input
	var input_vector = get_input_vector()
	var parallel_input_vector = input_vector.slide(wall_normal)
	player.velocity += parallel_input_vector * player.wall_accel * delta
	
	# jump
	if Input.is_action_just_pressed("jump"):
		player.velocity += (wall_normal * player.wall_jump_strength).rotated(wall_normal.cross(wall_up), deg_to_rad(player.wall_jump_angle))
		player.velocity += player.velocity.normalized().project(wall_forward) * player.wall_jump_forward_boost
		state_machine.change_state(get_state("PlayerStateAir"))
		player.sound_manager.jump_sfx.rpc()
	
	# checks if landed on floor
	if player.is_on_floor():
		player.velocity += wall_normal * player.wall_bump_strength
		state_machine.change_state(get_state("PlayerStateWalk"))
	
	# checks if too slow
	if player.velocity.slide(Vector3.UP).length() < player.min_wall_run_speed_end:
		player.velocity += wall_normal * player.wall_bump_strength
		state_machine.change_state(get_state("PlayerStateAir"))


func update_normal():
	#get normal vector
	if player.is_on_wall_only():
		wall_normal = player.get_wall_normal()
	elif ray_cast.is_colliding():
		wall_normal = ray_cast.get_collision_normal()
	else:
		#bumps if not on wall
		player.velocity += wall_normal * player.wall_bump_strength
		state_machine.change_state(get_state("PlayerStateAir"))
		return
	
	#get axullery vectors
	wall_up = Vector3.UP.slide(wall_normal).normalized()
	wall_forward = wall_up.cross(wall_normal)
	if player.velocity.dot(wall_forward) < 0:
		wall_forward *= -1
	$RayCast3D2.target_position = wall_forward
	
	#update ray cast
	ray_cast.target_position = -wall_normal
	
	#do head lean animation
	player.head.lean_in_direction(wall_normal.cross(wall_up), 30)
	
	
