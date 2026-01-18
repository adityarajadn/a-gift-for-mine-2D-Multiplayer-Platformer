extends CharacterBody2D
class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var direction := 0
var isInteract := false
var hasCheese := false
var haveHead := false

@onready var body: Node2D = $body
@onready var animation_player: AnimationPlayer = $body/AnimationPlayer
@onready var head_2: Sprite2D = $body/torso/hand/head2

signal interact
signal giveCheese

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Movement
	direction = Input.get_axis("move_left", "move_right")

	if direction:
		velocity.x = direction * SPEED
		if not isInteract:
			animation_player.play("walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		if not isInteract:
			animation_player.play("idle")

	check_flip()
	check_head()
	move_and_slide()

func _input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("interact") and not isInteract:
		start_interact()

func start_interact() -> void:
	isInteract = true
	animation_player.play("interact")
	await animation_player.animation_finished
	emit_signal("interact")
	isInteract = false

func check_flip() -> void:
	if direction > 0:
		body.scale.x = 1
	elif direction < 0:
		body.scale.x = -1

func check_head() -> void:
	head_2.visible = haveHead
