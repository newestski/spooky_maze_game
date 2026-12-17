extends Node


const PLAYER = preload("uid://c2evr5mhljqn1")
const PORT = 9998
var enet_peer = ENetMultiplayerPeer.new()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func create_server():
	upnp_setup()
	
	enet_peer.create_server(PORT)
	
	multiplayer.multiplayer_peer = enet_peer
	multiplayer.peer_connected.connect(add_player)
	multiplayer.peer_disconnected.connect(remove_player)
	
	add_player(multiplayer.get_unique_id())
	



func join_server(address: String):
	enet_peer.create_client(address, PORT)
	multiplayer.multiplayer_peer = enet_peer


func add_player(peer_id: int):
	var player = PLAYER.instantiate()
	player.name = str(peer_id)
	get_tree().get_first_node_in_group("world_root").add_child(player)
	print("Player "+str(peer_id)+" joined")


func remove_player(peer_id: int):
	var player = get_node_or_null(str(peer_id))
	if player:
		player.queue_free()


func upnp_setup():
	var upnp: UPNP = UPNP.new()
	
	var discover_result = upnp.discover()
	assert(discover_result == UPNP.UPNP_RESULT_SUCCESS, \
		"UPNP Discover Failed! Error %s" % discover_result)
	
	assert(upnp.get_gateway() and upnp.get_gateway().is_valid_gateway(), \
		"UPNP Invalid Gateway!")
	
	var map_result = upnp.add_port_mapping(PORT)
	assert(map_result == UPNP.UPNP_RESULT_SUCCESS, \
		"UPNP Port Mapping Failed! Error %s" % map_result)
	
	print("Success! Join Address: %s" % upnp.query_external_address())
	enet_peer.set_bind_ip(upnp.query_external_address())
	return upnp.query_external_address()
