extends Room

@onready var gf_chair := $GFChair
@onready var boobs_interaction := $GFChair/Boobs
@onready var camera := $"../Camera2D"

@onready var dart_cake := $FunnyThings/DartCake
@onready var dart_cake_interaction := $FunnyThings/DartCake/Control
@onready var dart_cake_sound := $FunnyThings/DartCake/Sound

@onready var fih := $FunnyThings/Fih
@onready var fih_interaction := $FunnyThings/Fih/Control
@onready var fih_sound := $FunnyThings/Fih/Sound

@onready var outlet := $FunnyThings/Outlet
@onready var outlet_interaction := $FunnyThings/Outlet/Control
@onready var outlet_sound := $FunnyThings/Outlet/Sound

@onready var computer_screen := $ComputerScreen
@onready var computer_screen_interaction := $ComputerScreen/Control

@onready var clockey := $Clockey
@onready var clockey_interaction := $Clockey/Control

@onready var plug := $Plug
@onready var plug_interaction := $Plug/Control
@onready var plug_sound := $Plug/Sound

@onready var vent_door := $LilDoor
@onready var vent_door_interaction := $LilDoor/Control

@onready var calendar_interaction := $Calendar
@onready var tutorial_interaction := $Tutorial

@onready var door := $Door
@onready var door_interaction := $Door/Control

@onready var clockey_appear := $ClockeyAppear
@onready var clockey_dialog := $ClockeyAppear/Dialog
@onready var clockey_stop_collision := $Collision/CollisionShape2D7

@onready var soccer_ball := $SoccerBall
@onready var soccer_ball_interaction := $SoccerBall/Control
@onready var soccer_ball_ui := $SoccerBallUI

var touching_boobs := false

var touching_dart_cake := false
var touching_fih := false
var touching_outlet := false

var touching_clockey := false
var touching_plug := false
var touching_computer_screen := false
var touching_vent_door := false
var touching_tutorial := false
var touching_calendar := false
var touching_door := false

var touching_soccer_ball := false

var blink_timer := 25

func _ready() -> void:
	gf_chair.play("spin")
	boobs_interaction.mouse_entered.connect(func(): touching_boobs = true )
	boobs_interaction.mouse_exited.connect( func(): touching_boobs = false)
	
	dart_cake.play("idle")
	dart_cake_interaction.mouse_entered.connect(func(): touching_dart_cake = true )
	dart_cake_interaction.mouse_exited.connect( func(): touching_dart_cake = false)
	
	fih.play("idle")
	fih_interaction.mouse_entered.connect(func(): touching_fih = true )
	fih_interaction.mouse_exited.connect( func(): touching_fih = false)
	
	outlet.play("idle")
	outlet_interaction.mouse_entered.connect(func(): touching_outlet = true )
	outlet_interaction.mouse_exited.connect( func(): touching_outlet = false)
	
	computer_screen.self_modulate = Color.TRANSPARENT
	computer_screen.play()
	computer_screen_interaction.mouse_entered.connect(func(): touching_computer_screen = true )
	computer_screen_interaction.mouse_exited.connect( func(): touching_computer_screen = false)
	
	plug.modulate = Color.WHITE
	plug_interaction.mouse_entered.connect(func(): touching_plug = true )
	plug_interaction.mouse_exited.connect( func(): touching_plug = false)
	
	clockey_interaction.mouse_entered.connect(func(): touching_clockey = true )
	clockey_interaction.mouse_exited.connect( func(): touching_clockey = false)
	
	vent_door_interaction.mouse_entered.connect(func(): touching_vent_door = true )
	vent_door_interaction.mouse_exited.connect( func(): touching_vent_door = false)
	
	calendar_interaction.mouse_entered.connect(func(): touching_calendar = true )
	calendar_interaction.mouse_exited.connect( func(): touching_calendar = false)
	
	tutorial_interaction.mouse_entered.connect(func(): touching_tutorial = true )
	tutorial_interaction.mouse_exited.connect( func(): touching_tutorial = false)

	door.visible = false
	door_interaction.mouse_entered.connect(func(): touching_door = true )
	door_interaction.mouse_exited.connect( func(): touching_door = false)
	
	if SaveSystem.get_data("in_computer", false) == true:
		plug.modulate = Color.TRANSPARENT
		plug_connected = true
		computer_screen.modulate = Color.WHITE
		load_overlay("computer", false)
		player.global_position = plug.global_position + Vector2(150, 280)
		player.anim_facing_direction = "RR"
	
	clockey_appear.visible = false
	
	clockey_dialog.finished.connect(func():
		if clockey_appear.animation == "talk":
			clockey_appear.play("idle")
			get_tree().create_timer(1).timeout.connect(func():
				BaldiTransition.change_scene(
					"res://songs/times out/times_out.tscn"
				)
			)
	)
	
	soccer_ball_interaction.mouse_entered.connect(func(): touching_soccer_ball = true )
	soccer_ball_interaction.mouse_exited.connect( func(): touching_soccer_ball = false)

	soccer_ball_ui.hide()

var plug_connected := false

func _face_player_up() -> void:
	if player.anim_facing_direction == "DR":
		player.anim_facing_direction = "UR"
	elif player.anim_facing_direction == "DD":
		player.anim_facing_direction = "UU"
	elif player.anim_facing_direction == "DL":
		player.anim_facing_direction = "UL"

func _fake_visible(condition: bool) -> Color:
	return Color.WHITE if condition else Color.TRANSPARENT

var appeared := false

