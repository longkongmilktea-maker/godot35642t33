extends Area2D

@export var item_name: String = "heart"
@export var icon: Texture2D
@export var amount: int = 1

signal picked_up(item_name: String, icon: Texture2D, amount: int)
func _ready():
	connect("body_entered", Callable(self, "_on_body_entered"))

func _on_body_entered(body):
	print("[heart] body entered:", body.name)
	if body is CharacterBody2D:
		print("[heart] emit picked_up:", item_name, amount)
		emit_signal("picked_up", item_name, icon, amount)
		queue_free()
