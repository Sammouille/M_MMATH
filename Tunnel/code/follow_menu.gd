extends Node3D

@export var vitesse:= 0.4

@export var player: Node3D

func _process(delta: float) -> void:
	var position_visee : Vector3 = %GestionnaireColonnes.p_get_current_track().global_position
	var moyenne_colonnes:= Vector3.ZERO
	for colonne in %GestionnaireColonnes.colonnes:
		moyenne_colonnes += colonne.global_position
	moyenne_colonnes /= %GestionnaireColonnes.colonnes.size()
	position_visee = moyenne_colonnes
	if global_position != position_visee:
		global_position = global_position.lerp(position_visee, vitesse)
	if global_basis != %GestionnaireColonnes.p_get_current_track().global_basis:
		global_basis = global_basis.slerp(%GestionnaireColonnes.p_get_current_track().global_basis, vitesse)
