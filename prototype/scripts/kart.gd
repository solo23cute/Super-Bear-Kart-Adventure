extends CharacterBody3D
class_name SBKAKart

@export var is_player := false
@export var kart_color := Color(0.9, 0.12, 0.16)
@export var max_speed := 34.0
@export var acceleration := 22.0
@export var steering_rate := 2.15
@export var braking := 34.0

var speed := 0.0
var steer_input := 0.0
var throttle_input := 0.0
var drift_charge := 0.0
var boost_left := 0.0
var ai_target_index := 0
var ai_points: Array[Vector3] = []
var ai_lane := 0.0
var lap_progress := 0.0
var last_checkpoint := -1
var laps := 0
var finished := false
var race_active := false
var _visual: Node3D
var _camera_anchor: Node3D

func _ready() -> void:
    _build_kart()
    if is_player:
        _camera_anchor = Node3D.new()
        _camera_anchor.position = Vector3(0, 2.1, 0)
        add_child(_camera_anchor)

func _build_kart() -> void:
    var collision := CollisionShape3D.new()
    var shape := BoxShape3D.new()
    shape.size = Vector3(1.45, 0.65, 2.25)
    collision.shape = shape
    collision.position.y = 0.58
    add_child(collision)

    _visual = Node3D.new()
    _visual.name = "KartVisual"
    add_child(_visual)

    _box(_visual, Vector3(0, 0.68, 0), Vector3(1.35, 0.48, 2.0), kart_color)
    _box(_visual, Vector3(0, 1.02, -0.18), Vector3(0.9, 0.28, 0.9), Color(0.12,0.16,0.2))
    _box(_visual, Vector3(0, 0.94, 0.78), Vector3(0.95, 0.16, 0.25), Color(0.08,0.08,0.1))
    for x in [-0.78, 0.78]:
        for z in [-0.68, 0.68]:
            var wheel := MeshInstance3D.new()
            var cyl := CylinderMesh.new()
            cyl.top_radius = 0.29
            cyl.bottom_radius = 0.29
            cyl.height = 0.2
            wheel.mesh = cyl
            wheel.position = Vector3(x, 0.42, z)
            wheel.rotation.z = PI/2
            wheel.material_override = _mat(Color(0.035,0.035,0.04))
            _visual.add_child(wheel)

func _box(parent: Node3D, pos: Vector3, size: Vector3, color: Color) -> void:
    var m := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = size
    m.mesh = mesh
    m.position = pos
    m.material_override = _mat(color)
    parent.add_child(m)

func _mat(color: Color) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = color
    m.roughness = 0.42
    return m

func _physics_process(delta: float) -> void:
    if not race_active:
        throttle_input = 0.0
        steer_input = 0.0
        speed = 0.0
        velocity = Vector3.ZERO
        move_and_slide()
        return
    if finished:
        throttle_input = 0.0
        speed = move_toward(speed, 0.0, braking * delta)
    elif is_player:
        _read_player_input()
    else:
        _drive_ai(delta)

    var boost_multiplier := 1.0
    if boost_left > 0.0:
        boost_left -= delta
        boost_multiplier = 1.42
    var target_speed := throttle_input * max_speed * boost_multiplier
    if abs(throttle_input) > 0.01:
        speed = move_toward(speed, target_speed, acceleration * delta)
    else:
        speed = move_toward(speed, 0.0, 8.0 * delta)

    if is_player and Input.is_action_pressed("brake"):
        speed = move_toward(speed, 0.0, braking * delta)
    if is_player and Input.is_action_pressed("drift") and abs(speed) > 8.0:
        drift_charge = min(drift_charge + delta, 1.8)
    elif drift_charge > 0.35:
        boost_left = max(boost_left, 0.75 if drift_charge < 0.9 else 1.3)
        drift_charge = 0.0
    else:
        drift_charge = 0.0

    var steer_strength := clamp(abs(speed) / 12.0, 0.18, 1.0)
    rotation.y -= steer_input * steering_rate * steer_strength * delta * sign(speed if abs(speed) > 0.1 else 1.0)
    var forward := -global_transform.basis.z
    velocity.x = forward.x * speed
    velocity.z = forward.z * speed
    velocity.y = -9.8 * delta
    move_and_slide()

func _read_player_input() -> void:
    throttle_input = Input.get_action_strength("accelerate") - Input.get_action_strength("reverse") * 0.65
    steer_input = Input.get_action_strength("steer_left") - Input.get_action_strength("steer_right")

func _drive_ai(delta: float) -> void:
    if ai_points.is_empty():
        throttle_input = 0.0
        steer_input = 0.0
        return
    var target := ai_points[ai_target_index]
    var to_target := target - global_position
    to_target.y = 0
    if to_target.length() < 9.0:
        ai_target_index = (ai_target_index + 1) % ai_points.size()
        target = ai_points[ai_target_index]
        to_target = target - global_position
        to_target.y = 0
    var desired_angle := atan2(-to_target.x, -to_target.z)
    var angle_delta := wrapf(desired_angle - rotation.y, -PI, PI)
    steer_input = clamp(angle_delta * 1.8, -1.0, 1.0)
    throttle_input = 0.82 if abs(angle_delta) < 0.8 else 0.58
