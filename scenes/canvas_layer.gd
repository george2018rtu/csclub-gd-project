extends CanvasLayer

func _ready() -> void:
	$CoinText.bbcode_enabled = true
	$CoinText.scroll_active = false
	update_text()
	
func add_coin():
	GameState.coins += 1
	update_text()

func update_text():
	$CoinText.text = "[font_size=32][img width=48 height=48 region=0,0,16,16]res://assets/coin.png[/img] x %d[/font_size]" % GameState.coins
