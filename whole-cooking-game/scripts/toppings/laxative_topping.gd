class_name LaxativeTopping
extends Topping


func activate(customer: Customer) -> void:
	if customer.has_method(&"laxative_explode"):
		customer.laxative_explode(activation_count, value, wait_time)
