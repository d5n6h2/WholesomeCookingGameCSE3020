extends Node

var money: int = 0:
	set(value):
		money = value
		EventBus.money_changed.emit(money)
