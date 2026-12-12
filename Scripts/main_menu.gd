extends Control



func _on_enemis_pressed() -> void:
	$Enemies.visible = true
	$control.visible = false
	$Button.visible = false
	$enemis.visible = false
	$Controls.visible = false


func _on_okee_pressed() -> void:
	$Enemies.visible = false
	$control.visible = true
	$Button.visible = true
	$enemis.visible = true
	$Controls.visible = false


func _on_control_pressed() -> void:
	if not $Controls.visible:
		$Controls.visible = true
	else:
		$Controls.visible = false
	$Enemies.visible = false


func _on_button_pressed() -> void:
	$Light.play("GO")


func _on_light_animation_finished(anim_name: StringName) -> void:
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
