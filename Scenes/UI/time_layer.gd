extends CanvasLayer
@onready var label_time: Label = $LabelTime
@onready var label_coin: Label = $LabelCoin

func _ready() -> void:
	_update_coins()
	TimeManager.time_updated.connect(_on_time_updated)
	GlobalStats.money_changed.connect(_update_coins)

func _on_time_updated(_formatted_time: String, hour: int, _minute: int):
	label_time.text = "⌚ "+_formatted_time
	
func _update_coins():
	label_coin.text = "x"+str(GlobalStats.money)
