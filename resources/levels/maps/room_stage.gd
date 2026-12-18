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
		dad.mania_anim_aliases = {
			"mania_lane0": "sing_left",
			"mania_lane1": "sing_down",
			"mania_lane2": "sing_up",
			"mania_lane3": "sing_right",
			"mania_lane0_miss": "sing_left",
			"mania_lane1_miss": "sing_down",
			"mania_lane2_miss": "sing_up",
			"mania_lane3_miss": "sing_right"
		}

func _ready() -> void:
	$PcOnThing.play("default")
