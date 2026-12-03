extends CharacterBody3D

@export var camera : Camera3D
# Camera-Instanz für touch movement

@export var speed := 10
# Movement speed
@export var stop_distance := 0.1
# Distanz bis zum Stopp (wichtig damits nicht zittert am Ende)
var target_velocity = Vector3.ZERO
# Deklination von 3D Vektor für Speed und Direction
var touch_pos = Vector2.ZERO
# ZeroVektor für touchposition
var touch_pending = false
# Var als Signal, um Bewegung durchzuführen
var target_pos = Vector2.ZERO
# Zielpunkt auf Boden, also 2D
var has_target = false
# Signal, dass Richtung gefunden wurde
var direction_last := Vector3.ZERO
# Falls gleiche richtung, aber kommt nicht hin

# Funktion um Touch zu registrieren und Position zu loggen
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventScreenTouch and event.is_pressed():
		touch_pos = event.position
		touch_pending = true
		
func _raycast_ground(screen_pos:Vector2) -> void:
	var start = camera.project_ray_origin(screen_pos)
	# Koordinaten der Kamera
	var ray_direction = camera.project_ray_normal(screen_pos) * 1000.0
	# Die Richtung mit der Länge 1000
	var query = PhysicsRayQueryParameters3D.create(start, ray_direction,1)
	#Neuer Ray Startpunkt, Richtung, Bitmaske, die er treffen soll
	var hit = get_world_3d().direct_space_state.intersect_ray(query)
	#hit gibt mehrere Informationen zum Treffpunkt zwischen Ray und Objekt
	#Vec3 des Treffpunkts, Richtung des getroffenen Objekts, getroffenes Objekt
	if hit:
		target_pos = hit.position
		has_target = true

func _physics_process(delta: float) -> void:
	if touch_pending:
		touch_pending = false
# Signal für Bewegung aufgehoben
		_raycast_ground(touch_pos)
# Funktion Raycast Richtung Boden
	
	if has_target:
		var direction = target_pos - global_position
		# Weg zum Target als Vektor
		direction.y = 0
		# nicht abheben
		if direction.length() < stop_distance || direction_last == direction:
			has_target = false
			velocity = Vector3.ZERO
	# Wenn zu Nah an Character getippt, wird angehalten
		else:
			velocity = direction.normalized()*speed
			direction_last = direction
	else:
		velocity = Vector3.ZERO
	# Wenn kein Target mehr, wird angehalten
	move_and_slide()
