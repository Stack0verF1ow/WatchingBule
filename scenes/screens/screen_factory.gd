class_name ScreenFactory

var screens : Dictionary

func _init() -> void:
	screens = {
		MyGame.ScreenType.MAIN_MENU : preload("uid://c1f07y58qv2gw"),
		MyGame.ScreenType.MAIN_GAME : preload("uid://cx6h6age7d8hd"),
	}

func get_frush_screen(screen: MyGame.ScreenType) -> Screen:
	assert(screens.has(screen), "screen don't exist")
	return screens.get(screen).instantiate()
