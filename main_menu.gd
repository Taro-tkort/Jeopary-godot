extends Node

@onready var menu_button = preload("res://menu_items/menu_button.tscn")
@onready var dvd_screensaver = preload("res://menu_items/dvd_screensaver.tscn")

@onready var board_scene = preload("res://playboard/jpordy board.tscn")

# menubuttons reference
var menuButtons = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#spawn tha muhfucking dvd screensaver
	var dvd_menu = dvd_screensaver.instantiate()
	add_child(dvd_menu)
	
	var data = [
		{"Sprite2D": preload("res://sprites/play.jpg"), "type": "play"},
		{"Sprite2D": preload("res://sprites/settings.jpg"), "type": "setting"},
		{"Sprite2D": preload("res://sprites/DLC.jpg"), "type": "DLC"},
		{"Sprite2D": preload("res://sprites/Cat.jpg"), "type": "Cat"},
		{"Sprite2D": preload("res://sprites/ftx_off.jpg"), "type": "ftx"}
	]
	for item in data:
		var button = menu_button.instantiate()
		button.sprite_texture = item.Sprite2D
		button.button_pressed.connect(_on_menu_button_pressed)
		button.button_type = item.type
		menuButtons.append(button)
		add_child(button)

	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_game():
	get_tree().change_scene_to_packed(board_scene)
	
func _on_menu_button_pressed(button_type: String):
	match button_type:
		"play":
			get_tree().change_scene_to_file("res://playboard/jpordy board.tscn")
		"settings":
			print("Settings clicked!")
		"dlc":
			print("DLC clicked!")
		"cat":
			print("Cat clicked!")
		"ftx":
			_fuck_up_the_textures()

func _fuck_up_the_textures():
	for item in menuButtons:
		item.sprite_texture = load("res://sprites/rc.jpg")
