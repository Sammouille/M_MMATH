extends AnimationPlayer

@export var transitions = {}
@export var checkpoints_figures : Array[String]


func _on_musique_on_beat(beat: int) -> void:
	if transitions.has(beat):
		play(transitions[beat])
