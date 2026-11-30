class_name FoodItem
extends Sprite2D


var item: Item

var consumption_delay: float = 0.5


func setup(_item: Item) -> void:
	texture = _item.texture
	name = _item.name
	item = _item
	item.setup()



func add_topping(topping: Topping) -> void:
	if not topping:
		print(&"error item is not topping")
	item.add_topping(topping)


func consume(customer: Customer) -> void:
	for topping in item.toppings:
		topping.activate(customer)
		await get_tree().create_timer(consumption_delay).timeout
	customer.complete_order()


func get_toppings() -> Array[Topping]:
	return item.toppings


func get_value() -> int:
	return item.value

func get_base_value() -> int:
	return item.base_value
