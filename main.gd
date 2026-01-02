extends Control


func _ready() -> void:
	load_hotkey()

func load_hotkey():
	var cfg = ConfigFile.new()
	#if cfg.load("user://hotkey.cfg") == OK:
		#GlobalHotkey.bind_hotkey(
			#cfg.get_value("hotkey", "modifiers"),
			#cfg.get_value("hotkey", "key")
		#)