func _process(_delta: float) -> void:
	if SaveSystem.get_data("in_computer", false) == true:
		if overlay_exists("tutorial") and get_overlay("tutorial").visible:
			get_overlay("tutorial").hide()
		if overlay_exists("computer") and get_overlay("computer").visible:
			player.set_pos(plug.global_position + Vector2(150, 280))
	
	blink_timer += 1
	if camera.in_ui: return
	set_mouse_mode(boobs_interaction,
		[                     Cursor.MODE_INTERACT,                    Cursor.MODE_NORMAL],
		Control.CURSOR_FORBIDDEN
	)
	set_mouse_mode(tutorial_interaction,
		[Cursor.MODE_OBSERVE, Cursor.MODE_INTERACT                                       ])
	set_mouse_mode(computer_screen_interaction,
		[Cursor.MODE_OBSERVE, Cursor.MODE_INTERACT                                       ])
	set_mouse_mode(plug_interaction,
		[Cursor.MODE_OBSERVE, Cursor.MODE_INTERACT                                       ])
	set_mouse_mode(clockey_interaction,
		[Cursor.MODE_OBSERVE,                       Cursor.MODE_SPEAK                    ])
	set_mouse_mode(vent_door_interaction,
		[Cursor.MODE_OBSERVE, Cursor.MODE_INTERACT                                       ])
	set_mouse_mode(calendar_interaction,
		[Cursor.MODE_OBSERVE,                       Cursor.MODE_SPEAK                    ])
	set_mouse_mode(soccer_ball_interaction,
		[Cursor.MODE_OBSERVE, Cursor.MODE_INTERACT, Cursor.MODE_SPEAK                    ])
	clockey_stop_collision.disabled = not (overlay_exists("computer") and 0 in get_overlay("computer").got_doors)
	if clockey_appear.frame == 10 and clockey_appear.animation == "appear":
		clockey_appear.play("idle")
		get_tree().create_timer(0.5).timeout.connect(func():
			clockey_appear.play("talk")
			clockey_dialog.play()
		)
	
	if player.position.x < 750 and player.position.y < 805:
		if overlay_exists("computer") and 0 in get_overlay("computer").got_doors:
			player.can_process_data = false
			player.play("idle")
			if not appeared:
				clockey.visible = false
				clockey_appear.visible = true
				clockey_appear.play("appear")
				appeared = true
	
	if player.global_position.y < soccer_ball.global_position.y + 125:
		soccer_ball.z_index = 5
	else:
		soccer_ball.z_index = 0
	
	if player.position.y <= 595:
		var y_factor = (player.position.y - 315) / 280
		var thing = round(((y_factor * 1.5) + 3.5) * 5) / 5
		player.scale = Vector2(thing, thing)
		player.anim_sprite.offset.y = -(y_factor) - 30
	else:
		player.scale = Vector2(5, 5)
		player.anim_sprite.offset.y = -32
	var clockey_cx = clockey.position.x + 80
	var player_cx = player.position.x
	var clockey_dir = ""
	if abs(Vector2(clockey_cx, 0).distance_to(Vector2(player_cx, 0))) < 200:
		clockey_dir = "front"
	elif player_cx < clockey_cx:
		clockey_dir = "left"
	else:
		clockey_dir = "right"
	if clockey.animation != clockey_dir + "_blink":
		clockey.play(clockey_dir + "_idle")
	if blink_timer > 3500:
		blink_timer = 0
		clockey.play(clockey_dir + "_blink")
	if clockey.animation == clockey_dir + "_blink" and clockey.frame == 2:
		clockey.play(clockey_dir + "_idle")
	if dart_cake.animation == "anim" and dart_cake.frame == 23:
		dart_cake.play("idle")
	if fih.animation == "anim" and fih.frame == 8:
		fih.play("idle")
	if outlet.animation == "anim" and outlet.frame == 15:
		outlet.play("idle")
	if door.animation == "appear" and door.frame == 6:
		door.play("normal")
	computer_screen.self_modulate = _fake_visible(
		plug.modulate.a < 1 and (overlay_exists("computer") and get_overlay("computer").powered_on)
	)
	if Input.is_action_just_pressed("left_click"):
		if Cursor.current_mode == Cursor.MODE_INTERACT:
			if touching_plug:
				player.navigate_to(plug.global_position        + Vector2(100, 260), _on_plug, "sides")
			if touching_computer_screen:
				player.navigate_to(plug.global_position        + Vector2(150, 280), _on_comp, "sides")
			if touching_soccer_ball:
				player.navigate_to(soccer_ball.global_position + Vector2(250, 100), _on_sb,   "sides")
		if Cursor.current_mode == Cursor.MODE_OBSERVE:
			if touching_calendar:
				_face_player_up()
				load_overlay("calendar")
			if touching_clockey:
				_face_player_up()
				load_overlay("clockey")
			if touching_tutorial:
				player.navigate_to($PlayerSpawn.global_position, _on_tutor)
		if touching_boobs:
			if Cursor.current_mode in [Cursor.NORMAL, Cursor.INTERACT]:
				BoobExceptionHandler.exception()
		if touching_dart_cake:
			dart_cake.play("anim")
			dart_cake_sound.play()
		if touching_fih:
			fih.play("anim")
			fih_sound.play()
		if touching_outlet:
			outlet.play("anim")
			outlet_sound.play()
	
	plug.modulate = Color.TRANSPARENT if plug_connected else Color.WHITE

func _on_tutor() -> void:
	player.anim_facing_direction = "DD"
	player.can_process_data = false
	player.play("get_up", 1.0, true)

func _on_comp() -> void:
	player.anim_facing_direction = "RR"
	load_overlay("computer")

func _on_plug() -> void:
	plug_sound.play()
	player.anim_facing_direction = "RR"
	player.can_process_data = false
	player.play("plug", 1.0, plug_connected)

func _on_sb() -> void:
	pass

func on_plug() -> void:
	plug_connected = not plug_connected
