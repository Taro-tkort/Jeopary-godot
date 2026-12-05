extends Node

#Make both these subcats contain more info to the cell when creating
#identification
#colisionshape
#textsize

var scoreValues = [100, 200, 300, 400, 500]

#legend for controlling cell visibility
var cellsVisible: Array[Array] 

func _ready():
	#iniit QnA board
	
	#init cell visibility
	for y in range(boardQnA.size()):
		var row: Array[bool] = []
		for x in range(scoreValues.size() + 1):
			row.append(true)
		cellsVisible.append(row)

#Different categores and answers

var cat0: Array[String] = [
	"Samuel mix",
	"Hva heter nye programlederen i nytt på nytt", "Christian mikkelsen",
	"Hvem er norges riketse i dag", "Gustav Witzøe",
	"Nevn 5 nordmenn som scorte under årets fotball VM", "Haaland, Nusa, Østigård, Shjelderup, Asgaard, Holmgren Pedersen",
	"Hvor mye veier en slapp penis", "60-100 gram", 
	"Hvilket land har gjennomsnittlig størst pupper", "Norge"
]
var cat0bilder: Array[String] = [
	"",
	"", "",
	"", "",
	"", "",
	"", "",
	"", ""
]

var cat1: Array[String] = [
	"Alexs kulinariske bonanza",
	"Hvilken sild er dette?", "Saltsild",
	"Hvilken sild er dette?", "Supersalt sild",
	"Hvilken sild er dette?", "Sennepssild",
	"Hvilken sild er dette?", "Tomatsild",
	"Hvilken sild er dette?", "Sur sild"
]
var cat1bilder: Array[String] = [
	"",
	"", "",
	"", "",
	"", "",
	"", "",
	"", ""
]

var cat2: Array[String] = [
	"Sporten med Olav",
	"Hvor mange OL gull tok Klæbo i Milano Corina", "6",
	"Hvem slo ut Norge i fotball VM", "England med 2-1",
	"Hvilket land vant årets eurovisdion", "Bulgaria med Bangaranga",
	"Hvem vant fotball VM", "Spania vant over Argentina 1-0",
	"Hvor mange gull tok Norge totalt i Vinter OL", "18"
]

var cat2bilder: Array[String] = [
	"",
	"", "",
	"", "",
	"", "",
	"", "",
	"", ""
]

var cat3: Array[String] = [
	"Alkohol",
	"Hvorfor heter ey-bro ey-bro", "Eminem sin uttale av den svenske byen åbro",
	"Hva står V.S.O.P for", "Very Superior Old Pale",
	"Når ble absinthn lovlig i europa igjen", "2005",
	"Hvilken type er den dyreste alkolen på polet", "Whiskey",
	"Hva er den beste spriten i verden", "Lebron james Hennesy VSOP"
]

var cat3bilder: Array[String] = [
	"",
	"", "",
	"", "",
	"", "",
	"", "",
	"", ""
]

var cat4: Array[String] = [
	"Mika",
	"Når feirer man helligtrekongersdag, der Kaspar, Melkior og Baltasar kommer med gaver på kamelene sine", "6. Januar",
	"Hvem scorte det eneste målet i finalekampen mellom Spania og Argentina", "Ferran Torres",
	"Delfiakake inneholder to ingredienser lagvis, hvilke", "Kjeks og marsipan",
	"Hvilken romferd tok astronauter rundt månen i 2026 (første bemannede måneferd siden 2026)", "Artemis II",
	"Hva er den beste julebrusen?", "Hamars"
]

var cat4bilder: Array[String] = [
	"",
	"", "",
	"", "",
	"", "",
	"", "",
	"", ""
]

var cat5: Array[String] = [
	"Terror Tore",
	"Hvor mange kills er en MW2 harrier med perken Bling Pro", "7 kills",
	"hva gjør the weel i balatro", "1/4 sjanse for å gi jokeren din glins",
	"Spillet kjent for 'the inverse square root' for shading", "Quake",
	"hvilket ekte bilmerke tilhører gta bilen infernus", "Lamberjamber",
	"Utviklerne av dette spillet har sittet inne i hellas for spionasje", "Arma - bohemia interactive"
]

var cat5bilder: Array[String] = [
	"",
	"", "",
	"", "",
	"", "",
	"", "",
	"", ""
]

#complete collection of every cells answer and questions and cat
#question are odd nums and answ are equal cat is hardcoded 0
var boardQnA: Array[Array] = [cat0, cat1, cat2, cat3, cat4, cat5]
var boardQnAPictures: Array[Array] = [cat0bilder, cat1bilder, cat2bilder, cat3bilder, cat4bilder, cat5bilder]
var cell_width = (1920.0 / boardQnA.size())
var cell_height = (1080.0 / boardQnA.size())
