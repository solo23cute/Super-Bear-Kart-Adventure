extends Node3D

@onready var player = $PlayerKart
@onready var lap_label = $HUD/Panel/VBox/LapLabel
@onready var place_label = $HUD/Panel/VBox/PlaceLabel
@onready var speed_label = $HUD/Panel/VBox/SpeedLabel
@onready var boost_label = $HUD/Panel/VBox/BoostLabel
@onready var pause_menu = $HUD/PauseMenu
@onready var resume_button = $HUD/PauseMenu/Panel/VBox/ResumeButton
@onready var restart_button = $HUD/PauseMenu/Panel/VBox/RestartButton

var total_laps = 3
var current_lap = 1
var checkpoints_hit = 0
var race_finished = false
var paused = false

var ai_karts = []
var track_points = []

func _ready():
	track_points = build_track_points()
	spawn_ai_karts()
	resume_button.pressed.connect(toggle_pause)
	restart_button.pressed.connect(restart_race)
	update_hud()
	set_pause_state(false)

func _process(delta):
	if Input.is_action_just_pressed("ui_cancel"):
		toggle_pause()
	if paused or race_finished:
		return
	update_player(delta)
	update_ai(delta)
	update_race_state()
	update_hud()

func _physics_process(_delta):
	if paused:
		return
	if not race_finished:
		player.move_and_slide()

func update_player(delta):
	var turn = Input.get_axis("ui_left", "ui_right")
	var accel = Input.get_action_strength("ui_up")
	var brake = Input.get_action_strength("ui_down")
	var drifting = Input.is_action_pressed("ui_accept")
	player.apply_drive(turn, accel, brake, drifting, delta)

func build_track_points():
	var points = []
	var total = 28
	for i in range(total):
		var angle = TAU * float(i) / float(total)
		var radius_x = 11.5
		var radius_z = 22.0
		points.append(Vector3(cos(angle) * radius_x, 1.5, sin(angle) * radius_z))
	return points

func spawn_ai_karts():
	var colors = [Color(0.95, 0.35, 0.35), Color(0.25, 0.7, 1.0)]
	for i in range(colors.size()):
		var kart = preload("res://scripts/kart.gd").new()
		kart.name = "AIKart_%d" % i
		kart.position = Vector3(2.0 + i * 2.0, 1.5, 14.0 - i * 4.0)
		kart.is_ai = true
		kart.ai_speed_multiplier = 0.88 + (i * 0.04)
		add_child(kart)

		var mesh_instance = MeshInstance3D.new()
		var mesh = BoxMesh.new()
		mesh.size = Vector3(1.4, 0.6, 2.2)
		mesh_instance.mesh = mesh
		var material = StandardMaterial3D.new()
		material.albedo_color = colors[i]
		mesh_instance.material_override = material
		kart.add_child(mesh_instance)

		var collision = CollisionShape3D.new()
		var shape = BoxShape3D.new()
		shape.size = Vector3(1.4, 0.6, 2.2)
		collision.shape = shape
		kart.add_child(collision)

		ai_karts.append(kart)

func update_ai(delta):
	for i in range(ai_karts.size()):
		var kart = ai_karts[i]
		var target = track_points[kart.ai_target_index % track_points.size()]
		kart.drive_toward(target, delta)
		if kart.global_position.distance_to(target) < 2.2:
			kart.ai_target_index = (kart.ai_target_index + 1) % track_points.size()
		kart.move_and_slide()

func update_race_state():
	var player_progress = get_progress_score(player)
	var ahead = 0
	for kart in ai_karts:
		if get_progress_score(kart) > player_progress:
			ahead += 1
	var place = ahead + 1
	place_label.text = "Place: %s" % place_text(place)

	var nearest_index = get_nearest_track_index(player.global_position)
	if nearest_index == 0 and player.last_track_index > track_points.size() - 5:
		current_lap += 1
		if current_lap > total_laps:
			race_finished = true
			lap_label.text = "Finished! Place: %s" % place_text(place)
	player.last_track_index = nearest_index

func update_hud():
	if not race_finished:
		lap_label.text = "Lap: %d / %d" % [min(current_lap, total_laps), total_laps]
	speed_label.text = "Speed: %d" % int(player.current_speed)
	boost_label.text = "Boost: %s" % ("Drifting" if player.is_drifting else ("Ready" if player.boost_charge >= 1.0 else "Charging"))

func get_nearest_track_index(pos):
	var nearest = 0
	var best_dist = INF
	for i in range(track_points.size()):
		var d = pos.distance_to(track_points[i])
		if d < best_dist:
			best_dist = d
			nearest = i
	return nearest

func get_progress_score(kart):
	return float(kart.lap_count * track_points.size() + kart.ai_target_index)

func place_text(place):
	match place:
		1:
			return "1st"
		2:
			return "2nd"
		3:
			return "3rd"
		_:
			return "%dth" % place

func toggle_pause():
	if race_finished:
		return
	set_pause_state(not paused)

func set_pause_state(value):
	paused = value
	pause_menu.visible = value
	get_tree().paused = false # keep simple for prototype; menu uses manual gate

func restart_race():
	get_tree().reload_current_scene()
