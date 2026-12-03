class_name SpicyTopping
extends Topping


func activate(customer: Customer) -> void:
	customer.perform_effect(self)
