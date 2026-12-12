extends Area3D

@export var damage = 4
@export var yknock = 0.02
@export var knockforce = 100.0

@onready var camera_3d: Camera3D = %Camera3D

@export var direction : Vector3

func _process(delta: float) -> void:
	direction = ($"../Hands".global_position - %Camera3D.global_position).normalized()



func _on_body_entered(body: Node3D) -> void:
	if "health" in body:
		if body.health>= 0:
			$"../../Audio/Punch".play()
		body.stunned = true
		body.velocity += knockforce * direction
		body.velocity.y += 10
		body.health -= damage
		HitStopHandler.hitstop(0.01,0.1)
		$"../../Impactframe".play("Impact")
