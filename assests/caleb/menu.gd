extends Control

func _ready():
	$VBoxContainer/start.pressed.connect(on_start_pressed)
	

func on_start_pressed():
	get_tree().change_scene_to_file("res://character_selection.tscn")
