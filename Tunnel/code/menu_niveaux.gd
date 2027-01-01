extends Control

var active:= false

var easy:= true

var hard:= false

@export_multiline() var titles : Array[String]

var levels_facile: Array[PackedScene] = [
	preload("res://Tunnel/scenes/niveaux/easy/niveau_e1a.tscn"),
	preload("res://Tunnel/scenes/niveaux/easy/niveau_e2a.tscn"),
	preload("res://Tunnel/scenes/niveaux/easy/niveau_e3.tscn"),
	preload("res://Tunnel/scenes/niveaux/easy/niveau_e2b.tscn"),
	preload("res://Tunnel/scenes/niveaux/easy/niveau_e1b.tscn")
]
var levels_normal: Array[PackedScene]= [
	preload("res://Tunnel/scenes/niveaux/normal/niveau_n1a.tscn"),
	preload("res://Tunnel/scenes/niveaux/normal/niveau_n2a.tscn"),
	preload("res://Tunnel/scenes/niveaux/normal/niveau_n3.tscn"),
	preload("res://Tunnel/scenes/niveaux/normal/niveau_n2b.tscn"),
	preload("res://Tunnel/scenes/niveaux/normal/niveau_n1b.tscn")
]
var levels_hard: Array[PackedScene]= [
	preload("res://Tunnel/scenes/niveaux/hard/niveau_h1a.tscn"),
	preload("res://Tunnel/scenes/niveaux/hard/niveau_h2a.tscn"),
	preload("res://Tunnel/scenes/niveaux/hard/niveau_h3.tscn"),
	preload("res://Tunnel/scenes/niveaux/hard/niveau_h2b.tscn"),
	preload("res://Tunnel/scenes/niveaux/hard/niveau_h1b.tscn")
]

var format_prompter:= "[font_size=30][outline_size=15]"

@onready var all_labels:= [%Level1a,
	%Level2a,
	%Level3,
	%Level2b,
	%Level1b,
	%OneGo,
	%Back,
	%Difficulty,
]

var beat_draw:= -1

var config_handler:= ConfigHandler.new()

var labels_entries:= {"1a" : "Level 1a",
"2a" : "Level 2a",
"3" : "Level 3",
"2b" : "Level 2b",
"1b" : "Level 1b",
"one_go" : "one go run"
}

var base_formating:= "[font_size=24][outline_color=black][outline_size=15]"

var selected_formating:= "[font_size=24][outline_size=20]"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	config_handler.load_all()
	load_labels()
	apply_labels()
	if config_handler.last_difficulty == 0:
		easy = true
		hard = false
	elif config_handler.last_difficulty == 1:
		easy = false
		hard = false
	elif config_handler.last_difficulty == 2:
		easy = false
		hard = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	rotation = %FollowCam.rotation.z
	
	if %GestionnaireColonnes.index_player == 5:
		if Input.is_action_just_pressed("ui_down"):
				if easy:
					easy = false
					config_handler.set_difficulty(1)
				elif hard:
					hard = false
					easy = true
					config_handler.set_difficulty(0)
				else:
					hard = true
					config_handler.set_difficulty(2)
				actualiser_difficulte()
		elif Input.is_action_just_pressed("ui_up"):
				if hard:
					easy = false
					hard = false
					config_handler.set_difficulty(1)
				elif easy:
					easy = false
					hard = true
					config_handler.set_difficulty(2)
				else:
					hard = false
					easy = true
					config_handler.set_difficulty(0)
				actualiser_difficulte()
			

func back():
	active = false
	%AnimationPlayerTerrain.play("level_to_menu")
	%MenuGeneral.back_from_levels()

