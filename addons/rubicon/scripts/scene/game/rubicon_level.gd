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

const _SING_STRENGTH := 25.0

func _get_sing_offset(character: RubiconCharacter) -> Vector2:
	if character == null or character.animation_player == null:
		return Vector2.ZERO
	
	var anim := String(character.animation_player.current_animation)
	if anim.begins_with("sing_left"):
		return Vector2(-_SING_STRENGTH, 0)
	elif anim.begins_with("sing_down"):
		return Vector2(0, _SING_STRENGTH)
	elif anim.begins_with("sing_up"):
		return Vector2(0, -_SING_STRENGTH)
	elif anim.begins_with("sing_right"):
		return Vector2(_SING_STRENGTH, 0)
	return Vector2.ZERO

func _process(_delta: float) -> void:
	var cam := get_node_or_null("RubiconInterpolatedCamera2D") as RubiconInterpolatedCamera2D
	if cam == null:
		return
	var pos_setter := cam.get_node_or_null("RubiconPositionSetter") as RubiconPositionSetter
	var player_p := get_node_or_null("PlayerCameraPoint") as Marker2D
	var dad_p := get_node_or_null("OpponentCameraPoint") as Marker2D
	if pos_setter == null or player_p == null or dad_p == null:
		push_warning("Camera nodes missing")
		return
	
	match pos_setter.current_point:
		"Opponent":
			cam.position_interpolate_target = dad_p.global_position + _get_sing_offset(opponent)
		"Player":
			cam.position_interpolate_target = player_p.global_position + _get_sing_offset(player)
