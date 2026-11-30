class_name LaxativeTopping
extends Topping


func activate(customer: Customer) -> void:
	customer.perform_effect(self)
