extends Control

var begin_beat:= -1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_musique_on_beat(beat: int) -> void:
	if begin_beat != -1:
		var referential_beat = beat - begin_beat
		if referential_beat == 0:
			%Obstacles.show()
		elif referential_beat == 2:
			%Left.show()
		elif referential_beat == 4:
			%Right.show()
		elif referential_beat == 12:
			%Obstacles.hide()
		elif referential_beat == 14:
			%Left.hide()
		elif referential_beat == 16:
			%Right.hide()
		elif referential_beat == 40:
			%Takeoff.show()
		elif referential_beat == 47:
			%Takeoff.hide()
		elif referential_beat == 48:
			%Glide.show()
		elif referential_beat == 55:
			%Glide.hide()
		elif referential_beat == 56:
			%Orange.show()
		elif referential_beat == 58:
			%Under.show()
		elif referential_beat == 68:
			%Orange.hide()
		elif referential_beat == 70:
			%Under.hide()
		elif referential_beat == 72:
			%Over.show()
		elif referential_beat == 80:
			%Over.hide()
		elif referential_beat == 104:
			%AnimationPlayerTerrain.play("tuto_to_menu")
			begin_beat = -1
			hide()
			%MenuGeneral.back_from_tuto()
