extends Node2D

@onready var animation_player: AnimationPlayer = $body/AnimationPlayer
@export var labelUI: Label

signal openVent

var hasInteracted := false
var player_in_range := false

func _ready() -> void:
	labelUI.text = "Press E to Pull"
	labelUI.visible = false

func _on_player_interact() -> void:
	if not player_in_range:
		return

	if not hasInteracted:
		hasInteracted = true
		animation_player.play("interacted")
		openVent.emit()

func _on_check_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = true
		labelUI.visible = true

func _on_check_area_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_in_range = false
		labelUI.visible = false
