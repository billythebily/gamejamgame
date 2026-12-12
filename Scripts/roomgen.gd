extends Node3D


var room1 = load("res://Scenes/room1.tscn")
var room2 = load("res://Scenes/room2.tscn")
var room3 = load("res://Scenes/room3.tscn")
var room4 = load("res://Scenes/room4.tscn")
var room5 = load("res://Scenes/room5.tscn")
var room6 = load("res://Scenes/room6.tscn")

var virus = preload("res://Scenes/virus.tscn")
var evilballoon = preload("res://Scenes/evil_balloon_spawner.tscn")
var divinestrike = preload("res://Scenes/DivineStrikeSpawner.tscn")
var final = preload("res://Scenes/Final.tscn")
var room

var alreadyspawned = false

var randspawn

var blind = preload("res://Scenes/HeMakeYouBlind.tscn")

var plr



func _on_area_3d_body_entered(body: Node3D) -> void:
	if "lifetime" in body and not alreadyspawned:
		plr = body
		alreadyspawned = true
		await get_tree().create_timer(0.2).timeout
		
		if RoomLimit.roomamount >= 40 and RoomLimit.roomamount < 80:
			randspawn = randi_range(1,5)
		elif RoomLimit.roomamount >= 80 and RoomLimit.roomamount < 110:
			randspawn = randi_range(1,3)
		elif RoomLimit.roomamount >= 110:
			randspawn = randi_range(1,2)
		
		if RoomLimit.roomamount >= 40 and randspawn == 1:
			var b = blind.instantiate()
			b.global_position = $GuySpawn.global_position
			
			get_parent().add_child(b)
		if RoomLimit.roomamount >= 4:
			RoomLimit.striketime = 0.2
		
		if RoomLimit.roomamount < 120:
			if RoomLimit.roomamount == 10:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!HOWLER WARNING!"
				var v = virus.instantiate()
				get_parent().get_parent().add_child(v)
				v.global_transform = plr.global_transform
				v.global_position.z = plr.global_position.z - 40
			elif RoomLimit.roomamount == 20:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!EVIL BALLOONS COMING!"
				var e = evilballoon.instantiate()
				e.global_transform = plr.global_transform
				
				plr.add_child(e)
				e.global_position.z = plr.global_position.z + 40
			elif RoomLimit.roomamount == 30:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!PLAYER SPEED INCREASED!"
				plr.walk_speed *= 1.4
				
			elif RoomLimit.roomamount == 40:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!OBELSIK APPEARS!"
				RoomLimit.hasinsanity = true
			elif RoomLimit.roomamount == 50:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!DASH COOLDOWN LOWERED!"
				plr.dashdur /= 1.4
			elif RoomLimit.roomamount == 60:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!DIVINE STRIKES APPEAR!"
				var d = divinestrike.instantiate()
				d.global_transform = plr.global_transform
				
				get_parent().add_child(d)
			elif RoomLimit.roomamount == 70:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!HOWLER SPEED INCREASED!"
				RoomLimit.speedofhowler = 19
			elif RoomLimit.roomamount == 80:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!OBELISK APPEARS MORE OFTEN!"
			elif RoomLimit.roomamount == 90:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!DIVINE STRIKES + 
				BALLOONS ARE MORE OFTEN!"
				RoomLimit.striketime = 1.9
				RoomLimit.balloontime = 0.7
			elif RoomLimit.roomamount == 100:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!FASTER PUNCHING!"
				plr.get_node("Head").get_node("Camera3D").get_node("Hands").speed_scale = 2.0
			elif RoomLimit.roomamount == 110:
				plr.get_node("CanvasLayer").get_node("Text").play("Howler")
				plr.get_node("CanvasLayer").get_node("HowlerWarning").text = "!EVERYONE HATES YOU!"
				RoomLimit.speedofhowler = 23
				RoomLimit.balloontime = 0.4
				RoomLimit.striketime = 1.6
				
			RoomLimit.roomamount += 1
			await get_tree().create_timer(0.2).timeout
			var rand = randi_range(1,6)
			if rand == 1:
				room = room1.instantiate()
			elif rand == 2:
				room = room2.instantiate()
			elif rand == 3:
				room = room3.instantiate()
			elif rand == 4:
				room = room4.instantiate()
			elif rand == 5:
				room = room5.instantiate()
			elif rand == 6:
				room = room6.instantiate()
			get_parent().add_child(room)
			room.global_transform = $Exit.global_transform
		else:
			room = final.instantiate()
			get_parent().add_child(room)
			room.global_transform = $Exit.global_transform
