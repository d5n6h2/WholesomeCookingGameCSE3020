class_name Actor
extends Node2D



#region Components

@export var character_body : ActorMovement
@export var interaction_component : Node2D
@export var interaction_timer: Timer

#endregion


var move_speed : float = 400.0
var move_accel : float = 20.0
var move_decel : float = 40.0

var held_item: FoodItem


func _ready() -> void:
	add_to_group("actor")
	EventBus.actor_added.emit(self)




func set_movement_input(input: Vector2) -> void:
	character_body.set_movement_input(input)


func set_interact_input(input: bool) -> void:
	interaction_component.set_interact_input(input)


func set_held_item(food_item: FoodItem = null) -> void:
	if not food_item:
		held_item = null
		return
	held_item = food_item


func get_held_item() -> FoodItem:
	return held_item


func grab_food_item(item: Resource, item_box: ItemBox, interaction_time: float) -> void:
	if item is Item:
		receive_food_item(item_box.instantiate_food_item(item))
	elif item is Topping:
		add_topping(item)


func receive_food_item(food_item: FoodItem) -> void:
	if held_item:
		return
	add_child(food_item)
	held_item = food_item
	#held_item.z_index -= 1
	held_item.global_position = character_body.global_position
	held_item.hold(character_body)
	EventBus.request_sound.emit("PopSound")


func give_order(receiver: Customer) -> void:
	receiver.receive_order(held_item)
	held_item = null


func add_topping(topping: Topping) -> void:
	if not held_item:
		return
	held_item.add_topping(topping)
	EventBus.request_sound.emit("PopSound")


func prepare_order(order_point: Vector2) -> void:
	var tween = create_tween()
	tween.tween_property(character_body, "global_position", order_point, 0.5).set_trans(Tween.TRANS_CUBIC)
