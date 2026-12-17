class_name HeadsUpDisplay
extends Control

var player: Player

@onready var speed_label: Label = $SpeedLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if player:
		speed_label.text = "Speed: "+str(round(player.velocity.length()*10)/10)
