extends CharacterBody2D

@export var speed: = 65.0
var player: CharacterBody2D
@onready var guard_ani: AnimatedSprite2D = $AnimatedSprite2D
@export var caught: = 13.0
var can_chase: = true

func _ready():
	player = get_tree().get_first_node_in_group("player")

func _physics_process(delta):
	if not can_chase or player == null:
		velocity = Vector2.ZERO
		return
	var dir = global_position.direction_to(player.global_position)
	velocity = dir * speed
	move_and_slide()
	change_ani()
	if global_position.distance_to(player.global_position) < caught:
		get_tree().change_scene_to_file("res://game_over.tscn")

func change_ani():
	if velocity == Vector2.ZERO:
		guard_ani.play("idle")
	if velocity.x > 0:
		guard_ani.flip_h = false

	elif velocity.x < 0:
		guard_ani.flip_h = true

	guard_ani.play("run")
