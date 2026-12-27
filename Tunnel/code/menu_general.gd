extends Control

signal menu_outed

var active:= true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	highlight_deplacement(0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	rotation = %FollowCam.rotation.z

func options():
	pass

func quit():
	get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", 0, 2.0)
	await get_tree().create_tween().tween_property(%Musique, "pitch_scale", 0, 2.0).finished
	get_tree().quit()

func play():
	%AnimationPlayerTerrain.play("menu_to_level")
	menu_out()
	await menu_outed
	var starting_beat = %Musique.last_beat + 4 - (%Musique.last_beat % 4)
	%MenuNiveaux.active = true
	%MenuNiveaux.show()
	%MenuNiveaux.beat_draw = starting_beat

func intro():
	%Player.menuing = false
	menu_out()
	await menu_outed
	var starting_beat = %Musique.last_beat + 4 - (%Musique.last_beat % 4)
	%SequenceurTuto.starting_beats.append(starting_beat)
	%SequenceurTuto2.starting_beats.append(starting_beat)
	%Tutooltip.begin_beat = starting_beat
	%Tutooltip.show()
	%AnimationPlayerTerrain.play("menu_to_tuto")

func back_from_tuto():
	get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", -20.0, 0.5)
	show()
	get_tree().create_tween().tween_property(self, "scale", Vector2(1, 1), 0.5)
	await get_tree().create_timer(1.0).timeout
	await get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", 3, 1.0).finished
	active = true
	%Player.menuing = true

func back_from_levels():
	%PrompterLevel.hide()
	get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", -20.0, 0.5)
	show()
	get_tree().create_tween().tween_property(self, "scale", Vector2(1, 1), 0.5)
	get_tree().create_tween().tween_property(%MenuNiveaux, "scale", Vector2(0,0), 0.5)
	await get_tree().create_timer(1.0).timeout
	for etiquette in %MenuNiveaux.get_children():
		etiquette.hide()
	%MenuNiveaux.hide()
	%MenuNiveaux.scale = Vector2(1, 1)
	await get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", 3, 1.0).finished
	active = true

func menu_out():
	active = false
	get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", 26, 0.5)
	get_tree().create_tween().tween_property(self, "scale", Vector2(3, 3), 0.5)
	await get_tree().create_timer(1.0).timeout
	hide()
	await get_tree().create_tween().tween_property(%GestionnaireColonnes, "avancement_vitesse", 3, 1.0).finished
	menu_outed.emit()

func _on_play_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			play()

func _on_play_mouse_entered() -> void:
	%Play.text = "[font_size=40][outline_color=purple][outline_size=20]Play"


func _on_play_mouse_exited() -> void:
	%Play.text = "[font_size=40][outline_color=black][outline_size=15]Play"


func _on_htp_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			intro()


func _on_htp_mouse_entered() -> void:
	%Htp.text = "[font_size=40][outline_color=orange][outline_size=20]How to play"


func _on_htp_mouse_exited() -> void:
	%Htp.text = "[font_size=40][outline_color=black][outline_size=15]How to play"


func _on_quit_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			quit()

func _on_quit_mouse_entered() -> void:
	%Quit.text = "[font_size=40][outline_color=blue][outline_size=20]Quit"


func _on_quit_mouse_exited() -> void:
	%Quit.text = "[font_size=40][outline_color=black][outline_size=15]Quit"


func _on_options_gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.pressed:
			options()


func _on_options_mouse_entered() -> void:
	%Options.text = "[font_size=40][outline_color=green][outline_size=20]Options"


func _on_options_mouse_exited() -> void:
	%Options.text = "[font_size=40][outline_color=black][outline_size=15]Options"

func highlight_deplacement(selection: int):
	if selection == 0:
		%Play.text = "[font_size=40][outline_color=purple][outline_size=20]Play"
		%Htp.text = "[font_size=40][outline_color=black][outline_size=15]How to play"
		%Quit.text = "[font_size=40][outline_color=black][outline_size=15]Quit"
		%Options.text = "[font_size=40][outline_color=black][outline_size=15]Options"
	elif selection == 1:
		%Play.text = "[font_size=40][outline_color=black][outline_size=15]Play"
		%Htp.text = "[font_size=40][outline_color=orange][outline_size=20]How to play"
		%Quit.text = "[font_size=40][outline_color=black][outline_size=15]Quit"
		%Options.text = "[font_size=40][outline_color=black][outline_size=15]Options"
	elif selection == 2:
		%Play.text = "[font_size=40][outline_color=black][outline_size=15]Play"
		%Htp.text = "[font_size=40][outline_color=black][outline_size=15]How to play"
		%Quit.text = "[font_size=40][outline_color=blue][outline_size=20]Quit"
		%Options.text = "[font_size=40][outline_color=black][outline_size=15]Options"
	elif selection == 3:
		%Play.text = "[font_size=40][outline_color=black][outline_size=15]Play"
		%Htp.text = "[font_size=40][outline_color=black][outline_size=15]How to play"
		%Quit.text = "[font_size=40][outline_color=black][outline_size=15]Quit"
		%Options.text = "[font_size=40][outline_color=green][outline_size=20]Options"

func _on_gestionnaire_colonnes_deplacement_colonne(i_colonne: int) -> void:
	if active:
		if i_colonne == 4 or i_colonne == 5:
			highlight_deplacement(0)
		elif i_colonne == 6 or i_colonne == 7:
			highlight_deplacement(1)
		elif i_colonne == 0 or i_colonne == 1:
			highlight_deplacement(2)
		elif i_colonne == 2 or i_colonne == 3:
			highlight_deplacement(3)


func _on_player_select() -> void:
	if active:
		var colonne_select: int = %GestionnaireColonnes.index_player
		if colonne_select == 4 or colonne_select == 5:
			play()
		elif colonne_select == 6 or colonne_select == 7:
			intro()
		elif colonne_select == 0 or colonne_select == 1:
			quit()
		elif colonne_select == 2 or colonne_select == 3:
			options()
