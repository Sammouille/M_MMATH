extends Control


func actualiser_affichage():
	for i in get_child(0).get_children():
		if i != get_child(0).get_child(0):
			i.queue_free()
	if MemoireCheckpoint.vies >= 1:
		get_child(0).get_child(0).show()
	if MemoireCheckpoint.vies > 7:
		var etiquette: RichTextLabel = RichTextLabel.new()
		add_child(etiquette)
		etiquette.text = "[font_size=16] [font_size/]
[font_size=30][outline_size=15] * %d" %MemoireCheckpoint.vies
		etiquette.fit_content = true
		etiquette.autowrap_mode = TextServer.AUTOWRAP_OFF
		etiquette.offset_transform_position.y = 16.0
	elif MemoireCheckpoint.vies > 1:
		for i in MemoireCheckpoint.vies - 1:
			get_child(0).add_child(get_child(0).get_child(0).duplicate())
