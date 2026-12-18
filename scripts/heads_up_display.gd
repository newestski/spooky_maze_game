class_name HeadsUpDisplay
extends Control

var local_player: Player
var multiplayer_spawner: MultiplayerSpawner

@onready var speed_label: Label = $SpeedLabel
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var server_address_label: Label = $ServerAddressLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	ServerManager.self_connected.connect(set_local_player)


func set_local_player():
	var players = get_tree().get_nodes_in_group("player")
	for any_player in players:
		if any_player.name == str(multiplayer.get_unique_id()):
			local_player = any_player
	if multiplayer.get_unique_id() == 1:
		server_address_label.text = "UPNP: " + str(ServerManager.server_address) + "\nIP: " + str(IP.get_local_addresses()[1])


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if local_player:
		speed_label.text = "Speed: "+str(round(local_player.velocity.length()*10)/10)
		progress_bar.value = local_player.health
		visible = true
		if Input.is_action_pressed("debug_view"):
			server_address_label.visible = true
		else:
			server_address_label.visible = false
	else:
		visible = false
