extends Area2D

func _ready():
	body_entered.connect(if_pl_exit)

func if_pl_exit(player):
	if player.is_in_group("player"):
		if Global.score > 0:
			get_tree().change_scene_to_file("res://win.tscn")
