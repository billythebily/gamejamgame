extends Camera3D


var shaking = false

var trauma = 0.0
@export var traumareducerate = 1.0



@export var period = 0.3
@export var magnitude = 0.4

var beginrot

var off = true
var max_rot
var startrot : Vector3
var mostrot = 0.0
var negativemostrot

@export var durationmult = 1.0



func _process(delta: float) -> void:
	trauma = max(trauma - delta * traumareducerate,0.0)
	negativemostrot = mostrot * -1
	if not off:
		if %Camera3D.rotation.z > mostrot:
			%Camera3D.rotation.z = mostrot
		if %Camera3D.rotation.x > mostrot:
			%Camera3D.rotation.x = mostrot
		if %Camera3D.rotation.y > mostrot:
			%Camera3D.rotation.y = mostrot
		if %Camera3D.rotation.z < negativemostrot:
			%Camera3D.rotation.z = negativemostrot
		if %Camera3D.rotation.x < negativemostrot:
			%Camera3D.rotation.x = negativemostrot
		if %Camera3D.rotation.y < negativemostrot:
			%Camera3D.rotation.y = negativemostrot
			
		var offsetx = randf_range(-max_rot,max_rot)
		var offsety = randf_range(-max_rot,max_rot)
		
		rotation.x += offsetx * trauma
		rotation.y += offsety * trauma
		
		

func shake(max_rot_deg : float = 2.0, duration : float = 0.2, traumaamount : float = 2.0) -> void:
	if shaking: return
	off = false
	duration *= durationmult
	
	
	
	$duration.wait_time = duration
	$duration.start()
	max_rot = deg_to_rad(max_rot_deg)
	startrot = rotation
	
	beginrot = startrot
	
	trauma = traumaamount


func _on_duration_timeout() -> void:
	off = true
	var tween = get_tree().create_tween()
	tween.tween_property($".", "rotation", Vector3(0.0, 0.0, 0.0),1.0)
	
