extends Overlay

@onready var page := $Page
@onready var page_corner := $PageCorner
@onready var page_corner_interaction := $PageCorner/Button
@onready var page_flip := $PageFlip

var current_page := 0

func _ready() -> void:
	page.animation = "Page"
	page.frame = current_page
	page_corner.animation = "PageCorner"
	page_corner.frame = current_page
	page_corner_interaction.pressed.connect(func():
		current_page = (current_page + 1) % 5
		page.play("Page")
		page.frame = current_page
		page_corner.frame = current_page
		page_flip.play()
	)
	page_corner_interaction.mouse_entered.connect(func():
		page_corner.animation = "PageCornerHover"
	)
	page_corner_interaction.mouse_exited.connect(func():
		page_corner.animation = "PageCorner"
	)
	
	super._ready()

func _process(delta: float) -> void:
	if current_page == 0:
		if Options.controller:
			page.play("PageXB")
		elif Options.mobile:
			page.play("PageMB")
		else:
			page.play("Page")
	else:
		page.frame = current_page
	page_corner.frame = current_page
	super._process(delta)
