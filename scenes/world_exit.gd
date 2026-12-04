extends Area2D

#in the Inspector, drag your player node into the Player field.
@export var player: CharacterBody2D

# in the Next World field, choose world_2.tscn.
@export_file("*.tscn") var next_world: String

#in Godot, @export makes a script variable appear in the Inspector so you can set its value in the editor.

func _ready() -> void:
	#when the level starts, tell Godot to call the _on_player_entered function whenever a physics body enters this exit.
	body_entered.connect(_on_player_entered)

func _on_player_entered(visitor: Node2D) -> void:
	#godot passes in the actual node that entered. We call it "visitor".
	if visitor == player:
		#queue the scene switch so Godot can finish handling the collision.
		get_tree().change_scene_to_file.call_deferred(next_world)
