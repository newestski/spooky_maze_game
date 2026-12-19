extends Node

const DRONE = preload("uid://cwfc7uakclh3u")
const PLAYER = preload("uid://c2evr5mhljqn1")
const PORT = 9998

var heads_up_display: HeadsUpDisplay
var multiplayer_spawner: MultiplayerSpawner
var enet_peer = ENetMultiplayerPeer.new()
var upnp: UPNP
var server_code: String = "Generating..."
var connection_status: String
var connection_error: String

const AtyhaMultiplayer := preload("res://addons/atyha/atyha_multiplayer.gd")
const APP_ID := "my-game-3f9a6c1e7t2d4a80"
const Lister := preload("res://addons/atyha/lister.gd")

var net := AtyhaMultiplayer.new()
var lister := Lister.new()

signal rooms_updated


func _ready() -> void:
	heads_up_display = get_tree().get_first_node_in_group("heads_up_display")
	multiplayer_spawner = get_tree().get_first_node_in_group("multiplayer_spawner")
	
	add_child(net)
	net.room_opened.connect(func(code): 
		server_code = code
		print(code)
		)     # host
	net.join_failed.connect(func(error, reason): 
		print(error, " ", reason))
	net.log_line.connect(func(text): print(text))
	
	
	# Room list code (unfinished)
	lister.changed.connect(func(): show(lister.rooms()))   # [{code, name, players, max, password, pow, seen_ms}]
	lister.open(APP_ID)
	# every frame: lister.poll(); join a room with net.join_game(APP_ID, room.code)


func _process(_delta: float) -> void:
	lister.poll()


func show(rooms):
	rooms_updated.emit()
	print(rooms)


func host() -> void:
	net.host_game(APP_ID, {"max_players": 4, "protocol": "1"})
	
	# tells host to instance player (multiplayer spawner only syncs if the host instances things)
	add_player.rpc_id(1, multiplayer.get_unique_id())
	heads_up_display.set_local_player.call_deferred(self)



func join(code: String) -> void:
	net.join_game(APP_ID, code, {"protocol": "1"})
	server_code = code
	await net.joined
	
	# tells host to instance player (multiplayer spawner only syncs if the host instances things)
	add_player.rpc_id(1, multiplayer.get_unique_id())



@rpc("any_peer", "call_local")
func add_player(peer_id: int):
	var player: Player = PLAYER.instantiate()
	player.name = str(peer_id)
	get_tree().get_first_node_in_group("world_root").add_child(player)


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
