extends Node

var vies:= 3
var seuil_extra:= 10000
var retient:= false
var checkpoint_retenu:= 0
var score_retenu:= 0
var niveau_retenu:= ""

func _nouvelle_instance(difficulte:= 0):
	match difficulte:
		0:
			vies = 7
		1:
			vies = 3
		2:
			vies = 5
	seuil_extra = 10000
	retient = false
	checkpoint_retenu = 0
	score_retenu = 0
	niveau_retenu = ""
