@tool
extends EditorPlugin
class_name ValueMonitor

var dock

func _enable_plugin() -> void:
	# Add autoloads here.
	pass


func _disable_plugin() -> void:
	# Remove autoloads here.
	pass

func _enter_tree():
	dock = EditorDock.new()
	dock.title = "Value Monitor"
	#dock.dock_icon = preload("./dock_icon.png")
	dock.default_slot = EditorDock.DOCK_SLOT_RIGHT_UL
	var dock_content = preload("./interface.tscn").instantiate()
	dock.add_child(dock_content)
	add_dock(dock)

func _exit_tree():
	remove_dock(dock)
	dock.queue_free()
	dock = null
