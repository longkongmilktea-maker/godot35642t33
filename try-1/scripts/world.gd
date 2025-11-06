extends Node2D


var house = false


func _process(delta: float) -> void:
	if house:
		$house.visible=true
	else:
		$house.visible=false

	if house and Input.is_action_just_pressed("ui_accept"):
		get_tree().change_scene_to_file("res://scene/house.tscn")
		

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		house = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body is CharacterBody2D:
		house = false
