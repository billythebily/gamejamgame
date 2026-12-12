extends Control

var screen = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Time.start()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _process(delta: float) -> void:
	if screen:
		$AnimatedSprite2D.play("default")
	else:
		$AnimatedSprite2D.stop()
		


func _on_time_timeout() -> void:
	screen = false


func _on_button_pressed() -> void:
	$Flash.play("Flash")


func _on_flash_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Flash":
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
