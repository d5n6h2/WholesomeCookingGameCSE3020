class_name FoodItem
extends CharacterBody2D


@export var carry_speed: float = 500.0
@export var carry_accel: float = 10.0
@export var carry_decel: float = 8.0
@export var minimum_distance_from_carrier: float = 10.0

var item: Item

var consumption_delay: float = 0.5

var carrier: CharacterBody2D


func _physics_process(delta: float) -> void:
	if not carrier:
		return
	
	if abs(carrier.global_position.x - global_position.x) >= minimum_distance_from_carrier:
		velocity.x = lerp(velocity.x, global_position.direction_to(carrier.global_position).x * carry_speed, carry_accel * delta)
	else:
		velocity.x = lerp(velocity.x, 0., carry_decel * delta)
	
	if abs(carrier.global_position.y - global_position.y) >= minimum_distance_from_carrier:
		velocity.y = lerp(velocity.y, global_position.direction_to(carrier.global_position).y * carry_speed, carry_accel * delta)
	else:
		velocity.y = lerp(velocity.y, 0., carry_decel * delta)
	
	move_and_slide()


func setup(_item: Item) -> void:
	$Sprite2D.texture = _item.texture
	name = _item.name
	item = _item
	item.setup()


func hold(character: CharacterBody2D) -> void:
	carrier = character


func add_topping(topping: Topping) -> void:
	if not topping:
		print(&"error item is not topping")
	item.add_topping(topping)
	var topping_sprite = Sprite2D.new()
	add_child(topping_sprite)
	topping_sprite.texture = topping.icon
	topping_sprite.position += Vector2(randf_range(-20.0, 20.0), randf_range(-20.0, 20.0))


func consume(customer: Customer) -> void:
	for topping in item.toppings:
		topping.activate(customer)
		await customer.effect_complete
		await get_tree().create_timer(consumption_delay).timeout
	customer.complete_order()


func get_toppings() -> Array[Topping]:
	return item.toppings


func get_value() -> int:
	return item.value


func get_base_value() -> int:
	return item.base_value
