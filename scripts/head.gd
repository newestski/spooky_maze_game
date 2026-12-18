class_name PlayerHead
extends Node3D

#manages all of the looking that player does + head bob and lean

@onready var camera: Camera3D = $Camera3D
@onready var look_cast: RayCast3D = $Camera3D/LookCast

var target_look_dir: Vector2
var lean_amount: float = 30
var lean_dir: Vector3
var look_vector: Vector3

#head bob
const BOB_FREQ: float = 2.0
const BOB_AMP: float = 0.05
var bob_t: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#sets look direction
	rotation.y = lerp(rotation.y, target_look_dir.x, 0.8)
	camera.rotation.x = lerp(camera.rotation.x, target_look_dir.y, 0.8)
	camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-90),deg_to_rad(90))
	look_vector = -Vector3(sin(rotation.y),0,cos(rotation.y)).normalized()
	#lean
	rotation.z = lerp(rotation.z, deg_to_rad(lean_amount)*lean_dir.dot(look_vector), 0.1)
	
	#head bob
	camera.position.y = sin(bob_t*BOB_FREQ) * BOB_AMP


#called by Player to update look target_look_direction
#x is left/right, y is up/down 
func look_in_direction(x,y):
	target_look_dir.x += x
	target_look_dir.y += y


#increases distance through head bob animation by t
func animate_head_bob(t):
	bob_t += t


#sets new lean direction
func lean_in_direction(lean_axis: Vector3, lean_angle: float):
	lean_dir = lean_axis
	lean_amount = lean_angle


func unlean():
	lean_amount = 0
