@tool
class_name RodinBridge extends EditorPlugin

var panel: Control = preload("./rodin_bottom_panel.tscn").instantiate()

const TRANSLATION_DOMAIN := "com.rodin.rodin_bridge"


func _enter_tree() -> void:
	init_translation()
	add_control_to_dock(DOCK_SLOT_RIGHT_UL, panel)

func init_translation() -> void:
	return
	#var domain := TranslationServer.get_or_add_domain(TRANSLATION_DOMAIN)
	#domain.add_translation(preload("res://addons/RodinBridge/asset/text"))
	#domain.add_translation(preload("res://addons/RodinBridge/asset/text"))
	#panel.set_translation_domain(TRANSLATION_DOMAIN)

func _exit_tree() -> void:
	remove_control_from_docks(panel)
	panel.queue_free()

func _handles(object: Object) -> bool:
	return true

func _edit(object: Object) -> void:
	return
	if object is MeshInstance3D:
		make_bottom_panel_item_visible(panel)
