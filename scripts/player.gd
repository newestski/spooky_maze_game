class_name Player
extends CharacterBody3D

const SENSITIVITY: float = 0.003

@export var gravity: float = 9.8
@export var wall_gravity_coefficent: float = 0.7 #amount to multiply gravity by when on a wall

@export var walk_speed: float = 5
@export var run_speed: float = 7

@export var ground_accel: float = 25
@export var air_accel: float = 10
@export var wall_accel: float = 5

@export var ground_friction: float = 0.95
@export var wall_friction: float = 0.98

@export var jump_strength: float = 5
@export var wall_jump_strength: float = 6
@export var wall_jump_forward_boost: float = 4
@export var wall_jump_angle: float = 20

@export var fov_speed_change: float = 20
@export var wall_run_lean_angle: float = 15

@export var min_wall_run_speed_start: float = 5 #how fast you must be going to enter a wall run
@export var min_wall_run_speed_end: float = 3 #min speed to maintain a wall run

@onready var head: PlayerHead = $Head
@onready var camera: Camera3D = $Head/Camera3D


func _enter_tree():
	set_multiplayer_authority(str(name).to_int())


func _ready() -> void:
	if !is_multiplayer_authority(): return
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	camera.current = true


func _unhandled_input(event: InputEvent) -> void:
	if !is_multiplayer_authority(): return
	# camera movement
	if event is InputEventMouseMotion:
		head.look_in_direction(-event.relative.x * SENSITIVITY, -event.relative.y * SENSITIVITY)


func _physics_process(_delta: float) -> void:
	camera.fov = lerp(camera.fov, 75 + velocity.length()/run_speed * fov_speed_change, 0.1)
	move_and_slide()
