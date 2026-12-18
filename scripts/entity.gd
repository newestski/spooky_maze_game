class_name Entity
extends CharacterBody3D

@export var health: float = 100


@rpc("any_peer", "call_local")
func damage(amount):
	health -= amount
	print(self.name+" damaged. health = "+ str(health))
	if health <= 0:
		on_death()


func on_death():
	pass
