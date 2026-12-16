class_name Player
extends CharacterBody3D

var speed: float = 5.0
const SENSITIVITY: float = 0.003

#head bob
const BOB_FREQ: float = 2.0
const BOB_AMP: float = 0.08
var bob_t: float = 0

@onready var head: Node3D = $Head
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
		head.rotate_y(-event.relative.x * SENSITIVITY)
		camera.rotate_x(-event.relative.y * SENSITIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90),deg_to_rad(90))


func _physics_process(_delta: float) -> void:
	move_and_slide()
