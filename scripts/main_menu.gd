class_name MainMenu
extends PanelContainer

@onready var host_button: Button = $MarginContainer/VBoxContainer/HostButton
@onready var join_button: Button = $MarginContainer/VBoxContainer/JoinButton
@onready var address_line: LineEdit = $MarginContainer/VBoxContainer/AddressLine

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	host_button.pressed.connect(_host_button_pressed)
	join_button.pressed.connect(_join_button_pressed)


func _host_button_pressed():
	ServerManager.create_server()
	visible = false


func _join_button_pressed():
	ServerManager.join_server(address_line.text)
	visible = false
