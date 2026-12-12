class_name Player # setting a class name makes it easier to pull references of the player from other scripts and nodes
extends CharacterBody3D

# movement variables
@export_group("Movement")
@export var walk_speed: float = 13.0
@export var jump_velocity: float = 20.0
# sensitivity
@export_group("Sensitivity")
@export var horizontal_mouse_sensitivity: float = 0.003
@export var vertical_mouse_sensitivity: float = 0.003

# extras
@export_group("") # no group
@export var debug := true

@onready var head: Node3D = $Head # direct child so using $ is okay
@onready var camera: Camera3D = %Camera3D # usually use unique name (%) unless the node is a direct child
@onready var info_label: RichTextLabel = %InfoLabel

var dashing = false

var current_speed
var direction


# a universal gravity value set in settings: Project -> Project Settings -> General -> Physics -> 3D -> Default Gravity
# normally set to 9.8, the realistic value
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

var attackcycle = 1
var punching = false
var changed = false
var candash = true

var hitalready = false

@export var lifetime = 9.0

@export var insane = false

@export var dashdur = 0.88

func _ready() -> void:
	
	$CanvasLayer/Count.start()
	$Seconds.start()
	$CanvasLayer/AnimationPlayer.play("Flash")
	# set the mouse to be hidden when opened
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _unhandled_input(event: InputEvent) -> void:
	# handle mouse states
	if event is InputEventMouseButton:
		Input.mouse_mode = Input.MOUSE_MODE_CAPTURED # make mouse hidden
	elif event.is_action_pressed("ui_cancel"): # "ui_cancel" is a default input for escape (esc)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE # show mouse

	# handle look
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED: # ensure that the mouse is hidden
		# rotate entire body horizontally (along the y-axis)
		rotate_y(-event.relative.x * horizontal_mouse_sensitivity) # rotate the entire player and its children, not just the camera
		
		# rotate head vertically (along the x-axis)
		head.rotate_x(-event.relative.y * vertical_mouse_sensitivity)
		# clamp, or limit, head rotation so player cannot look too far up or down
		head.rotation.x = clampf(head.rotation.x, deg_to_rad(-90.0), deg_to_rad(90.0))

func _process(delta: float) -> void:
	$CanvasLayer/RoomCount.text = "Room: " + str(RoomLimit.roomamount)
	$CanvasLayer/RoomCount.position += Vector2(randi_range(-1,1),randi_range(-1,1))

