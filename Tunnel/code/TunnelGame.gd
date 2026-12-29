extends Node3D

const SAVE_CONFIG_PATH := "user://saveconfig.tres"

@export var checkpoints: Array[int]
@export var sequenceurs_anneau: Array[Node]
@export var anim_terrain: AnimationPlayer

@export var index_checkpoint:= 0

@export var index_level:= ""


var config_handler:= ConfigHandler.new()

func _ready():
	
	RenderingServer.set_debug_generate_wireframes(true)
	%Player.get_viewport().debug_draw = get_viewport().DEBUG_DRAW_WIREFRAME
	config_handler.load_all()
	config_handler.apply_config()
	if MemoireCheckpoint.retient:
		if MemoireCheckpoint.niveau_retenu == index_level:
			index_checkpoint = MemoireCheckpoint.checkpoint_retenu
	
	load_checkpoint()
	




func load_checkpoint():
	var start_at = checkpoints[index_checkpoint]
	if start_at != 0:
		%Score.score = MemoireCheckpoint.score_retenu
		for sequenceur in sequenceurs_anneau:
			sequenceur.playing = true
			sequenceur.index_start = 1
		%GestionnaireColonnes.avancement_vitesse = %GestionnaireColonnes.liste_vitesses[index_checkpoint-1]
		%GestionnaireColonnes.index_anneau = index_checkpoint-1
	anim_terrain.play(anim_terrain.checkpoints_figures[index_checkpoint])
	if start_at > %Musique.total_beats:
		%Musique.replay = 1
		%Musique.anti_reste = %Musique.total_beats
		start_at = 58 + start_at - %Musique.anti_reste
	%Vies.actualiser_affichage()
	%Musique.play(start_at * (60.0 / %Musique.bpm))
