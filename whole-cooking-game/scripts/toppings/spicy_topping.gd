class_name SpicyTopping
extends Topping


func activate(customer: Customer) -> void:
	if customer.has_method(&"spicy_explode"):
		customer.spicy_explode(activation_count, value, wait_time)
