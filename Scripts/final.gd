extends Node3D

var plr 
var weeee =false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	plr = get_tree().get_first_node_in_group("player")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if weeee:
		plr.get_node("Head").get_node("Camera3D").shake(0.9,1.0)
	if $Area3D/Boom.frame >= 8:
		plr.lifetime = 9.0
		
		$Area3D/AnimatedSprite3D.visible = false


func _on_area_3d_body_entered(body: Node3D) -> void:
	if "lifetime" in body:
		body.walk_speed = 0
		weeee = true
		
		await get_tree().create_timer(1.0).timeout
		
		$Bigboom.play()
		$Area3D/Boom.play("default")
		await get_tree().create_timer(5.0).timeout
		Explosion.get_node("Explosion").play("default")
		Explosion.get_node("Explosion").visible = true
		await get_tree().create_timer(0.5).timeout
		get_tree().change_scene_to_file("res://Scenes/Win.tscn")
	


func _on_boom_animation_finished() -> void:
	$Area3D/Explosions.visible = true
	$AudioStreamPlayer.play()
	$AudioStreamPlayer2.play()
	$AudioStreamPlayer3.play()
	$AudioStreamPlayer4.play()
	$AudioStreamPlayer5.play()
	$AudioStreamPlayer6.play()
	$AudioStreamPlayer7.play()
	$AudioStreamPlayer8.play()


func _on_audio_stream_player_finished() -> void:
	$AudioStreamPlayer.play()
	$AudioStreamPlayer2.play()
	$AudioStreamPlayer3.play()
	$AudioStreamPlayer4.play()
	$AudioStreamPlayer5.play()
	$AudioStreamPlayer6.play()
	$AudioStreamPlayer7.play()
	$AudioStreamPlayer8.play()
