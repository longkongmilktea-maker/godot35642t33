extends Control

var flowers = {
	"bell": 0,
	"clover": 0,
	"tulip": 0,
	"heart": 0
}

@onready var items_container = $Panel/ItemsContainer

func _ready():
	update_inventory_ui()

func update_inventory_ui():
	var slots = items_container.get_children()
	var flower_names = flowers.keys()
	for i in range(slots.size()):
		var slot = slots[i]
		var label = slot.get_node("Label")
		label.text = str(flowers[flower_names[i]])

func add_flower(flower_type: String):
	if flower_type in flowers:
		flowers[flower_type] += 1
		update_inventory_ui()
	else:
		print("⚠️ Unknown flower type:", flower_type)
