extends StaticBody2D

var hp := 100

var attackMode := false
var isLooping := false

@onready var animation_player: AnimationPlayer = $Body/AnimationPlayer

func _ready() -> void:
	animation_player.play("idle")
	
func _process(delta: float) -> void:
	check_dead()

func _on_battle_area_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return

	if isLooping:
		return

	attackMode = true
	start_attack_loop()

func _on_battle_area_body_exited(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return

	attackMode = false

func start_attack_loop() -> void:
	isLooping = true

	while attackMode:
		animation_player.play("attack")
		await animation_player.animation_finished

		animation_player.play("idle")
		await get_tree().create_timer(4).timeout

	isLooping = false

func check_dead():
	if hp <= 0:
		print("boss defeated")
		queue_free()
