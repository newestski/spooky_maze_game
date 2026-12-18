class_name Drone
extends Entity

@onready var hitbox: Area3D = $Hitbox

const DAMAGE: float = 20.0
const ACCEL: float = 20.0


func _ready() -> void:
	hitbox.area_entered.connect(_on_hit)


func _physics_process(delta: float) -> void:
	if get_closest_player():
		velocity += (get_closest_player().position - position).normalized() * ACCEL * delta
	if is_on_wall():
		velocity = velocity.slide(get_wall_normal())
	move_and_slide()


func _on_hit(body):
	print(body)
	if body.get_parent() is Player:
		body.get_parent().damage.rpc_id(body.get_multiplayer_authority(), DAMAGE)


func on_death():
	ServerManager.despawn(self)


func get_closest_player():
	var players = get_tree().get_nodes_in_group("player")
	var current_best_dis: float = 1000
	var current_best_player: Player 
	for player in players:
		var distance_score = (position - player.position).length()
		if distance_score < current_best_dis:
			current_best_dis = distance_score
			current_best_player = player
	return current_best_player
