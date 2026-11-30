class_name ItemBox
extends Node2D


@export var item: Resource
@export var interactable: Interactable
@onready var food_item_scene: PackedScene = preload("uid://bqjij5dr1tyht")


func _ready() -> void:
	if not item:
		print(&"no food item in interaction object error")
	interactable.interact = _on_interact
	if item is Item:
		item.setup()


func _on_interact(actor: Actor) -> void:
	if interactable.is_interactable:
		if item is Item:
			actor.receive_food_item(instantiate_food_item(item))
		elif item is Topping:
			actor.add_topping(item)


func instantiate_food_item(_item: Item) -> FoodItem:
	if not food_item_scene:
		print(&"error no food item in instantiate_food_item")
		return
	var new_food_item = food_item_scene.instantiate()
	new_food_item.setup(item.duplicate(true))
	
	return new_food_item