func load_labels():
	if easy:
		labels_entries.set("1a","Level 1a")
		if config_handler.scores.get("1a") > 0 or config_handler.scores_facile.get("1a"):
			labels_entries.set("2a","Level 2a")
		else:
			labels_entries.set("2a","[color=web_gray]Level 2a")
		
		if config_handler.scores.get("2a") > 0 or config_handler.scores_facile.get("2a"):
			labels_entries.set("3","Level 3")
		else:
			labels_entries.set("3","[color=web_gray]Level 3")
		
		if config_handler.scores.get("3") > 0 or config_handler.scores_facile.get("3"):
			labels_entries.set("2b","Level 2b")
		else:
			labels_entries.set("2b","[color=web_gray]Level 2b")
		
		if config_handler.scores.get("2b") > 0 or config_handler.scores_facile.get("2b"):
			labels_entries.set("1b","Level 1b")
		else:
			labels_entries.set("1b","[color=web_gray]Level 1b")
			
	elif hard:
		if config_handler.scores.get("1b"):
			labels_entries.set("1a","Level 1a")
		if config_handler.scores_hard.get("1a") > 0:
			labels_entries.set("2a","Level 2a")
		else:
			labels_entries.set("2a","[color=web_gray]Level 2a")
		
		if config_handler.scores_hard.get("2a") > 0:
			labels_entries.set("3","Level 3")
		else:
			labels_entries.set("3","[color=web_gray]Level 3")
		
		if config_handler.scores_hard.get("3") > 0:
			labels_entries.set("2b","Level 2b")
		else:
			labels_entries.set("2b","[color=web_gray]Level 2b")
		
		if config_handler.scores_hard.get("2b") > 0:
			labels_entries.set("1b","Level 1b")
		else:
			labels_entries.set("1b","[color=web_gray]Level 1b")
		
	else:
		labels_entries.set("1a","Level 1a")
		if config_handler.scores.get("1a") > 0:
			labels_entries.set("2a","Level 2a")
		else:
			labels_entries.set("2a","[color=web_gray]Level 2a")
		
		if config_handler.scores.get("2a") > 0:
			labels_entries.set("3","Level 3")
		else:
			labels_entries.set("3","[color=web_gray]Level 3")
		
		if config_handler.scores.get("3") > 0:
			labels_entries.set("2b","Level 2b")
		else:
			labels_entries.set("2b","[color=web_gray]Level 2b")
		
		if config_handler.scores.get("2b") > 0:
			labels_entries.set("1b","Level 1b")
		else:
			labels_entries.set("1b","[color=web_gray]Level 1b")
	
	if config_handler.scores.get("1b") > 0:
		labels_entries.set("one_go", "one go run")
	else:
		labels_entries.set("one_go", "[color=web_gray]one go run")

func apply_labels():
	%Level1a.text = base_formating + labels_entries.get("1a")
	%Level2a.text = base_formating + labels_entries.get("2a")
	%Level3.text = base_formating + labels_entries.get("3")
	%Level2b.text = base_formating + labels_entries.get("2b")
	%Level1b.text = base_formating + labels_entries.get("1b")
	%OneGo.text = base_formating + labels_entries.get("one_go")

#func base_formating_exep(exception: int):
	#for i in all_labels.size():
		#if i != exception:
			#all_labels[i].text 

func _on_musique_on_beat(beat: int) -> void:
	if beat_draw != -1:
		match beat - beat_draw:
			0:
				%Difficulty.show()
			1:
				%Level1a.show()
			2:
				%Level2a.show()
			3:
				%Level3.show()
			4:
				%Level2b.show()
			5:
				%Level1b.show()
			6:
				%OneGo.show()
			7:
				%Back.show()
			8:
				%PrompterLevel.show()


func _on_level_1a_mouse_entered() -> void:
	%Level1a.text = "[outline_color=green_yellow]" + selected_formating + labels_entries.get("1a")
	print(labels_entries.get("1a"))


func _on_level_1a_mouse_exited() -> void:
	%Level1a.text = base_formating + labels_entries.get("1a")


func _on_level_1a_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 4
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[4]
			_on_gestionnaire_colonnes_deplacement_colonne(4)


func _on_level_2a_mouse_entered() -> void:
	%Level2a.text = "[outline_color=gold]" + selected_formating + labels_entries.get("2a")


func _on_level_2a_mouse_exited() -> void:
	%Level2a.text = base_formating + labels_entries.get("2a")


func _on_level_2a_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 3
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[3]
			_on_gestionnaire_colonnes_deplacement_colonne(3)


func _on_level_3_mouse_entered() -> void:
	%Level3.text = "[outline_color=sandy_brown]" + selected_formating + labels_entries.get("3")


func _on_level_3_mouse_exited() -> void:
	%Level3.text = base_formating + labels_entries.get("3")


