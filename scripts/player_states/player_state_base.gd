class_name PlayerStateBase
extends Node3D

var player: Player
var active: bool

func _ready() -> void:
	player = get_parent()


func _physics_process(delta: float) -> void:
	on_physics_proccess(delta)


func enter_state():
	pass


func exit_state():
	pass


func on_physics_proccess(delta):
	pass
