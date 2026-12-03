extends Timer


var last_time_left: float = 0.0


func _process(_delta: float) -> void:
	if time_left != last_time_left:
		EventBus.timer_changed.emit(time_left)
	last_time_left = time_left
