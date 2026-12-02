extends Node2D

@export var cloud_speed: float = 30.0

@onready var cloud1: Sprite2D = $CloudStrip1
@onready var cloud2: Sprite2D = $CloudStrip2

var cloud_width: float
var screen_width: float

func _ready() -> void:
	# Получаем ширину текстуры с учётом масштаба
	cloud_width = cloud1.texture.get_width() * abs(cloud1.scale.x)

	# Получаем ширину игрового окна
	screen_width = get_viewport_rect().size.x


func _process(delta: float) -> void:
	# Обе картинки движутся слева направо
	cloud1.position.x += cloud_speed * delta
	cloud2.position.x += cloud_speed * delta

	# Если первая картинка полностью вышла за правый край
	if cloud1.position.x - cloud_width / 2.0 >= screen_width:
		cloud1.position.x = cloud2.position.x - cloud_width

	# Если вторая картинка полностью вышла за правый край
	if cloud2.position.x - cloud_width / 2.0 >= screen_width:
		cloud2.position.x = cloud1.position.x - cloud_width
