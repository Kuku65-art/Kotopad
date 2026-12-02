
extends Node

var music_player: AudioStreamPlayer
var music_tracks: Array[AudioStreamMP3] = []

var current_track_index: int = 0
var music_enabled: bool = true
var music_volume: float = -6.0


func _ready() -> void:
	music_player = AudioStreamPlayer.new()
	music_player.name = "MusicPlayer"
	music_player.process_mode = Node.PROCESS_MODE_ALWAYS
	music_player.bus = "Master"
	add_child(music_player)

	load_music()
	play_music()


# Загружаем шесть мелодий
func load_music() -> void:
	for i in range(1, 7):
		var path := "res://assets/sounds/музыка/" + str(i) + ".mp3"

		if ResourceLoader.exists(path):
			var track := load(path) as AudioStreamMP3

			if track != null:
				track.loop = true
				music_tracks.append(track)
				print("Загружена музыка: ", path)
			else:
				push_error("Не удалось загрузить: " + path)
		else:
			push_error("Файл не найден: " + path)


# Запускаем музыку
func play_music() -> void:
	if music_tracks.is_empty():
		push_error("Музыкальные файлы не загружены!")
		return

	if not music_enabled:
		return

	music_player.stream = music_tracks[current_track_index]
	music_player.volume_db = music_volume
	music_player.stream_paused = false
	music_player.play()

	print("Музыка запущена: ", music_player.playing)


func toggle_music() -> void:
	music_enabled = not music_enabled

	var master_bus = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_mute(master_bus, not music_enabled)

	if music_enabled:
		resume_music()


# Переключение мелодии
func change_music(direction: int) -> void:
	if music_tracks.is_empty():
		return

	current_track_index = posmod(
		current_track_index + direction,
		music_tracks.size()
	)

	if music_enabled:
		play_music()


# Изменение громкости
func set_music_volume(value: float) -> void:
	if value <= 0.0:
		music_volume = -80.0
	else:
		music_volume = linear_to_db(value / 100.0)

	music_player.volume_db = music_volume


# Приостановка музыки
func pause_music() -> void:
	music_player.stream_paused = true


# Продолжение музыки
func resume_music() -> void:
	if music_enabled:
		music_player.stream_paused = false
