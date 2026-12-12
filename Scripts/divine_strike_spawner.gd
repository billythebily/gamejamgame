extends Node3D

var strike = preload("res://Scenes/DivineStrike.tscn")
var plr

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Timer.start()
	print("wawa")
	plr = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
	if RoomLimit.roomamount > 119:
		queue_free()
	$Timer.wait_time = RoomLimit.striketime
	plr = get_tree().get_first_node_in_group("player")
	global_position = plr.global_position



func _on_timer_timeout() -> void:
	$Timer.start()
	var s = strike.instantiate()
	s.global_transform = global_transform
	get_parent().add_child(s)
	s.global_position += Vector3(randf_range(-20,20),0,randf_range(-20,20))
