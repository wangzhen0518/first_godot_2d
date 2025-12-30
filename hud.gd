extends CanvasLayer

signal start_game


func _ready() -> void:
    $StatusLabel.hide()


func reset_message():
    $Message.text = "Dodge the Creeps!"


func show_message(text: String):
    $Message.text = text
    $Message.show()
    $MessageTimer.start()


func show_game_over():
    show_message("Game Over")
    await $MessageTimer.timeout

    reset_message()
    $Message.show()
    await get_tree().create_timer(1.0).timeout
    $StartButton.show()


func update_status(score: int, health: int):
    $StatusLabel.text = "Score: {0}, Health: {1}".format([score, health])


func _on_start_button_pressed() -> void:
    $StartButton.hide()
    start_game.emit()


func _on_message_timer_timeout() -> void:
    $Message.hide()


func _on_start_game() -> void:
    $Message.hide()
