@tool
extends EditorPlugin


func _enter_tree() -> void:
	add_custom_type(
		"VfxSmithEffect",
		"AnimatedSprite2D",
		preload("res://addons/vfxsmith/vfxsmith_effect.gd"),
		null
	)


func _exit_tree() -> void:
	remove_custom_type("VfxSmithEffect")