func _physics_process(delta: float) -> void:
	$Dashduration/Dashcooldown.wait_time = dashdur
	
	# only apply gravity if in the air, or not on the floor
	if not is_on_floor():
		$Air.play("Air")
		velocity.y -= gravity * delta
	else:
		$Air.play("RESET")
	
	if Input.is_action_just_pressed("crouch"):
		$CollisionShape3D.shape.height = 0.2
	if Input.is_action_just_released("crouch"):
		var tween = get_tree().create_tween()
		tween.tween_property($CollisionShape3D.shape, "height", 2.0, 0.3)
		velocity.y += 10
	
	# handle jump (set as space in Input Map, also known as "ui_accept")
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y += jump_velocity
	
	if Input.is_action_pressed("punch") and not punching:
		$Audio/Swing.play()
		$Head/Hands.play("Punch")
		hitalready = false
		changed = false
		punching = true
		
		$HitBoxDelay.start()
	
	if lifetime <= 0:
		get_tree().change_scene_to_file("res://Scenes/DeathScreen.tscn")
	if lifetime >= 9.0:
		lifetime = 9.0
	if lifetime <= 3.0 and lifetime > 2.0:
		$CanvasLayer/Numbers.texture = preload("res://Sprites/3.png")
	elif lifetime <= 2.0 and lifetime > 1.0:
		$CanvasLayer/Numbers.texture = preload("res://Sprites/2.png")
	elif lifetime <= 1.0 and lifetime > 0.0:
		$CanvasLayer/Numbers.texture = preload("res://Sprites/1.png")
	if lifetime > 3.0:
		$CanvasLayer/Label.visible = true
		$CanvasLayer/Numbers.visible = false
		$CanvasLayer/C4.visible = true
	else:
		$CanvasLayer/Label.visible = false
		$CanvasLayer/Numbers.visible = true
		$CanvasLayer/C4.visible = false
	
	# get a 2d input vector
	var input_vector := Input.get_vector(
		"move_left",     # set as A in Input Map
		"move_right",    # set as D in Input Map
		"move_forward",  # set as W in Input Map
		"move_backward", # set as S in Input Map
	)

	# take the 2d input vector and turn it into a 3d direction
	if not dashing:
		current_speed = walk_speed
	else:
		velocity.y = 0
	
	
	if input_vector == Vector2(0,0):
		$Walk.play("RESET")
		if not dashing:
			velocity.x *= 0.95
			velocity.z *= 0.95
		else:
			velocity.x *= 0.9
			velocity.z *= 0.9
	else:
		$Walk.play("Walk")
		direction = (transform.basis * Vector3(input_vector.x, 0.0, input_vector.y)).normalized()
		if not dashing:
			velocity.x = direction.x * current_speed
			velocity.z = direction.z * current_speed
		if Input.is_action_just_pressed("dash") and not dashing and candash:
			var dashdir = direction
			$Dash.play("dash")
			$Audio/dash.play()
			$Punt.play("kick")
			$Head/Hitbox/CollisionShape3D.disabled = false
			dashing = true
			candash = false
			velocity.x = dashdir.x * current_speed * 10
			velocity.z = dashdir.z * current_speed * 10
			$Dashduration.start()
			
			
	
	$CanvasLayer/Label.text = str(lifetime)
	
		
	# required for velocity to take effect
	move_and_slide()
	
	## update info label
	#info_label.visible = debug
	#if debug:
		#info_label.text = (
			#"fps: " + str(Engine.get_frames_per_second()) + "\n"
			#+ "grounded: " + str(is_on_floor()) + "\n"
			#+ "speed: " + str(snapped(Vector2(velocity.x, velocity.z).length(), 0.01)) + "\n"
			#+ "vel: " + str(velocity.snapped(Vector3(0.01, 0.01, 0.01))) + "\n"
			#+ "pos: " + str(global_position.snapped(Vector3(0.01, 0.01, 0.01))) + "\n"
			#+ "look: " + str(snapped(rad_to_deg(rotation.y), 0.1)) + ", " + str(snapped(rad_to_deg(head.rotation.x), 0.1)) + "\n"
			#+ "input: " + str(input_vector.snapped(Vector2(0.01, 0.01)))
		#)


func _on_hands_animation_finished() -> void:
	punching = false
	$Head/Hitbox/CollisionShape3D.disabled = true
	$Head/Hands.play("idle")
	if not $Head/Hands.flip_h:
		changed = true
		$Head/Hands.flip_h = true
	elif $Head/Hands.flip_h:
		changed = true
		$Head/Hands.flip_h = false


func _on_dashduration_timeout() -> void:
	dashing = false
	$Head/Hitbox/CollisionShape3D.disabled = true
	$Dashduration/Dashcooldown.start()


func _on_dashcooldown_timeout() -> void:
	candash = true


func _on_hitbox_body_entered(body: Node3D) -> void:
	hitalready = true
	


func _on_hit_box_delay_timeout() -> void:
	$Head/Hitbox/CollisionShape3D.disabled = false


func _on_seconds_timeout() -> void:
	lifetime = snappedf(lifetime, 0.1)
	$Seconds.start()
	lifetime -= .1


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Flash":
		$CanvasLayer/AnimationPlayer.play("Drugs")


func _on_count_timeout() -> void:
	$CanvasLayer/AudioStreamPlayer.play()


func _on_passive_insanity_animation_finished(anim_name: StringName) -> void:
	if anim_name == "Insanity":
		get_tree().change_scene_to_file("res://Scenes/DeathScreen.tscn")
