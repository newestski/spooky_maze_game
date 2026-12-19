class_name HeadsUpDisplay
extends Control

var local_player: Player
var multiplayer_spawner: MultiplayerSpawner

@onready var speed_label: Label = $SpeedLabel
@onready var progress_bar: ProgressBar = $ProgressBar
@onready var server_address_label: Label = $ServerAddressLabel

# Called when the node enters the scene tree for the first time.


func _ready() -> void:
	multiplayer_spawner = get_tree().get_first_node_in_group("multiplayer_spawner")
	multiplayer_spawner.spawned.connect(set_local_player)


func set_local_player(_node):
	var players = get_tree().get_nodes_in_group("player")
	for any_player in players:
		if any_player.name == str(multiplayer.get_unique_id()):
			local_player = any_player


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(_delta: float) -> void:
	if local_player:
		speed_label.text = "Speed: "+str(round(local_player.velocity.length()*10)/10)
		progress_bar.value = local_player.health
		visible = true
		server_address_label.text = ServerManager.server_code
		if Input.is_action_pressed("debug_view"):
			server_address_label.visible = true
		else:
			server_address_label.visible = false
	else:
		visible = false
