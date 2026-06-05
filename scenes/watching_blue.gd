class_name MyGame
extends Node

@onready var screen_effect: CanvasLayer = %ScreenEffect

enum ScreenType {
	MAIN_MENU,
	MAIN_GAME,
}

var current_screen: Screen = null
var screen_factory := ScreenFactory.new()


func _ready() -> void:
	# MyGame 只负责屏幕生命周期和转场效果。
	switch_screen(ScreenType.MAIN_MENU)


func switch_screen(screen: ScreenType, data: ScreenData = ScreenData.new()) -> void:
	if current_screen != null:
		# 先淡出并销毁旧屏幕，再实例化新屏幕。
		await screen_effect.fade_out()
		current_screen.queue_free()
		current_screen = null

	current_screen = screen_factory.get_frush_screen(screen)
	# 所有 Screen 都通过 setup() 接收公共入口和切屏携带的数据。
	current_screen.setup(self, data)
	current_screen.screen_transition_requested.connect(switch_screen)
	add_child(current_screen)

	await screen_effect.fade_in()
