extends Control


func _on_start_game_pressed() -> void:
	EventBus.start.emit()


func _on_settings_pressed() -> void:
	print ("Settings button pressed")
