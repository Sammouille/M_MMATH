extends Control


func actualiser_affichage():
	for i in get_child(0).get_children():
		if i != get_child(0).get_child(0):
			i.queue_free()
	if MemoireCheckpoint.vies >= 1:
		get_child(0).get_child(0).show()
	if MemoireCheckpoint.vies > 1:
		for i in MemoireCheckpoint.vies - 1:
			get_child(0).add_child(get_child(0).get_child(0).duplicate())
