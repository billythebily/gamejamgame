extends CharacterBody3D

var plr
var dir

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	plr = get_tree().get_first_node_in_group("player")
	look_at(plr.global_position)
	$Node3D.look_at(plr.global_position)
	dir = (plr.global_position - global_position).normalized()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	plr = get_tree().get_first_node_in_group("player")
	$AnimatedSprite3D.look_at(plr.global_position)
	


func _physics_process(delta: float) -> void:
	velocity = 25 * dir
	
	move_and_slide()
	
	

func _on_area_3d_body_entered(body: Node3D) -> void:
	if "lifetime" in body:
		body.lifetime -= 1
		body.get_node("CanvasLayer").get_node("Owy").play("Owy")
