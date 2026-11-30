extends Node

# example
# signal signal/event_name
# in signal/event receiving script:
#  EventBus.signal/event_name.connect([local_function_name])

signal actor_added(actor: Actor)
signal start
signal money_changed(amount: int)
signal timer_changed(time: float)
signal order_complete(value: int)
signal request_sound(sound_name: String)
