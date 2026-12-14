class_name PlayerStateWallRun
extends PlayerStateBase

const FRICTION = 0.98
const GRAVITY = 4
const MOVE_SPEED = 7
const JUMP_STRENGTH = 6
const JUMP_ANGLE = 20
const JUMP_FORWARD_BOOST = 2

@onready var ray_cast: RayCast3D = $RayCast3D
var wall_normal: Vector3
var wall_up: Vector3
var wall_forward: Vector3

func on_enter_state():
	print("WALLRUN")
	update_normal()
	

func on_physics_proccess(delta):
	update_normal()
	
	# passive movement
	player.velocity = player.velocity.slide(wall_normal)
	player.velocity *= FRICTION
	player.velocity += Vector3(0, -GRAVITY, 0) * delta
	
	# player input
	var input_vector = get_input_vector()
	var parallel_input_vector = input_vector.slide(wall_normal)
	player.velocity += parallel_input_vector * MOVE_SPEED * delta
	
	# jump
	if Input.is_action_just_pressed("jump"):
		player.velocity += (wall_normal * JUMP_STRENGTH).rotated(wall_normal.cross(wall_up), deg_to_rad(JUMP_ANGLE))
		player.velocity += player.velocity.normalized().project(wall_forward) * JUMP_FORWARD_BOOST
		print(player.velocity)
		state_machine.change_state(get_state("PlayerStateAir"))
	
	# checks if landed on floor
	if player.is_on_floor():
		state_machine.change_state(get_state("PlayerStateWalk"))


func update_normal():
	#get normal vector
	if player.is_on_wall_only():
		wall_normal = player.get_wall_normal()
	elif ray_cast.is_colliding():
		wall_normal = ray_cast.get_collision_normal()
	else:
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
		
		
		
		
