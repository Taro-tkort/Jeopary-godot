extends Node2D

@onready var cell_scene = preload("res://playboard/cell/qCell.tscn")
@onready var qboard = preload("res://QnAboard/qna_board.tscn")

#We wanna se where we should store the actual QnA data :/
func _ready():
	create_grid()

#unit of a function, should be i
func create_grid():
	for col in range(GlobalDatabase.boardQnA.size()):
		
		# Category header
		var header = cell_scene.instantiate()
		$GridContainer.add_child(header)
		header.position = Vector2(col * GlobalDatabase.cell_width, 0)
		header.qlabel = GlobalDatabase.boardQnA[col][0]
		header.isHeader = true
		
		# Score cells
		for row in range(GlobalDatabase.scoreValues.size()):
			var cell = cell_scene.instantiate()
			if GlobalDatabase.cellsVisible[col][row + 1]:
				$GridContainer.add_child(cell)
				cell.position = Vector2(col * GlobalDatabase.cell_width, (row + 1) * GlobalDatabase.cell_height)
				cell.gridCords = [col, row + 1]
				cell.qlabel = str(GlobalDatabase.scoreValues[row])
				cell.points = str(GlobalDatabase.scoreValues[row])
				cell.questionText = GlobalDatabase.boardQnA[col][row * 2 + 1]
				cell.answerText = GlobalDatabase.boardQnA[col][row * 2 + 2]
				#cell.questionPicture = ""
				#cell.answerPicture = ""
				#cell.labelPicture = ""
				cell.cell_pressed.connect(_on_question_cell_pressed)
				#cell.labelPicture = load("") #the texture
	
# connect cell emit to scene change for QnA
func _on_question_cell_pressed(points, questionText, answerText, questionPicture, answerPicture, gridCords):
	#¤get_tree().change_scene_to_file("res://QnAboard/qna_board.tscn")
	
	var scene = load("res://QnAboard/qna_board.tscn").instantiate()

	scene.points = points
	scene.questionText = questionText
	scene.answerText = answerText
	scene.questionPicture = questionPicture
	scene.answerPicture = answerPicture
	scene.cords = gridCords

	get_tree().root.add_child(scene)
	get_tree().current_scene.queue_free()
	get_tree().current_scene = scene
