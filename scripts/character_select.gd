
extends Control

@onready var options = [
	$BasketOption1,
	$BasketOption2,
	$BasketOption3
]

var hovered_option: ColorRect = null
var select_sound: AudioStreamPlayer
var selection_in_progress: bool = false


func _ready() -> void:
	# Загружаем звук выбора персонажа
	select_sound = AudioStreamPlayer.new()
	select_sound.bus = "SFX"
	select_sound.process_mode = Node.PROCESS_MODE_ALWAYS

	var sound_path = "res://assets/sounds/звук при выборе персонажа.mp3"

	if ResourceLoader.exists(sound_path):
		select_sound.stream = load(sound_path)
	add_child(select_sound)

	for option in options:
		option.mouse_entered.connect(_on_option_mouse_entered.bind(option))
		option.mouse_exited.connect(_on_option_mouse_exited.bind(option))
		option.gui_input.connect(_on_option_gui_input.bind(option))

	update_overlays()
	update_characters()

#Доступность персонажей
func update_characters() -> void:
	for option in options:
		var unlocked = GameData.is_character_unlocked(option.name)

		option.modulate = Color.WHITE if unlocked else Color(0.417, 0.417, 0.417, 1.0)




func _on_option_mouse_entered(option: ColorRect) -> void:
	if not GameData.is_character_unlocked(option.name):
		return

	hovered_option = option
	update_overlays()


func _on_option_mouse_exited(option: ColorRect) -> void:
	if hovered_option == option:
		hovered_option = null

	update_overlays()


func update_overlays() -> void:
	for option in options:
		var character_image = option.get_node_or_null("CharacterImage")

		if character_image == null:
			continue

		if hovered_option == null:
		# Когда курсор не наведён — все персонажи обычные
			character_image.modulate = Color.WHITE
			character_image.scale = Vector2(0.35, 0.35)

		elif option == hovered_option:
		# Персонаж под курсором остаётся ярким и увеличивается
			character_image.modulate = Color.WHITE
			character_image.scale = Vector2(0.5, 0.5)

		else:
		# Остальные персонажи затемняются
			character_image.modulate = Color(0.4, 0.4, 0.4, 1.0)
			character_image.scale = Vector2(0.35, 0.35)

	


func _on_option_gui_input(event: InputEvent, option: ColorRect) -> void:
	if selection_in_progress:
		return

	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:

			if not GameData.is_character_unlocked(option.name):
				return

			selection_in_progress = true

			GameData.selected_character = option.name
			GameData.start_game_after_selection = true

			print("Выбран персонаж: ", GameData.selected_character)

			# Проигрываем звук выбора и ждём его окончания
			if select_sound.stream != null:
				select_sound.play()
				await select_sound.finished

			# Переходим к игровой сцене
			get_tree().change_scene_to_file("res://scenes/main.tscn")
