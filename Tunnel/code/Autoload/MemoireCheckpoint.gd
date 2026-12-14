extends Node

var vies:= 3
var seuil_extra:= 10000
var retient:= false
var checkpoint_retenu:= 0
var score_retenu:= 0
var niveau_retenu:= ""

func _nouvelle_instance():
	vies = 3
	seuil_extra = 10000
	retient = false
	checkpoint_retenu = 0
	score_retenu = 0
	niveau_retenu = ""
