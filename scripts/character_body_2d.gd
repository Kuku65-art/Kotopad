extends CharacterBody2D
@export var speed: float = 600.0
@export var left_limit: float = 50.0
@export var right_limit: float = 1870.0

func _ready() -> void:
	set_physics_process(true)
	print("Размер окна: ", get_viewport_rect().size)
	print("Начальная позиция игрока: ", position)

func _physics_process(_delta: float) -> void:
	var direction := Input.get_axis("move_left", "move_right")

	velocity.x = direction * speed
	velocity.y = 0.0
	move_and_slide()

	var screen_width := get_viewport_rect().size.x
	var half_player_width := 25.0

	global_position.x = clampf(
		global_position.x,
		half_player_width,
		screen_width - half_player_width
	)

func _on_catch_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("cats"):
		var main = get_parent()
		main.add_score(area.points)
		area.queue_free()
