extends Control


@export var timer_label: RichTextLabel
@export var money_label: RichTextLabel


func _ready() -> void:
	EventBus.timer_changed.connect(_update_timer)
	EventBus.money_changed.connect(_update_money_label)


func _update_timer(time: float) -> void:
	timer_label.text = "Time Left: %.02f" % time


func _update_money_label(amount: int) -> void:
	@warning_ignore("integer_division")
	var dollars: int = floori(amount/100)
	var cents: int = abs(amount%100)
	money_label.text = "Money: $%d.%02d" % [dollars, cents]
