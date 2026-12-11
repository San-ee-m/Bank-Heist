extends Node2D

func _ready():
	$Label.text = """You Win!!!
	
	Money stolen: """ + str(Global.score)


func _on_button_pressed():
	get_tree().change_scene_to_file("res://menu.tscn")
