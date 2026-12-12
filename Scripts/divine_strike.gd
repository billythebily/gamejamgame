extends Area3D


func _ready() -> void:
	$AnimationPlayer.play("Strike")

func _on_body_entered(body: Node3D) -> void:
	if "lifetime" in body:
		body.lifetime -= 2.0
		body.get_node("Head").get_node("Camera3D").shake(.3,0.3)
		body.get_node("CanvasLayer").get_node("Owy").play("Owy")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	queue_free()
