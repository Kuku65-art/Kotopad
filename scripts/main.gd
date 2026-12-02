extends Node2D

var score: int = 0
var lives: int = 3

var current_question: Dictionary = {}
var correct_answer_index: int = 0
var answer_checked: bool = false
const NOTIFICATION_FONT = preload("res://assets/character/PixelifySans-Medium.ttf")
# Настройки паузы
var is_paused: bool = false

# Скорости котиков
var cat_speeds: Array[float] = [160.0, 220.0, 300.0]

# Насколько увеличивается скорость со временем игры
var difficulty_bonus: float = 0.0

# Уведомления об открытии персонажей
var unlock_notification: Label
var unlock_messages: Array[String] = []
var notification_is_showing: bool = false

# Звуковые эффекты
var catch_sound: AudioStreamPlayer
var pause_sound: AudioStreamPlayer
var resume_sound: AudioStreamPlayer
var game_over_sound: AudioStreamPlayer


# Вопросы для викторины
var questions: Array[Dictionary] = [
	{
		"question": "Сколько будет 2+2?",
		"answers": ["3", "4", "5"],
		"correct": 1
	},
	{
		"question": "Сколько будет 5-2?",
		"answers": ["2", "3", "4"],
		"correct": 1
	},
	
	
	{
		"question": "Сколько слогов в слове «молоко»?",
		"answers": ["2", "3", "4"],
		"correct": 1
	},
	
	{
	"question": "Зимой и летом одним цветом. Ёлка, берёза или рябина?",
	"answers": ["1", "2", "3"],
	"correct": 0
	},
	
	{
		"question": "Без рук, без ног, а рисовать умеет. Дождь, мороз или ветер?",
		"answers": ["1", "2", "3"],
		"correct": 1
	},
	{
		"question": "Два конца, два кольца, посередине гвоздик. Ножницы, очки или ключ?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	{
		"question": "Висит груша — нельзя скушать. Лампа, яблоко или игрушка?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	{
		"question": "Не лает, не кусает, а в дом не пускает. Замок, собака или звонок?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	
	{
		"question": "В каком слове пишется мягкий знак: камыш() или мыш()?",
		"answers": ["1", "2", "3"],
		"correct": 1
	},
	
	{
		"question": "Выбери слово без ошибки: искусство или исскуство?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	
	{
		"question": "У кого есть шляпка,но нет головы: у гриба или человека?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	
	{
		"question": "Как правильно написать: коридор или каридор?",
		"answers": ["1", "2", "3"],
		"correct": 1
	},
	{
		"question": "Как правильно написать: интересный, интиресный?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	
	{
		"question": "Какая буква не обозначает звука: А, Ь или М?",
		"answers": ["1", "2", "3"],
		"correct": 1
	},
	{
		"question": "Как правильно написать: прекрасный или прикрасный?",
		"answers": ["1", "2", "3"],
		"correct": 0
	},
	
	{
		"question": "Сколько будет 3+4?",
		"answers": ["6", "7", "8"],
		"correct": 1
	},
	{
		"question": "Какое число больше?",
		"answers": ["5", "2", "4"],
		"correct": 0
	},
	{
		"question": "Сколько лап у двух котиков?",
		"answers": ["6", "8", "10"],
		"correct": 1
	},
	{
		"question": "Сколько будет 6+3?",
		"answers": ["8", "9", "10"],
		"correct": 1
	},
	{
		"question": "Сколько будет 10-4?",
		"answers": ["5", "6", "7"],
		"correct": 1
	},
	{
		"question": "Сколько будет 2×3?",
		"answers": ["5", "6", "8"],
		"correct": 1
	},
	{
		"question": "Сколько будет 4×2?",
		"answers": ["6", "8", "10"],
		"correct": 1
	},
	{
		"question": "Какое число меньше?",
		"answers": ["7", "3", "9"],
		"correct": 1
	},
	{
		"question": "Сколько будет 15-5?",
		"answers": ["10", "11", "9"],
		"correct": 0
	},
	{
		"question": "Сколько будет 5+7?",
		"answers": ["11", "12", "13"],
		"correct": 1
	},
	{
		"question": "Сколько будет 3×3?",
		"answers": ["6", "9", "12"],
		"correct": 1
	},
	{
		"question": "Какое число больше?",
		"answers": ["12", "15", "10"],
		"correct": 1
	},
	{
		"question": "Сколько лап у трёх котиков?",
		"answers": ["8", "10", "12"],
		"correct": 2
	},
	{
		"question": "Продолжи ряд: 2, 4, 6...",
		"answers": ["7", "8", "9"],
		"correct": 1
	},
	
	{
		"question": "Сколько будет 20-8?",
		"answers": ["12", "13", "14"],
		"correct": 0
	},
	{
		"question": "Какое число стоит между 8 и 10?",
		"answers": ["7", "9", "11"],
		"correct": 1
	},
	{
		"question": "У двух котиков по 4 лапы. Сколько лап всего?",
		"answers": ["6", "8", "12"],
		"correct": 1
	},
	{
		"question": "Сколько будет 7+6?",
		"answers": ["12", "13", "14"],
		"correct": 1
	},
	{
		"question": "Сколько будет 16:4?",
		"answers": ["2", "4", "6"],
		"correct": 1
	},
	{
		"question": "Какое число нечётное?",
		"answers": ["4", "8", "7"],
		"correct": 2
	},
	{
		"question": "Продолжи ряд: 5, 10, 15...",
		"answers": ["18", "20", "25"],
		"correct": 1
	},

	{
		"question": "Сколько будет 9+8?",
		"answers": ["16", "17", "18"],
		"correct": 1
	},
	{
		"question": "Сколько будет 18:3?",
		"answers": ["5", "6", "7"],
		"correct": 1
	},
	{
		"question": "Какое число самое большое?",
		"answers": ["14", "19", "17"],
		"correct": 1
	},
	{
		"question": "Сколько будет 30-12?",
		"answers": ["16", "18", "20"],
		"correct": 1
	},
	{
		"question": "Продолжи ряд: 1, 3, 5...",
		"answers": ["6", "7", "8"],
		"correct": 1
	}
	]

# Интерфейс
@onready var score_label: Label = $CanvasLayer/ScoreLabel
@onready var best_score_label: Label = $CanvasLayer/BestScoreLabel
@onready var hearts_container: HBoxContainer = $CanvasLayer/HeartsContainer

@onready var quiz_panel: Panel = $CanvasLayer/QuizPanel
@onready var question_label: Label = $CanvasLayer/QuizPanel/QuestionLabel

@onready var answer_button_1: Button = $CanvasLayer/QuizPanel/AnswerButton1
@onready var answer_button_2: Button = $CanvasLayer/QuizPanel/AnswerButton2
@onready var answer_button_3: Button = $CanvasLayer/QuizPanel/AnswerButton3

@onready var pause_panel: Control = $CanvasLayer/PausePanel
@onready var pause_button: Button = $CanvasLayer/PauseButton
@onready var music_button: Button = $CanvasLayer/PausePanel/MusicButton

# Кнопки управления музыкой
@onready var previous_music_button: Button = $CanvasLayer/PausePanel/PreviousMusicButton
@onready var next_music_button: Button = $CanvasLayer/PausePanel/NextMusicButton
@onready var music_volume_slider: HSlider = $CanvasLayer/PausePanel/MusicVolumeSlider


# Сцена котика
@export var cat_scene: PackedScene


# Персонаж игрока
@onready var player_sprite: Sprite2D = $CharacterBody2D/CharacterSprite

# Текстуры персонажей
var character_textures: Dictionary = {
	"BasketOption1": preload("res://assets/character/девочка1.png"),
	"BasketOption3": preload("res://assets/character/мальчик1.png"),
	"BasketOption2": preload("res://assets/character/девочка2.png")
}


func update_player_character() -> void:
	$CharacterBody2D/Polygon2D.hide()
	var selected: String = str(GameData.selected_character)

	if character_textures.has(selected):
		player_sprite.texture = character_textures[selected]
		player_sprite.visible = true
		print("Выбран персонаж: ", selected)
	else:
		player_sprite.texture = character_textures["BasketOption1"]
		player_sprite.visible = true


func _ready() -> void:
	update_player_character()

	quiz_panel.hide()
	pause_panel.hide()
	pause_button.hide()

	setup_unlock_notification()
	setup_sounds()

	# Подключаем кнопки викторины
	answer_button_1.pressed.connect(func(): check_answer(0))
	answer_button_2.pressed.connect(func(): check_answer(1))
	answer_button_3.pressed.connect(func(): check_answer(2))

	# Подключаем кнопки музыки
	previous_music_button.pressed.connect(_on_previous_music_button_pressed)
	next_music_button.pressed.connect(_on_next_music_button_pressed)

	music_volume_slider.value_changed.connect(_on_music_volume_changed)

	music_volume_slider.value = 50
	MusicManager.set_music_volume(50.0)

	update_score()
	update_best_score()
	update_music_button()

	$CatSpawnTimer.stop()

	if GameData.start_game_after_selection:
		GameData.start_game_after_selection = false
		start_game()


# Создаём звуковые эффекты
func setup_sounds() -> void:
	catch_sound = create_sound_player(
		"res://assets/sounds/звук при ловле.mp3"
	)
	catch_sound.bus = "Catch"

	pause_sound = create_sound_player(
		"res://assets/sounds/звук паузы.mp3"
	)

	resume_sound = create_sound_player(
		"res://assets/sounds/звук восстановления игры.mp3"
	)

	game_over_sound = create_sound_player(
		"res://assets/sounds/звук при проигрыше.mp3"
	)


# Управление фоновой музыкой
func _on_music_button_pressed() -> void:
	MusicManager.toggle_music()
	update_music_button()


func _on_previous_music_button_pressed() -> void:
	MusicManager.change_music(-1)


func _on_next_music_button_pressed() -> void:
	MusicManager.change_music(1)


func _on_music_volume_changed(value: float) -> void:
	MusicManager.set_music_volume(value)


func update_music_button() -> void:
	if MusicManager.music_enabled:
		music_button.text = "Музыка: Вкл."
	else:
		music_button.text = "Музыка: Выкл."


# Создаём аудиоплеер
func create_sound_player(path: String) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.process_mode = Node.PROCESS_MODE_ALWAYS
	player.bus = "SFX"

	if ResourceLoader.exists(path):
		player.stream = load(path)
	else:
		push_error("Не найден звуковой файл: " + path)

	add_child(player)
	return player


# Запускаем звуковой эффект
func play_sound(player: AudioStreamPlayer) -> void:
	if player != null and player.stream != null:
		player.stop()
		player.play()


# Обновление счёта
func update_score() -> void:
	score_label.text = "Счёт: " + str(score)


# Обновление рекорда
func update_best_score() -> void:
	best_score_label.text = "Рекорд: " + str(GameData.best_score)


# Начисление очков
func add_score(points: int) -> void:
	play_sound(catch_sound)
	score += points

	var previous_best = GameData.best_score

	GameData.check_record(score)

	update_score()
	update_best_score()

	if previous_best < 40 and GameData.best_score >= 40:
		show_unlock_notification("Новый персонаж открыт!")

	if previous_best < 70 and GameData.best_score >= 70:
		show_unlock_notification("Открыт последний персонаж!")


# Создаём уведомление
func setup_unlock_notification() -> void:
	unlock_notification = Label.new()
	unlock_notification.name = "UnlockNotification"
	unlock_notification.add_theme_font_override("font", NOTIFICATION_FONT)
	unlock_notification.set_anchors_preset(Control.PRESET_CENTER_TOP)

	unlock_notification.offset_left = -350
	unlock_notification.offset_top = 35
	unlock_notification.offset_right = 350
	unlock_notification.offset_bottom = 115

	unlock_notification.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	unlock_notification.vertical_alignment = VERTICAL_ALIGNMENT_CENTER

	unlock_notification.add_theme_font_size_override("font_size", 30)

	unlock_notification.add_theme_color_override(
		"font_color",
		Color(1.0, 1.0, 1.0, 1.0)
	)

	unlock_notification.add_theme_constant_override("shadow_offset_x", 2)
	unlock_notification.add_theme_constant_override("shadow_offset_y", 2)

	$CanvasLayer.add_child(unlock_notification)
	unlock_notification.hide()


# Добавляем сообщение в очередь
func show_unlock_notification(message: String) -> void:
	unlock_messages.append(message)

	if not notification_is_showing:
		display_next_unlock_notification()


# Показываем уведомления по очереди
func display_next_unlock_notification() -> void:
	if unlock_messages.is_empty():
		notification_is_showing = false
		return

	notification_is_showing = true

	unlock_notification.text = unlock_messages.pop_front()
	unlock_notification.modulate.a = 1.0
	unlock_notification.show()

	await get_tree().create_timer(3.0).timeout

	unlock_notification.hide()

	display_next_unlock_notification()


# Создание котиков
func _on_cat_spawn_timer_timeout() -> void:
	if is_paused or quiz_panel.visible:
		return

	var cat = cat_scene.instantiate()

	print("Сцена котика: ", cat.scene_file_path)
	print("Скрипт котика: ", cat.get_script())
	print("Есть сигнал missed: ", cat.has_signal("missed"))

	cat.missed.connect(func():
		_on_cat_missed()
	)

	var screen_width = get_viewport_rect().size.x
	var random_x = randf_range(40.0, screen_width - 40.0)

	cat.position = Vector2(random_x, -30.0)

	var cat_type = randi_range(0, 2)

	cat.fall_speed = cat_speeds[cat_type] + difficulty_bonus
	cat.points = cat_type + 1

	add_child(cat)

	cat.set_cat_type(cat_type)


# Потеря жизни
func lose_life() -> void:
	if lives <= 0 or quiz_panel.visible:
		return

	lives -= 1

	var hearts = hearts_container.get_children()
	hearts[lives].visible = false

	if lives <= 0:
		$CatSpawnTimer.stop()

		for cat in get_tree().get_nodes_in_group("cats"):
			cat.queue_free()

		show_random_question()
		quiz_panel.show()


func _on_cat_missed() -> void:
	lose_life()


# Правильный ответ
func _on_correct_answer() -> void:
	lives = 1

	var hearts = hearts_container.get_children()

	for i in range(hearts.size()):
		hearts[i].visible = (i == 0)
	quiz_panel.hide()
	$CatSpawnTimer.start()


# Неправильный ответ
func _on_wrong_answer() -> void:
	score = 0
	update_score()

	quiz_panel.hide()
	$CatSpawnTimer.stop()

	for cat in get_tree().get_nodes_in_group("cats"):
		cat.queue_free()

	$CharacterBody2D.hide()
	score_label.hide()
	best_score_label.hide()
	hearts_container.hide()
	pause_button.hide()

	play_sound(game_over_sound)

	$CanvasLayer/GameOverPanel.show()

# Случайный вопрос
func show_random_question() -> void:
	current_question = questions.pick_random()
	correct_answer_index = current_question["correct"]
	answer_checked = false

	question_label.text = current_question["question"]

	var buttons = [
		answer_button_1,
		answer_button_2,
		answer_button_3
	]

	for i in range(buttons.size()):
		buttons[i].text = current_question["answers"][i]
		buttons[i].modulate = Color.WHITE
		buttons[i].disabled = false


# Проверка ответа
func check_answer(index: int) -> void:
	if answer_checked:
		return

	if index == correct_answer_index:
		answer_checked = true
		_on_correct_answer()
	else:
		answer_checked = true

		var buttons = [
			answer_button_1,
			answer_button_2,
			answer_button_3
		]

		buttons[index].modulate = Color.RED
		buttons[correct_answer_index].modulate = Color.GREEN

		for button in buttons:
			button.disabled = true

		await get_tree().create_timer(2.0).timeout

		_on_wrong_answer()


# Переход к выбору персонажа
func _on_play_button_pressed() -> void:
	if resume_sound != null and resume_sound.stream != null:
		resume_sound.stop()
		resume_sound.play()

		await resume_sound.finished

	get_tree().change_scene_to_file(
		"res://scenes/character_select.tscn"
	)


# Запуск игры
func start_game() -> void:
	get_tree().paused = false
	is_paused = false

	MusicManager.resume_music()

	score = 0
	lives = 3
	difficulty_bonus = 0.0
	answer_checked = false

	play_sound(resume_sound)

	update_score()
	update_best_score()

	$CanvasLayer/MainMenu.hide()
	$CanvasLayer/GameOverPanel.hide()
	quiz_panel.hide()
	pause_panel.hide()

	$CharacterBody2D.show()

	score_label.show()
	best_score_label.show()
	hearts_container.show()
	pause_button.show()

	for heart in hearts_container.get_children():
		heart.show()

	$CatSpawnTimer.start()


# Перезапуск
func _on_restart_button_pressed() -> void:
	for cat in get_tree().get_nodes_in_group("cats"):
		cat.queue_free()

	start_game()


# Открыть паузу
func _on_pause_button_pressed() -> void:
	if quiz_panel.visible:
		return

	play_sound(pause_sound)

	is_paused = true
	pause_panel.show()

	MusicManager.pause_music()

	get_tree().paused = true


# Продолжить игру
func _on_resume_button_pressed() -> void:
	get_tree().paused = false
	is_paused = false
	pause_panel.hide()

	MusicManager.resume_music()

	play_sound(resume_sound)


# Возврат в главное меню
func _on_menu_button_pressed() -> void:
	get_tree().paused = false
	is_paused = false

	GameData.start_game_after_selection = false

	MusicManager.resume_music()

	get_tree().change_scene_to_file("res://scenes/main.tscn")
