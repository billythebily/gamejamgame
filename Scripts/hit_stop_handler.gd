extends Node

var begintimescale


func hitstop(timescale, duration):
	Engine.time_scale = timescale
	
	$Timer.wait_time = duration
	$Timer.start()


func _on_timer_timeout() -> void:
	Engine.time_scale = 1.0
