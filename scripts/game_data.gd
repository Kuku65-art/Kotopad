extends Node

# Выбранный персонаж
var selected_character: String = "BasketOption1"

# Нужно ли автоматически запускать игру после выбора персонажа
var start_game_after_selection: bool = false

# Лучший результат
var best_score: int = 0

# Путь к файлу сохранения
const SAVE_PATH = "user://game_save.cfg"


# Загружаем рекорд при запуске игры
func _ready() -> void:
	load_game()

# Загружаем сохранённые данные
func load_game() -> void:
	var config = ConfigFile.new()
	var error = config.load(SAVE_PATH)

	if error == OK:
		best_score = config.get_value(
			"game",
			"best_score",
			0
		)


# Сохраняем рекорд
func save_game() -> void:
	var config = ConfigFile.new()

	config.set_value(
		"game",
		"best_score",
		best_score
	)

	config.save(SAVE_PATH)


# Проверяем, побит ли рекорд
func check_record(new_score: int) -> void:
	if new_score > best_score:
		best_score = new_score
		save_game()


# Проверяем, открыт ли персонаж
func is_character_unlocked(character_name: String) -> bool:
	match character_name:
		"BasketOption1":
			return true

		"BasketOption3":
			return best_score >=40

		"BasketOption2":
			return best_score >= 70

	return false
