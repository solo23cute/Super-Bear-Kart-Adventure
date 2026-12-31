extends CharacterBody3D

@export var max_speed = 18.0
@export var acceleration = 10.0
@export var brake_force = 18.0
@export var turn_speed = 2.2
@export var friction = 4.0
@export var gravity_force = 20.0
@export var is_ai = false
@export var ai_speed_multiplier = 1.0

var current_speed = 0.0
var boost_charge = 1.0
var is_drifting = false
var ai_target_index = 0
var lap_count = 0
var last_track_index = 0

func _physics_process(delta):
	if not is_on_floor():
		velocity.y -= gravity_force * delta
	else:
		velocity.y = max(velocity.y, -1.0)

func apply_drive(turn_input, accel_input, brake_input, drifting, delta):
	is_drifting = drifting and abs(turn_input) > 0.1 and abs(current_speed) > 6.0

	var target_speed = max_speed
	if is_drifting:
		target_speed *= 0.92
		boost_charge = min(1.5, boost_charge + delta * 0.5)
	elif boost_charge > 1.0:
		target_speed *= 1.0 + ((boost_charge - 1.0) * 0.35)
		boost_charge = max(1.0, boost_charge - delta * 0.35)

	if accel_input > 0:
		current_speed = move_toward(current_speed, target_speed * accel_input, acceleration * delta)
	elif brake_input > 0:
		current_speed = move_toward(current_speed, -6.0 * brake_input, brake_force * delta)
	else:
		current_speed = move_toward(current_speed, 0.0, friction * delta)

	var speed_factor = clamp(abs(current_speed) / max_speed, 0.2, 1.0)
	if abs(current_speed) > 0.2:
		rotation.y -= turn_input * turn_speed * speed_factor * delta

	var forward = -transform.basis.z
	velocity.x = forward.x * current_speed
	velocity.z = forward.z * current_speed

func drive_toward(target_position, delta):
	var to_target = target_position - global_position
	to_target.y = 0
	if to_target.length() < 0.001:
		apply_drive(0, 0, 0, false, delta)
		return

	var desired_dir = to_target.normalized()
	var forward = -transform.basis.z
	var right = transform.basis.x
	var turn_input = clamp(right.dot(desired_dir) * 2.2, -1.0, 1.0)
	var accel_input = clamp(forward.dot(desired_dir), 0.2, 1.0) * ai_speed_multiplier
	var drifting = abs(turn_input) > 0.45 and current_speed > 7.0
	apply_drive(turn_input, accel_input, 0.0, drifting, delta)
