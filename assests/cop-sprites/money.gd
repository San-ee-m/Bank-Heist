extends Area2D
var can_collect = true
func _ready():
	body_entered.connect(_if_something_touch)
	
	
func _if_something_touch(le_something):
	if le_something.is_in_group("player") and can_collect:
		can_collect = false
		Global.score += 10
		Global.chaos += 2
		respawn()
	
func respawn():
	hide()
	set_deferred("monitoring",false)
	
	await get_tree().create_timer(10).timeout
	
	show()
	monitoring = true
	
	await get_tree().physics_frame
	
	while not get_overlapping_bodies().is_empty():
		await get_tree().physics_frame
	
	can_collect = true
