extends Control

@export var labels: Array[RichTextLabel]
@export var timing: Array[int]



func _on_musique_on_beat(beat: int) -> void:
	if timing.has(beat):
		var i_timing = timing.find(beat)
		if i_timing % 2 == 0:
			labels[i_timing/2].show()
		else:
			labels[(i_timing-1)/2].hide()
