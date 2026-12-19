@tool
extends Node2D

@export var spoopy: bool = false:
	set(val):
		if spoopy == val: return
		if val == true:
			$Bg.texture = load("res://assets/levels/maps/roomStage-spook/bg.png")
			$PcOnThing.sprite_frames = load("res://assets/levels/maps/roomStage-spook/pc_on_thing.tres")
		else:
			$Bg.texture = load("res://assets/levels/maps/roomStage/bg.png")
			$PcOnThing.sprite_frames = load("res://assets/levels/maps/roomStage/pc_on_thing.tres")
		$PcOnThing.play("default")
		$Godray.visible = val
		spoopy = val
		
		var dad := $ClockeyV2
		
		if val:
			dad.position = Vector2(258, 309)
		else:
			dad.position = Vector2(288, 379)
		
		var dad_anim_suffix = &"_scawy" if val else &""
		
		var mania_directions:Array[StringName] = [&"left", &"down", &"up", &"right"]
		for dir in mania_directions:
			for j in [&"sing_", &"miss_"]:
				dad.animations[
					j + dir
				] = &"sing_" + dir + dad_anim_suffix
		
		dad.dancing_animations[0] = &"dance_idle" + dad_anim_suffix
		
		dad.dancing_measure_step = 1.0 if val else 0.5

func _ready() -> void:
	$PcOnThing.play("default")
