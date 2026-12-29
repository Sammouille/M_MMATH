extends Control

@export var next_level_path: String

@onready var menu:= preload("res://Tunnel/scenes/menu_principal.tscn")

@export var difficulty:= 1

@export var index_level: String = "1a"

var text_highscore:= "[center][wave amp=50.0 freq=5.0 connected=1]New HIGHSCORE!"

const SAVE_GAME_PATH := "user://savegame.tres"

var config_handler:= ConfigHandler.new()

var finished:= false

var score_checkpoint: int

func show_menu(_finished: bool, final_score: int):
	finished = _finished
	
	if finished:
		%ScoreFinal.text = "[center]Flight succeed !
Score : %0*d" % [5,int(final_score)]
		config_handler.load_all()
		if config_handler.new_score(index_level, final_score, difficulty):
			%Comparator.text = text_highscore
		else:
			%Comparator.text = "[center]Highscore : %0*d" % [5,int(config_handler.scores.get(index_level))]
		%Comparator.show()
		%NextLevel.disabled = false
		%NextLevel.grab_focus()
		%Continue.disabled = true
	
	# Cas spécial pour dernier niçveau ?
	#elif index_level > 4:
		#%Quit.grab_focus()
		#%NextLevel.disabled = true
	elif MemoireCheckpoint.vies > 0:
		%ScoreFinal.text = "[center]Plane crashed !
Remaining tries :  %d" % int(MemoireCheckpoint.vies)
		%NextLevel.disabled = true
		%Continue.disabled = false
		%Continue.grab_focus()
	
	else:
		%ScoreFinal.text = "[center]Game over !
Score : %0*d" % [5,int(final_score)]
		%NextLevel.disabled = true
		%Continue.disabled = true
		%Quit.grab_focus()
	
	show()


func _continue():
	MemoireCheckpoint.vies -= 1
	MemoireCheckpoint.retient = true
	MemoireCheckpoint.niveau_retenu = index_level
	MemoireCheckpoint.checkpoint_retenu = %GestionnaireColonnes.index_anneau
	MemoireCheckpoint.score_retenu = score_checkpoint
	get_tree().reload_current_scene()

func _next_level() -> void:
	MemoireCheckpoint.retient = false
	MemoireCheckpoint.niveau_retenu = ""
	MemoireCheckpoint.checkpoint_retenu = 0
	MemoireCheckpoint.score_retenu = 0
	if next_level_path:
		get_tree().change_scene_to_file(next_level_path)

func _on_quit_pressed() -> void:
	MemoireCheckpoint.retient = false
	MemoireCheckpoint.niveau_retenu = ""
	MemoireCheckpoint.checkpoint_retenu = 0
	MemoireCheckpoint.score_retenu = 0
	get_tree().change_scene_to_packed(menu)