func _on_level_3_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 2
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[2]
			_on_gestionnaire_colonnes_deplacement_colonne(2)


func _on_level_2b_mouse_entered() -> void:
	%Level2b.text = "[outline_color=firebrick]" + selected_formating + labels_entries.get("2b")


func _on_level_2b_mouse_exited() -> void:
	%Level2b.text = base_formating + labels_entries.get("2b")


func _on_level_2b_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 1
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[1]
			_on_gestionnaire_colonnes_deplacement_colonne(1)


func _on_level_1b_mouse_entered() -> void:
	%Level1b.text = "[outline_color=hot_pink]" + selected_formating + labels_entries.get("1b")


func _on_level_1b_mouse_exited() -> void:
	%Level1b.text = base_formating + labels_entries.get("1b")


func _on_level_1b_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 0
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[0]
			_on_gestionnaire_colonnes_deplacement_colonne(0)


func _on_one_go_mouse_entered() -> void:
	%OneGo.text = "[outline_color=medium_purple]" + selected_formating + labels_entries.get("one_go")


func _on_one_go_mouse_exited() -> void:
	%OneGo.text = base_formating + labels_entries.get("one_go")


func _on_one_go_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 7
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[7]
			_on_gestionnaire_colonnes_deplacement_colonne(7)


func _on_back_mouse_entered() -> void:
	%Back.text = "[outline_color=medium_blue]" + selected_formating + "back"


func _on_back_mouse_exited() -> void:
	%Back.text = base_formating + "back"


func _on_back_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			back()


func _on_difficulty_mouse_entered() -> void:
	%Difficulty.text = "[outline_color=turquoise]" + selected_formating + "difficulty"


func _on_difficulty_mouse_exited() -> void:
	%Difficulty.text = base_formating + "difficulty"


func _on_difficulty_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			%GestionnaireColonnes.index_player = 5
			%Player.aimed_repere = %GestionnaireColonnes.colonnes[5]
			_on_gestionnaire_colonnes_deplacement_colonne(5)

func highlight_deplacement(selection: int):
	if selection == 0:
		%Level1a.text = "[outline_color=green_yellow]" + selected_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		%PrompterLevel.text = format_prompter + titles[0] + "[font_size/]
[font_size=16] [font_size/]"
		if easy :
			if config_handler.scores_facile.get("1a") > 0:
				%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores_facile.get("1a")
			else:
				%PrompterLevel.text += "
[font_size=30]no highscore"
		else:
			if config_handler.scores.get("1a") > 0:
				%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores.get("1a")
			else:
				%PrompterLevel.text += "
[font_size=30]no highscore"
		
	elif selection == 1:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = "[outline_color=gold]" + selected_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		if easy :
			if config_handler.scores_facile.get("1a") > 0 or config_handler.scores.get("1a"):
				%PrompterLevel.text = format_prompter + titles[1] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores_facile.get("2a") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores_facile.get("2a")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		else:
			if config_handler.scores.get("1a") > 0:
				%PrompterLevel.text = format_prompter + titles[1] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores.get("2a") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores.get("2a")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		
	elif selection == 2:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = "[outline_color=sandy_brown]" + selected_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		if easy :
			if config_handler.scores_facile.get("2a") > 0 or config_handler.scores.get("2a"):
				%PrompterLevel.text = format_prompter + titles[2] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores_facile.get("3") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores_facile.get("3")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		else:
			if config_handler.scores.get("2a") > 0:
				%PrompterLevel.text = format_prompter + titles[2] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores.get("3") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores.get("3")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		
	elif selection == 3:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = "[outline_color=firebrick]" + selected_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		if easy :
			if config_handler.scores_facile.get("3") > 0 or config_handler.scores.get("3"):
				%PrompterLevel.text = format_prompter + titles[3] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores_facile.get("2b") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores_facile.get("2b")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		else:
			if config_handler.scores.get("3") > 0:
				%PrompterLevel.text = format_prompter + titles[3] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores.get("2b") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores.get("2b")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		
	elif selection == 4:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = "[outline_color=hot_pink]" + selected_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		if easy :
			if config_handler.scores_facile.get("2b") > 0 or config_handler.scores.get("2b"):
				%PrompterLevel.text = format_prompter + titles[4] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores_facile.get("1b") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores_facile.get("1b")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		else:
			if config_handler.scores.get("2b") > 0:
				%PrompterLevel.text = format_prompter + titles[4] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores.get("1b") > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores.get("1b")
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		
	elif selection == 5:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = "[outline_color=medium_purple]" + selected_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		if easy:
			if config_handler.scores_facile.get("1b") > 0 or config_handler.scores.get("1b"):
				%PrompterLevel.text = format_prompter + titles[5] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.scores_one_go[0] > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.scores_one_go[0]
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		else:
			if config_handler.scores.get("1b") > 0:
				%PrompterLevel.text = format_prompter + titles[5] + "[font_size/]
