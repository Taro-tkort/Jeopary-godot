extends Control

@onready var board_scene = preload("res://playboard/jpordy board.tscn")
var points
var questionText
var answerText
var questionPicture
var answerPicture

var cords

var state: int  = 0 # 0 is Q 1 is A
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$NextPage.pressed.connect(_tranfer_page)
	
	$Label.size
	$Label.text = questionText
	$picture.texture = load(GlobalDatabase.boardQnAPictures[cords[0]][cords[1] * 2 - 1])
	
	# 0 1 - 1 2 
	# 0 2 = 3 4
	# 0 3 = 5 6
	# 0 4 = 6 7
	# 0 5 = 8 9


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _tranfer_page():
	if state < 1 : 
		$Label.text = answerText
		$picture.texture = load(GlobalDatabase.boardQnAPictures[cords[0]][cords[1]  * 2])
		state += 1
	else :
		get_tree().change_scene_to_file("res://playboard/jpordy board.tscn")
