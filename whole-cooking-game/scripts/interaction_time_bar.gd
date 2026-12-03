class_name InteractionTimeBar
extends TextureProgressBar


@export var freeze_timer: Timer
var stopped: bool = false

func _ready() -> void:
	freeze_timer.timeout.connect(fade_out)


func _process(_delta: float) -> void:
	if freeze_timer.is_stopped() or stopped:
		return
	tint_progress = Color(1.0, 1.0, 1.0, 0.5)
	max_value = freeze_timer.wait_time* 100.0
	value = (freeze_timer.wait_time - freeze_timer.time_left) * 100.0


func fade_out() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "tint_progress", Color(1.,1.,1.,0.), 1.0)

func stop() -> void:
	stopped = true
	tint_progress = Color(1.0, 1.0, 1.0, 0.)
	
