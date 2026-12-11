extends Control

func on_bob_pressed():
	Global.sel_char = "Bob"
func on_rob_pressed():
	Global.sel_char = "Rob"
func on_caleb_pressed():
	Global.sel_char = "Caleb"


func _on_start_heist_pressed():
	get_tree().change_scene_to_file("res://bank_map.tscn")
