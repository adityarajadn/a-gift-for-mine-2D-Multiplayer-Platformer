extends Node2D

@onready var bubblechat: Node2D = $Bubblechat
@onready var label: Label = $Bubblechat/Label
@onready var animation_player: AnimationPlayer = $body/AnimationPlayer

var message_1: String = "Halo!"
var message_2: String = "Terimakasih! Silahkan jalan lurus, di sana kamu akan menemukan pintu keluar."
var message_3: String = "Hati-hati di jalan ya!"

var player_in_range: Node2D = null
var has_interacted := false
var show_exit_message := false

func _ready() -> void:
	label.text = message_1
	bubblechat.visible = false
	animation_player.play("idle")

func _process(delta: float) -> void:
	if player_in_range and Input.is_action_just_pressed("interact"):
		_on_player_interact(player_in_range)

func _on_check_dialog_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and show_exit_message == false:
		player_in_range = body
		label.text = message_2 if has_interacted else message_1
		bubblechat.visible = true
		animation_player.play("talk")

func _on_check_dialog_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = null
		animation_player.play("idle")

		if show_exit_message:
			label.text = message_3
			bubblechat.visible = true
			await get_tree().create_timer(2.0).timeout
			bubblechat.visible = false
		else:
			bubblechat.visible = false

func _on_player_interact(body: Node2D) -> void:
	if has_interacted:
		return

	if body.hasCheese:
		has_interacted = true
		show_exit_message = true
		label.text = message_2
		bubblechat.visible = true
