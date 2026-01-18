extends Node2D

@export var speed: float = 300
@onready var timer: Timer = $Timer

var damage := 10
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.start()
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += 1 * speed * delta
	
	pass


func _on_timer_timeout() -> void:
	queue_free()
	pass # Replace with function body.


func _on_static_body_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy"):
		body.hp -= damage
		print(body.hp)
	pass # Replace with function body.
