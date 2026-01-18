extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var direction := 0
var isInteract := false
var isAlive := false
var hasInteracted := false
var player_in_range := false
var isShoot := false
var canShoot := true

var player_ref: Player

@onready var body: Node2D = $body
@onready var animation_player: AnimationPlayer = $body/AnimationPlayer
@onready var collision_check_player: CollisionShape2D = $check_player_in/CollisionShape2D
@onready var shoot_delay: Timer = $shoot_delay

@export var bullet: PackedScene

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	if isAlive:
		if Input.is_action_just_pressed("ui_up"):
			velocity.y += JUMP_VELOCITY
			
		direction = Input.get_axis("ui_left", "ui_right")

		if direction:
			velocity.x = direction * SPEED
			if not isInteract and not isShoot:
				animation_player.play("walk")
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			if not isInteract and not isShoot:
				animation_player.play("idle")

		check_flip()
		shoot()
	else:
		velocity.x = 0
		animation_player.play("dead")

	move_and_slide()
	

func check_flip() -> void:
	if direction > 0:
		body.scale.x = 1
	elif direction < 0:
		body.scale.x = -1

func shoot():
	if Input.is_action_just_pressed("shoot") and canShoot:
		animation_player.play("shoot")
		
		var bullets = bullet.instantiate()
		bullets.global_position = global_position + Vector2(40, -15)
		get_parent().add_child(bullets)
		isShoot = true
		canShoot = false
		shoot_delay.start()
# ===============================
# AREA DETECTION (BODY ENTERED)
# ===============================
func _on_check_player_in_body_entered(body: Node2D) -> void:
	var player := body as Player
	if player:
		player_ref = player
		player_in_range = true

func _on_check_player_in_body_exited(body: Node2D) -> void:
	var player := body as Player
	if player:
		player_ref = null
		player_in_range = false

# ===============================
# INTERACT FROM PLAYER
# ===============================
func _on_player_interact() -> void:
	if not player_in_range:
		return
	if hasInteracted:
		return
	if not player_ref.haveHead:
		return

	isAlive = true
	collision_check_player.queue_free()
	player_ref.haveHead = false
	hasInteracted = true


func _on_shoot_delay_timeout() -> void:
	canShoot = true
	pass # Replace with function body.