[font_size=16] [font_size/]"
				if config_handler.score_one_go[1] > 0:
					%PrompterLevel.text += "
[font_size=30]Highscore : %d" % config_handler.score_one_go[1]
				else:
					%PrompterLevel.text += "
[font_size=30]no highscore"
			else:
				%PrompterLevel.text = format_prompter + "[color=web_gray]LOCKED"
		
	elif selection == 6:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = "[outline_color=medium_blue]" + selected_formating + "back"
		%Difficulty.text = base_formating + "difficulty"
		
		%PrompterLevel.text = ""
		
	elif selection == 7:
		%Level1a.text = base_formating + labels_entries.get("1a") 
		%Level2a.text = base_formating + labels_entries.get("2a")
		%Level3.text = base_formating + labels_entries.get("3")
		%Level2b.text = base_formating + labels_entries.get("2b")
		%Level1b.text = base_formating + labels_entries.get("1b")
		%OneGo.text = base_formating + labels_entries.get("one_go")
		%Back.text = base_formating + "back"
		%Difficulty.text = "[outline_color=turquoise]" + selected_formating + "difficulty"
		actualiser_difficulte()

func actualiser_difficulte():
		load_labels()
		apply_labels()
		if %GestionnaireColonnes.index_player == 5:
			%PrompterLevel.text = format_prompter
			if easy:
				%PrompterLevel.text += "[color=green][outline_size=20][outline_color=cornflower_blue]peaceful[/outline_color][/outline_size][/color]

normal

freestyle"
			elif hard:
				%PrompterLevel.text += "peaceful

normal

[color=deep_pink][outline_size=20][outline_color=wheat]freestyle[/outline_color][/outline_size][/color]"
			else:
				%PrompterLevel.text += "peaceful

[color=purple][outline_size=20][outline_color=light_salmon]normal[/outline_color][/outline_size][/color]

freestyle"
		

func _on_gestionnaire_colonnes_deplacement_colonne(i_colonne: int) -> void:
	if active:
		if i_colonne == 4:
			highlight_deplacement(0)
		elif i_colonne == 5:
			highlight_deplacement(7)
		elif i_colonne == 6:
			highlight_deplacement(6)
		elif i_colonne == 7:
			highlight_deplacement(5)
		elif i_colonne == 0:
			highlight_deplacement(4)
		elif i_colonne == 1:
			highlight_deplacement(3)
		elif i_colonne == 2:
			highlight_deplacement(2)
		elif i_colonne == 3:
			highlight_deplacement(1)

func lancer_niveau(index: int):
	if easy:
		get_tree().change_scene_to_packed(levels_facile[index])
	elif hard:
		get_tree().change_scene_to_packed(levels_hard[index])
	else:
		get_tree().change_scene_to_packed(levels_normal[index])


func lancer_run():
	pass

func _on_player_select() -> void:
	if active:
		match %GestionnaireColonnes.index_player:
			0:
				lancer_niveau(4)
			1:
				lancer_niveau(3)
			2:
				lancer_niveau(2)
			3:
				lancer_niveau(1)
			4:
				lancer_niveau(0)
			5:
				if easy:
					easy = false
					config_handler.set_difficulty(1)
				elif hard:
					hard = false
					easy = true
					config_handler.set_difficulty(0)
				else:
					hard = true
					config_handler.set_difficulty(2)
				actualiser_difficulte()
			6:
				back()
			7:
				lancer_run()
