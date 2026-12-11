class_name PlayerStateAir
extends PlayerStateBase


func on_physics_proccess(delta):
	player.velocity += player.get_gravity()
