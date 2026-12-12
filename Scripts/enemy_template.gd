extends CharacterBody3D

var plr

@export var health = 4

var ded = false
var amount = 0
var dir

@export var stunned = false

var seeplr = false
@onready var explosions: Node3D = $Explosions

var giventime = false
var canattack = false
var attacking = false

var balloon = preload("res://Scenes/Balloon.tscn")

func attack():
	if seeplr:
		var b = balloon.instantiate()
		b.global_transform = global_transform
		
		get_parent().add_child(b)
	

func die():
	
	set_collision_layer_value(8,true)
	set_collision_mask_value(8,true)
	set_collision_layer_value(1,false)
	set_collision_mask_value(1,false)
	if is_instance_valid(explosions):
		if not $Explosions.visible:
			$Explosions.visible = true
			$Destroytimer.start()
	ded = true

func _ready() -> void:
	$AttackTimer.start()
	
	plr = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
	look_at(plr.global_position)
	
	
	plr = get_tree().get_first_node_in_group("player")
	if is_instance_valid(explosions):
		$Explosions.look_at(plr.get_node("Head").global_position)
	$Omegaboom.look_at(plr.get_node("Head").global_position)
	
	
	
	if not ded:
		$AnimatedSprite3D.play("default")
		$AnimatedSprite3D.look_at(plr.global_position)
	else:
		$AnimatedSprite3D.rotation.x = -90.0
		$AnimatedSprite3D.position.y = -0.776
		$AnimatedSprite3D.visible = false
	if health <= 0:
		$AnimatedSprite3D.visible = false
		$Boom.start()
		if not $AudioStreamPlayer3D2.playing:
			$AudioStreamPlayer3D2.play()
		if not giventime:
			plr.lifetime += 1
			giventime = true
		plr.get_node("Head").get_node("Camera3D").shake(0.5,0.2)
		set_collision_layer_value(8,true)
		set_collision_mask_value(8,true)
		set_collision_layer_value(1,false)
		set_collision_mask_value(1,false)
		if is_instance_valid(explosions):
			if not $Explosions.visible:
				
				$Explosions.visible = true
				$Destroytimer.start()
		ded = true


func _physics_process(delta: float) -> void:
	dir = (plr.global_position - global_position).normalized()
	if not stunned and not ded and seeplr:
		velocity.z = dir.z * 500 * delta
		velocity.x = dir.x * 500 * delta
	
	if not is_on_floor():
		velocity += get_gravity() * delta
	move_and_slide()



func _on_destroytimer_timeout() -> void:
	$Omegaboom.visible = true
	plr.get_node("Head").get_node("Camera3D").shake(0.3,0.2)
	if is_instance_valid($Explosions):
		$Explosions.queue_free()
	amount += 1
	$AudioStreamPlayer3D.play()
	$Omegaboom.play("default")
	if amount >= 2:
		queue_free()


func _on_cansee_body_entered(body: Node3D) -> void:
	if "walk_speed" in body:
		seeplr= true
		


func _on_find_plr_body_entered(body: Node3D) -> void:
	if "lifetime" in body:
		if not attacking:
			canattack = true


#func _on_attack_timer_timeout() -> void:
	#attack()
	#$AttackTimer.start()


func _on_boom_timeout() -> void:
	$Boom.start()
	$AudioStreamPlayer3D.play()
