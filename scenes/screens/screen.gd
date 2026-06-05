class_name Screen
extends Node

signal screen_transition_requested(new_screen: MyGame.ScreenType, data: ScreenData)

#@export var music : MusicPlayer.Music

var game : MyGame = null
var screen_data : ScreenData = null

func _enter_tree() -> void:
	#MusicPlayer.play_music(music)
	pass

func setup(context_game: MyGame, context_data: ScreenData) -> void:
	game = context_game
	screen_data = context_data 

func transition_screen(new_screen: MyGame.ScreenType, data: ScreenData = ScreenData.new()) -> void:
	screen_transition_requested.emit(new_screen, data)


## CanvasItem.get_viewport_rect() 在 Node 继承链上不可用。
## 此包装方法令所有子类无需修改即可继续调用 get_viewport_rect()。
#func get_viewport_rect() -> Rect2:
	#return get_viewport().get_visible_rect()
