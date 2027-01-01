extends Node3D

const TRACK_A := 72.0
const TRACK_B := 43.0
const ROAD_WIDTH := 18.0
const TOTAL_LAPS := 3
const AI_COUNT := 4

var player: SBKAKart
var racers: Array[SBKAKart] = []
var ai_path: Array[Vector3] = []
var checkpoint_angles: Array[float] = []
var player_checkpoint := 9
var player_laps := 0
var race_time := 0.0
var race_started := false
var race_finished := false
var hud: Label
var banner: Label
var speed_label: Label
var lap_label: Label
var time_label: Label
var camera: Camera3D
var countdown := 3.0

func _ready() -> void:
    _setup_input()
    _build_world()
    _build_track()
    _build_racers()
    _build_camera()
    _build_hud()
    _show_banner("SUPER BEAR KART ADVENTURE\nSINGLE-PLAYER GRAND PRIX\n\nWASD / ARROWS: DRIVE     SPACE: BRAKE     SHIFT: DRIFT\nRelease drift to trigger a mini-turbo!\n\nGet ready...")

func _setup_input() -> void:
    var actions := {
        "accelerate":[KEY_W,KEY_UP], "reverse":[KEY_S,KEY_DOWN],
        "steer_left":[KEY_A,KEY_LEFT], "steer_right":[KEY_D,KEY_RIGHT],
        "brake":[KEY_SPACE], "drift":[KEY_SHIFT]
    }
    for action in actions:
        if not InputMap.has_action(action):
            InputMap.add_action(action)
        for keycode in actions[action]:
            var ev := InputEventKey.new()
            ev.physical_keycode = keycode
            InputMap.action_add_event(action, ev)

func _build_world() -> void:
    var env := WorldEnvironment.new()
    var e := Environment.new()
    e.background_mode = Environment.BG_SKY
    e.sky = Sky.new()
    e.sky.sky_material = ProceduralSkyMaterial.new()
    e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    e.ambient_light_color = Color(0.62,0.72,0.88)
    e.ambient_light_energy = 0.8
    e.tonemap_mode = Environment.TONE_MAPPER_FILMIC
    env.environment = e
    add_child(env)

    var sun := DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-48, -32, 0)
    sun.light_energy = 1.15
    sun.shadow_enabled = true
    add_child(sun)

    _add_box(Vector3(0,-1.3,0), Vector3(260,2,180), Color(0.12,0.43,0.18), true)
    # Scenic hills and simple trees create a readable first environment.
    for i in range(34):
        var angle := TAU * float(i) / 34.0
        var p := Vector3(cos(angle)*105.0,0,sin(angle)*75.0)
        _make_tree(p)

func _build_track() -> void:
    var segments := 96
    for i in range(segments):
        var a0 := TAU * float(i)/segments
        var a1 := TAU * float(i+1)/segments
        var mid := (a0+a1)*0.5
        var p0 := Vector3(cos(a0)*TRACK_A,0.08,sin(a0)*TRACK_B)
        var p1 := Vector3(cos(a1)*TRACK_A,0.08,sin(a1)*TRACK_B)
        var center := (p0+p1)*0.5
        var tangent := (p1-p0).normalized()
        var length := p0.distance_to(p1)+1.2
        var angle := atan2(-tangent.x,-tangent.z)
        var road := _add_box(center, Vector3(ROAD_WIDTH,length*0.0+0.45,length), Color(0.16,0.17,0.19), true)
        road.rotation.y = angle
        # Red/white curb blocks on outer and inner edges.
        for side in [-1.0,1.0]:
            var radial := Vector3(cos(mid),0,sin(mid)).normalized()
            var curb_pos := center + radial * (ROAD_WIDTH*0.5*side)
            var curb := _add_box(curb_pos+Vector3(0,0.34,0), Vector3(0.75,0.35,length), Color(0.92,0.91,0.82), false)
            curb.rotation.y = angle
            if i % 2 == 0:
                curb.material_override = _material(Color(0.85,0.12,0.12))
    # Checkpoint locations follow the centre line.
    for i in range(12):
        var a := TAU * float(i)/12.0
        checkpoint_angles.append(a)
        var p := Vector3(cos(a)*TRACK_A,0.4,sin(a)*TRACK_B)
        _add_box(p+Vector3(0,3.0,0), Vector3(0.55,6.0,0.55), Color(0.96,0.78,0.16), false)
    # Start/finish stripe and overhead arch.
    _add_box(Vector3(0,0.34,-TRACK_B),Vector3(ROAD_WIDTH,0.18,2.0),Color(0.94,0.94,0.9),false)
    _add_box(Vector3(0,6.0,-TRACK_B-3.0),Vector3(ROAD_WIDTH+2,0.8,0.8),Color(0.08,0.12,0.2),false)
    _add_box(Vector3(-ROAD_WIDTH/2-1,3.0,-TRACK_B-3.0),Vector3(0.8,6.0,0.8),Color(0.1,0.75,0.9),false)
    _add_box(Vector3(ROAD_WIDTH/2+1,3.0,-TRACK_B-3.0),Vector3(0.8,6.0,0.8),Color(0.1,0.75,0.9),false)
    # AI waypoint path around the loop.
    for i in range(48):
        var a := TAU * float(i)/48.0
        ai_path.append(Vector3(cos(a)*TRACK_A,0.7,sin(a)*TRACK_B))

