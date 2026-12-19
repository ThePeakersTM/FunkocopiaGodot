class_name MobileSupportButton extends Button

@export var fake_disabled := false

var _asfghik = false

func _ready() -> void:
	mouse_entered.connect(func(): _asfghik = true )
	mouse_exited.connect( func(): _asfghik = false)

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		if _asfghik:
			pressed.emit()
