@tool
class_name RubiconLevel extends Node

@export var opponent: RubiconCharacter
@export var player: RubiconCharacter

@export var metadata : RubiconLevelMetadata:
	get:
		return _metadata
	set(val):
		_metadata = val
		
		if _metadata != null:
			RubiconTimeChange.update(_metadata.time_changes)
		
		changed.emit()

var clock : RubiconLevelClock

var _metadata : RubiconLevelMetadata

signal changed ## Is emitted when anything changes in the level.

func emit_changed() -> void:
	changed.emit()

func _get_configuration_warnings() -> PackedStringArray:
	var warnings : PackedStringArray
	
	if metadata == null:
		warnings.append(tr("Metadata file is null or could not be found. Rubicon levels need metadata to function."))
	elif metadata.time_changes.is_empty():
		warnings.append(tr("Metadata doesn't contain any time changes! Rubicon levels require at least one time change to function."))
	
	if clock == null:
		warnings.append(tr("Rubicon levels need a RubiconLevelClock child to function!"))
	
	return warnings

func _get_char_sing(char: RubiconCharacter) -> int:
	var p := char.animation_player
	if p.current_animation == "sing_left":
		return 0
	elif p.current_animation == "sing_down":
		return 1
	elif p.current_animation == "sing_up":
		return 2
	elif p.current_animation == "sing_right":
		return 3
	return -1

const _sing_strength = 50

func _calc_sing(idx: int) -> Vector2:
	if idx == 0:
		return Vector2(
			-_sing_strength,
			0
		)
	elif idx == 1:
		return Vector2(
			0,
			_sing_strength
		)
	elif idx == 2:
		return Vector2(
			0,
			-_sing_strength
		)
	elif idx == 3:
		return Vector2(
			_sing_strength,
			0
		)
	return Vector2.ZERO

func _process(_delta: float) -> void:
	var cam: RubiconInterpolatedCamera2D = get_node("RubiconInterpolatedCamera2D")
	var pos_setter: RubiconPositionSetter = cam.get_node("RubiconPositionSetter")
	var player_p: Marker2D = get_node("PlayerCameraPoint")
	var dad_p: Marker2D = get_node("OpponentCameraPoint")
	var mplayer_p: Marker2D = get_node("UnovedPoints/UnovedPlayerPoint")
	var mdad_p: Marker2D = get_node("UnovedPoints/UnovedOpponentPoint")
	
	var is_opp_turn = pos_setter.current_point == "Opponent"
	var is_player_turn = pos_setter.current_point == "Player"
	
	dad_p.global_position = mdad_p.global_position + _calc_sing(_get_char_sing(opponent))
	player_p.global_position = mplayer_p.global_position + _calc_sing(_get_char_sing(player))
	
	if is_opp_turn:
		cam.position_interpolate_target = dad_p.global_position
	elif is_player_turn:
		cam.position_interpolate_target = player_p.global_position
