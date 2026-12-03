class_name SoundController
extends Node


var sounds: Dictionary[String, AudioStreamPlayer]


func _ready() -> void:
	for child in get_children():
		if child is AudioStreamPlayer:
			sounds[child.name.to_lower()] = child
	EventBus.request_sound.connect(play_sound)

func play_sound(sound_name: String) -> void:
	if sounds.has(sound_name.to_lower()):
		sounds[sound_name.to_lower()].play()
