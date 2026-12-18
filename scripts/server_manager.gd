extends Node

const DRONE = preload("uid://cwfc7uakclh3u")
const PLAYER = preload("uid://c2evr5mhljqn1")
const PORT = 9998

var heads_up_display: HeadsUpDisplay
var multiplayer_spawner: MultiplayerSpawner
var enet_peer = ENetMultiplayerPeer.new()
var upnp: UPNP
var server_address: String = ""

signal self_connected
signal player_connected


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	heads_up_display = get_tree().get_first_node_in_group("heads_up_display")
	multiplayer_spawner = get_tree().get_first_node_in_group("multiplayer_spawner")


func create_server():
	
	enet_peer.create_server(PORT)
	
	multiplayer.multiplayer_peer = enet_peer
	multiplayer.peer_connected.connect(add_player)
	multiplayer.peer_disconnected.connect(remove_player)
	multiplayer.server_disconnected.connect(server_disconnected)
	
	add_player(multiplayer.get_unique_id())
	
	self_connected.emit.call_deferred()
	
	upnp_setup()



func join_server(address: String):
	enet_peer.create_client(address, PORT)
	multiplayer.multiplayer_peer = enet_peer
	
	await multiplayer_spawner.spawned
	
	self_connected.emit.call_deferred()


func add_player(peer_id: int):
	var player: Player = PLAYER.instantiate()
	player.name = str(peer_id)
	get_tree().get_first_node_in_group("world_root").add_child(player)
	
	player_connected.emit()
	heads_up_display.set_local_player()


func remove_player(peer_id: int):
	var player = get_node_or_null(str(peer_id))
	if player:
		player.queue_free()


@rpc("call_local", "any_peer")
func spawn_drone(spawn_positon: Vector3):
	if not multiplayer.get_unique_id() == 1:
		return
	var drone: Drone = DRONE.instantiate()
	drone.position = spawn_positon
	get_tree().get_first_node_in_group("world_root").add_child(drone, true)


@rpc("call_local", "any_peer")
func despawn(entity):
	if not multiplayer.get_unique_id() == 1:
		return
	entity.queue_free()


func server_disconnected():
	upnp.delete_port_mapping(PORT)


func upnp_setup():
	upnp = UPNP.new()
	
	var discover_result = upnp.discover()
	assert(discover_result == UPNP.UPNP_RESULT_SUCCESS, \
		"UPNP Discover Failed! Error %s" % discover_result)
	
	assert(upnp.get_gateway() and upnp.get_gateway().is_valid_gateway(), \
		"UPNP Invalid Gateway!")
	
	var map_result = upnp.add_port_mapping(PORT)
	assert(map_result == UPNP.UPNP_RESULT_SUCCESS, \
		"UPNP Port Mapping Failed! Error %s" % map_result)
	
	print("Success! Join Address: %s" % upnp.query_external_address())
	
	server_address = upnp.query_external_address()
