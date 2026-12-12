extends Node3D

var balloon = preload("res://Scenes/Balloon.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if RoomLimit.roomamount > 119:
		queue_free()
	$Timer.wait_time = RoomLimit.balloontime
	position = Vector3(randf_range(-40,20),randf_range(-40,40),randf_range(-40,40))


func _on_timer_timeout() -> void:
	var b = balloon.instantiate()
	$Timer.start()
	b.global_transform = global_transform
	get_parent().get_parent().add_child(b)
