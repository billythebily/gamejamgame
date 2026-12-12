extends CharacterBody3D


var plr

var cansee = false
var nearby = false

var inscreen = false

func _ready() -> void:
	plr = get_tree().get_first_node_in_group("player")
	var rand = randi_range(1,2)
	if rand == 1:
		$Sprite3D.flip_h = true

func _process(delta: float) -> void:
	if RoomLimit.roomamount > 119:
		queue_free()
	plr = get_tree().get_first_node_in_group("player")
	look_at(plr.global_position)
	if inscreen and nearby:
		if not $AudioStreamPlayer3D.playing:
			$AudioStreamPlayer3D.play()
		plr.get_node("CanvasLayer").get_node("PassiveInsanity").play("Insanity")
	elif not inscreen and nearby:
		plr.get_node("CanvasLayer").get_node("PassiveInsanity").play("RESET")
		queue_free()

func _on_visible_on_screen_notifier_3d_screen_entered() -> void:
	plr = get_tree().get_first_node_in_group("player")
	await get_tree().create_timer(0.1).timeout
	inscreen = true
	

func _on_visible_on_screen_notifier_3d_screen_exited() -> void:
	plr = get_tree().get_first_node_in_group("player")
	if nearby:
		await get_tree().create_timer(0.3).timeout
		inscreen = false


func _on_area_3d_body_entered(body: Node3D) -> void:
	if "lifetime" in body:
		nearby = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if "lifetime" in body:
		nearby = false
