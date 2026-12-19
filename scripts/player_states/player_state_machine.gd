class_name PlayerStateMachine
extends Node3D

@export var player: Player
@export var active_state: PlayerStateBase
var last_state: PlayerStateBase
var state_list: Array[PlayerStateBase]

func _physics_process(_delta: float) -> void:
	pass
	# print(active_state.name)


func _ready() -> void:
	generate_state_list()
	active_state.is_active = true
	active_state.on_enter_state(null)


func generate_state_list():
	state_list.clear()
	for child in get_children():
		if child is PlayerStateBase:
			state_list.append(child)


func change_state(new_state: PlayerStateBase):
	active_state.is_active = false
	active_state.on_exit_state(new_state)
	
	last_state = active_state
	active_state = new_state
	
	active_state.is_active = true
	active_state.on_enter_state(last_state)
