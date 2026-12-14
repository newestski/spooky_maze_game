class_name Player
extends CharacterBody3D

var speed: float = 5.0
const WALK_SPEED: float = 10
const RUN_SPEED: float = 15
const JUMP_VELOCITY: float = 4.5
const SENSITIVITY: float = 0.003

#head bob
const BOB_FREQ: float = 2.0
const BOB_AMP: float = 0.08
var bob_t: float = 0

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Head/Camera3D


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _unhandled_input(event: InputEvent) -> void:
	# camera movement
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * SENSITIVITY)
		camera.rotate_x(-event.relative.y * SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90),deg_to_rad(90))


func _physics_process(_delta: float) -> void:
	move_and_slide()
