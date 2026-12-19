class_name PlayerStateBase
extends Node3D

@onready var state_machine: PlayerStateMachine = get_parent()
@onready var player: Player = state_machine.player
var is_active: bool


# finds a sibling state of the spesified type. used for switching states
func get_state(type: String) -> PlayerStateBase:
	for state in state_machine.state_list:
		if state.name == type:
			return state
	printerr("No state found of type " + type)
	return null


func get_input_vector() -> Vector3:
	var input_dir := Input.get_vector("move_left", "move_right", "move_forward", "move_backward")
	var direction := (player.head.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	var move_vector = Vector3.ZERO
	if direction:
		move_vector.x = direction.x
		move_vector.z = direction.z
	return move_vector


func _ready() -> void:
	state_machine = get_parent()


func _physics_process(delta: float) -> void:
	if is_active and player.is_multiplayer_authority():
		on_physics_proccess(delta)


func on_enter_state(_last_state):
	pass


func on_exit_state(_next_state):
	pass


func on_physics_proccess(_delta):
	pass
