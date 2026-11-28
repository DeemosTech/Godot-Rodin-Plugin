@tool
class_name RBSettings extends Node

const API_SETTING := "application/RodinBridge/api"
const DEFAULT_API := "https://hyper3d.ai/?show=plugin"

static var _instance: RBSettings

var _settings := {
	"task_manager_inst": RBTaskManager.new(),
	"loader_cur_location": Vector3.ZERO,
	"ctx_inst": RBCtx.new(),
	"props_inst": RBProps.new(),
	"client": {
		RBWSServer.ServerType.PLUGIN: RBWSClient.new(),
		RBWSServer.ServerType.GAME: RBWSClient.new(),
	},
	"server": {
		"compatible_browser": false,
		RBWSServer.ServerType.PLUGIN: null,
		RBWSServer.ServerType.GAME: null,
	},
}

static func init(parent: Node) -> void:
	_instance = RBSettings.new()
	_instance.name = "RodinSettings"
	parent.add_child(_instance)

	if not ProjectSettings.has_setting(API_SETTING):
		ProjectSettings.set_setting(API_SETTING, DEFAULT_API)
	ProjectSettings.set_initial_value(API_SETTING, DEFAULT_API)
	ProjectSettings.set_as_basic(API_SETTING, true)

func _ready() -> void:
	_settings["task_manager_inst"].name = "TaskManager"
	add_child(_settings["task_manager_inst"])
	add_child(_settings["ctx_inst"])
	add_child(_settings["props_inst"])
	for client in _settings["client"].values():
		add_child(client)

func _exit_tree() -> void:
	if _instance == self:
		_instance = null

static func fetch(path: String) -> Variant:
	return _instance._settings.get(path) if is_instance_valid(_instance) else null

static func push(path: String, value: Variant) -> void:
	_instance._settings[path] = value
