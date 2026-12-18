class_name HealthBar
extends Sprite3D

@onready var parent = get_parent()
@onready var progress_bar: ProgressBar = $SubViewport/VBoxContainer/ProgressBar
@onready var name_label: Label = $SubViewport/VBoxContainer/NameLabel

func _ready():
	pass


func _physics_process(_delta: float) -> void:
	if parent is Entity:
		progress_bar.value = parent.health
		if parent is Player:
			assign_name(parent.username)


func assign_name(username: String):
	name_label.text = username
