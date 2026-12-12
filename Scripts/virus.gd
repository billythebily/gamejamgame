extends CharacterBody3D

var plr
var dir
func _ready() -> void:
	plr = get_tree().get_first_node_in_group("player")


func _physics_process(delta: float) -> void:
	plr = get_tree().get_first_node_in_group("player")
	if is_instance_valid(plr):
		look_at(plr.global_position)
		dir = (plr.global_position - global_position).normalized()
		velocity = RoomLimit.speedofhowler * dir
	if RoomLimit.roomamount > 119:
		queue_free()
	
	move_and_slide()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if "lifetime" in body:
		body.lifetime = 0.0
