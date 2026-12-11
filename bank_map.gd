extends Node2D

@onready var panel = $CanvasLayer / Panel
@onready var label = $CanvasLayer / Panel / Label
@onready var guard = $Guard
@onready var score_label = $CanvasLayer / Score
@onready var chaos_bar = $CanvasLayer / Chaos_meter
@onready var guards = [$"Guard1", $"Guard2", $"Guard3", $"Guard4", $"Guard5", $"Guard6"]
var timer = 0.0

var dialogue = ["Robber: Can I rob the bank?", "Guard: Absolutely not!", "Robber: well that was dumb.."]

func _process(delta):
	timer += delta
	if timer >= 2.0:
		Global.chaos += 2
		timer = 0.0
	spawn_g()
	score_label.text = "MONEY: $" + str(Global.score)
	chaos_bar.value = Global.chaos

func _ready():
	for i in range(guards.size()):
		guards[i].visible = false
		guards[i].set_physics_process(false)
	Global.score = 0
	Global.chaos = 0
	panel.visible = true
	_start_dialogue()



func _start_dialogue():
	guard.can_chase = false
	for line in dialogue:
		label.text = line
		await get_tree().create_timer(2).timeout

	panel.visible = false
	guard.can_chase = true

func spawn_g():
	guards = [$"Guard1", $"Guard2", $"Guard3", $"Guard4", $"Guard5", $"Guard6"]
	for i in range(5):
		if Global.chaos >= (i + 1) * 20:
			guards[i].visible = true
			guards[i].set_physics_process(true)
