extends CharacterBody2D

@onready var player_ani = $AnimatedSprite2D
@export var player_speed: = 130
@export var bob_ani: = SpriteFrames
@export var rob_ani: = SpriteFrames
@export var caleb_ani: = SpriteFrames

func _physics_process(delta):
	var dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")

	velocity = dir * player_speed

	move_and_slide()

	change_ani()

func _ready():
	select_char(Global.sel_char)

func change_ani():
	if velocity == Vector2.ZERO:
		player_ani.play("idle")
		return

	if velocity.x > 0:
		player_ani.flip_h = false

	elif velocity.x < 0:
		player_ani.flip_h = true

	player_ani.play("run")

func select_char(character):
	if character == "Bob":
		player_ani.sprite_frames = bob_ani

	elif character == "Rob":
		player_ani.sprite_frames = rob_ani

	elif character == "Caleb":
		player_ani.sprite_frames = caleb_ani

	player_ani.play("idle")
	player_ani.flip_h = false
