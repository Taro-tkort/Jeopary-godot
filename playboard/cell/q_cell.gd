extends Node2D

signal cell_pressed
	
#storage for all aspects of the question

#setter for the label on the qboard
var qlabel: String:
	set(value):
		qlabel = value
		if $Label:
			$Label.text = value

var isHeader: bool

var gridCords: Array #X and Y of the cell

var points: int 
var questionText: String
var answerText: String
#setters and getters for textures
var questionPicture : Texture2D:
	set(value):
		questionPicture = value
		if $Sprite2D:
			$Sprite2D.texture = questionPicture
			
var answerPicture : Texture2D:
	set(value):
		answerPicture = value
		if $Sprite2D:
			$Sprite2D.texture = answerPicture
			
var labelPicture : Texture2D:
	set(value):
		answerPicture = value
		if $Sprite2D:
			$Sprite2D.texture = answerPicture 

func _input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.pressed and event.button_index == MOUSE_BUTTON_LEFT and not isHeader:
			$Label.text = "" #func for hiding it
			$Sprite2D.visible = false
			GlobalDatabase.cellsVisible[gridCords[0]][gridCords[1]] = false
			cell_pressed.emit(points, questionText, answerText, questionPicture, answerPicture, gridCords)
