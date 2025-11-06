extends CharacterBody2D

enum { DOWN, UP, LEFT, RIGHT }

@onready var anim = $AnimatedSprite2D
@onready var hold_point = $ItemHoldPoint

var speed = 100
var idle_dir = DOWN
var is_picking_up = false
var inventory = {} # словник для предметів

func _physics_process(delta: float) -> void:
	if is_picking_up:
		return
	run()
	if Input.is_action_pressed("up"):
		up_move()
	elif Input.is_action_pressed("down"):
		down_move()
	elif Input.is_action_pressed("left"):
		left_move()
	elif Input.is_action_pressed("right"):
		right_move()
	else:
		idle()
	move_and_slide()

func run():
	speed = 200 if Input.is_action_pressed("run") else 100

func up_move():
	anim.play("Up")
	velocity = Vector2(0, -speed)
	idle_dir = UP
	
func down_move():
	anim.play("Down")
	velocity = Vector2(0, speed)
	idle_dir = DOWN

func left_move():
	anim.flip_h = true
	anim.play("Front ")
	velocity = Vector2(-speed, 0)
	idle_dir = LEFT

func right_move():
	anim.flip_h = false
	anim.play("Front ")
	velocity = Vector2(speed, 0)
	idle_dir = RIGHT

func idle():
	velocity = Vector2.ZERO
	match idle_dir:
		DOWN:
			anim.play("Idle_down")
		UP:
			anim.play("Idle_up")
		LEFT:
			anim.flip_h = true
			anim.play("Idle_front")
		RIGHT:
			anim.flip_h = false
			anim.play("Idle_front")


func pick_up(item_name: String, icon: Texture2D, amount: int):
	is_picking_up = true
	velocity = Vector2.ZERO
	anim.play("Pickup")
	print("[player] pick_up:", item_name, amount)
	
	# показ квітки над головою
	var item_sprite = Sprite2D.new()
	item_sprite.texture = icon
	hold_point.add_child(item_sprite)
	item_sprite.z_index = 10

	if inventory.has(item_name):
		inventory[item_name] += amount
	else:
		inventory[item_name] = amount
	
	await get_tree().create_timer(1.0).timeout
	item_sprite.queue_free()
	is_picking_up = false


func _on_flower_picked_up(item_name: String, icon: Texture2D, amount: int) -> void:
	print("[player] _on_flower_picked_up:", item_name, amount)
	pick_up(item_name, icon, amount)

	var ui_path = "/root/world/UI/InventoryUI"
	var ui: Node = null
	if has_node(ui_path):
		ui = get_node(ui_path)
	else:
		var ui_layer = get_tree().get_first_node_in_group("ui")
		if ui_layer:
			ui = ui_layer.get_node_or_null("InventoryUI")
	if ui:
		ui.call_deferred("add_flower", item_name)
	else:
		print("❌ InventoryUI not found")
