extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if not body.is_in_group("player"):
		return
		
	var canvas_layer = get_tree().get_first_node_in_group("coin_counter")
	canvas_layer.add_coin()
	queue_free()