func _build_racers() -> void:
    var colors := [Color(0.92,0.12,0.16),Color(0.12,0.55,0.95),Color(1.0,0.62,0.08),Color(0.55,0.2,0.85),Color(0.1,0.72,0.48)]
    player = _make_kart(true, colors[0], Vector3(0,0.2,-TRACK_B), -PI/2)
    racers.append(player)
    for i in AI_COUNT:
        var lane := float(i%2)*5.0-2.5
        var pos := Vector3((i%2)*4.0-2.0,0.2,-TRACK_B-12.0-float(i/2)*4.0)
        var ai := _make_kart(false,colors[i+1],pos,0.0)
        ai.ai_points = ai_path
        ai.ai_target_index = 0
        ai.max_speed = 30.0 + float(i%2)*2.0
        racers.append(ai)

func _make_kart(is_player: bool, color: Color, pos: Vector3, yaw: float) -> SBKAKart:
    var k := SBKAKart.new()
    k.is_player = is_player
    k.kart_color = color
    k.position = pos
    k.rotation.y = yaw
    add_child(k)
    return k

func _build_camera() -> void:
    camera = Camera3D.new()
    camera.current = true
    camera.fov = 72
    add_child(camera)
    camera.global_position = player.global_position + Vector3(0,8,13)
    camera.look_at(player.global_position+Vector3(0,1,0),Vector3.UP)

func _build_hud() -> void:
    var layer := CanvasLayer.new()
    add_child(layer)
    hud = Label.new()
    hud.position = Vector2(24,18)
    hud.add_theme_font_size_override("font_size",22)
    hud.add_theme_color_override("font_color",Color.WHITE)
    layer.add_child(hud)
    banner = Label.new()
    banner.set_anchors_preset(Control.PRESET_CENTER)
    banner.position = Vector2(-320,-120)
    banner.size = Vector2(640,240)
    banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    banner.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    banner.add_theme_font_size_override("font_size",30)
    banner.add_theme_color_override("font_color",Color(1,0.92,0.48))
    layer.add_child(banner)
    speed_label = Label.new()
    speed_label.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
    speed_label.position = Vector2(-230,-95)
    speed_label.size = Vector2(200,60)
    speed_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    speed_label.add_theme_font_size_override("font_size",28)
    speed_label.add_theme_color_override("font_color",Color.WHITE)
    layer.add_child(speed_label)

func _process(delta: float) -> void:
    if race_started and not race_finished:
        race_time += delta
        _update_checkpoints()
    elif not race_started and not race_finished:
        countdown -= delta
        if countdown <= 0.0:
            race_started = true
            for racer in racers:
                racer.race_active = true
            banner.text = "GO!"
            await get_tree().create_timer(1.0).timeout
            banner.text = ""
    if player:
        var target := player.global_position + player.global_transform.basis.z*11.5 + Vector3(0,7.0,0)
        camera.global_position = camera.global_position.lerp(target,delta*4.2)
        camera.look_at(player.global_position+Vector3(0,1.2,0),Vector3.UP)
        var kmh := int(abs(player.speed)*4.0)
        speed_label.text = "%03d km/h" % kmh
        var drift_text := "   MINI-TURBO" if player.boost_left > 0.0 else ("   DRIFT" if player.drift_charge > 0.1 else "")
        hud.text = "GRAND PRIX     LAP %d/%d     TIME %s%s" % [player_laps+1,TOTAL_LAPS,_format_time(race_time),drift_text]
    if not race_started and not race_finished:
        banner.text = "RACE STARTING: %d" % max(1,ceil(countdown))

func _update_checkpoints() -> void:
    var p := player.global_position
    var angle := atan2(p.z/TRACK_B,p.x/TRACK_A)
    if angle < 0:
        angle += TAU
    var checkpoint := int(floor(angle/TAU*12.0)) % 12
    if checkpoint != player_checkpoint:
        if player_checkpoint == 8 and checkpoint == 9:
            player_laps += 1
            if player_laps >= TOTAL_LAPS:
                race_finished = true
                player.finished = true
                _show_banner("FINISH!\nYOUR TIME: %s\n\nPrototype complete — thanks for racing!" % _format_time(race_time))
        player_checkpoint = checkpoint

func _format_time(t: float) -> String:
    var mins := int(t/60.0)
    var secs := int(fmod(t,60.0))
    var millis := int(fmod(t,1.0)*100.0)
    return "%02d:%02d.%02d" % [mins,secs,millis]

func _show_banner(value: String) -> void:
    if banner:
        banner.text = value

func _add_box(pos: Vector3, size: Vector3, color: Color, solid: bool) -> MeshInstance3D:
    var mesh_node := MeshInstance3D.new()
    var mesh := BoxMesh.new()
    mesh.size = size
    mesh_node.mesh = mesh
    mesh_node.position = pos
    mesh_node.material_override = _material(color)
    add_child(mesh_node)
    if solid:
        var body := StaticBody3D.new()
        body.position = pos
        var cs := CollisionShape3D.new()
        var shape := BoxShape3D.new()
        shape.size = size
        cs.shape = shape
        body.add_child(cs)
        add_child(body)
    return mesh_node

func _material(color: Color) -> StandardMaterial3D:
    var m := StandardMaterial3D.new()
    m.albedo_color = color
    m.roughness = 0.62
    return m

func _make_tree(pos: Vector3) -> void:
    var trunk := _add_box(pos+Vector3(0,2,0),Vector3(0.9,4,0.9),Color(0.28,0.16,0.08),false)
    var crown := MeshInstance3D.new()
    var mesh := SphereMesh.new()
    mesh.radius = 3.0
    mesh.height = 5.5
    crown.mesh = mesh
    crown.position = pos+Vector3(0,5.0,0)
    crown.material_override = _material(Color(0.08,0.3+randf()*0.18,0.13))
    add_child(crown)

func _unhandled_input(event: InputEvent) -> void:
    if event.is_action_pressed("ui_cancel"):
        get_tree().quit()
