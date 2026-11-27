extends CanvasLayer

@onready var coin_text: RichTextLabel = $RichTextLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	coin_text.bbcode_enabled = true
	coin_text.scroll_active = false
	update_text()
func add_coin():
	GameState.coins += 1
	update_text()
func update_text():
	coin_text.text = "[font_size=32][img width=48 height=48 region=0,0,16,16]res://assets/coin.png[/img] x %d[/font_size]" % GameState.coins
