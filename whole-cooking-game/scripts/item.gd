extends Resource
class_name Item


@export var name: String
@export var texture: CompressedTexture2D
@export var base_value: int = 0# in cents
@export var toppings: Array[Topping] = []


var value : int = 0:
	set(amount):
		value = amount


func setup() -> void:
	value = base_value
	for topping in toppings:
		value = floori(value * topping.multiplier)


func add_topping(topping: Topping) -> void:
	if toppings.has(topping):
		var index: int = toppings.find(topping)
		toppings[index].activation_count += 1
	else:
		toppings.append(topping)
	value = floori(value * topping.multiplier)
