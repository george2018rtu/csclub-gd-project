extends Label

func _ready() -> void:
	show()
	await get_tree().create_timer(3.0).timeout
	hide()
