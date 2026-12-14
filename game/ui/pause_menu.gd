extends CanvasLayer

const MENU_SCENE := "res://scenes/menu_inicio.tscn"
const NON_PAUSABLE_SCENES := [
	"res://scenes/menu_inicio.tscn",
	"res://scenes/veredicto.tscn",
]

const COLOR_FONDO := Color("0a0a0c")
const COLOR_TEXTO := Color("c8c4b8")
const COLOR_ACENTO := Color("8b2b2b")
const COLOR_HOVER := Color("a8823c")

var pause_button: Button
var overlay: ColorRect
var resume_button: Button

var _button_style_normal: StyleBoxFlat
var _button_style_hover: StyleBoxFlat
var _button_style_pressed: StyleBoxFlat


func _ready() -> void:
	layer = 200
	process_mode = Node.PROCESS_MODE_ALWAYS
	_build_styles()
	_build_pause_button()
	_build_overlay()
	get_tree().scene_changed.connect(_on_scene_changed)
	_on_scene_changed()


func _build_styles() -> void:
	_button_style_normal = StyleBoxFlat.new()
	_button_style_normal.bg_color = Color("17171b")
	_button_style_normal.set_content_margin_all(12)
	_button_style_normal.set_corner_radius_all(4)

	_button_style_hover = _button_style_normal.duplicate()
	_button_style_hover.bg_color = Color("2a2a31")

	_button_style_pressed = _button_style_normal.duplicate()
	_button_style_pressed.bg_color = Color("3a2222")


func _build_pause_button() -> void:
	pause_button = Button.new()
	pause_button.text = "Pausa"
	pause_button.focus_mode = Control.FOCUS_NONE
	pause_button.set_anchors_preset(Control.PRESET_TOP_RIGHT)
	pause_button.anchor_top = 0.15
	pause_button.anchor_bottom = 0.15
	pause_button.offset_left = -330
	pause_button.offset_top = -30
	pause_button.offset_right = -200
	pause_button.offset_bottom = 30
	pause_button.add_theme_font_size_override("font_size", 20)
	pause_button.add_theme_color_override("font_color", COLOR_TEXTO)
	pause_button.add_theme_color_override("font_hover_color", COLOR_HOVER)
	pause_button.add_theme_stylebox_override("normal", _button_style_normal)
	pause_button.add_theme_stylebox_override("hover", _button_style_hover)
	pause_button.add_theme_stylebox_override("pressed", _button_style_pressed)
	pause_button.pressed.connect(_pause)
	add_child(pause_button)


func _build_overlay() -> void:
	overlay = ColorRect.new()
	overlay.color = Color(0, 0, 0, 0.82)
	overlay.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.mouse_filter = Control.MOUSE_FILTER_STOP
	overlay.visible = false
	add_child(overlay)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	overlay.add_child(center)

	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = COLOR_FONDO.lightened(0.06)
	panel_style.border_color = COLOR_ACENTO
	panel_style.set_border_width_all(1)
	panel_style.set_content_margin_all(36)
	panel_style.set_corner_radius_all(6)

	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(420, 0)
	panel.add_theme_stylebox_override("panel", panel_style)
	center.add_child(panel)

	var vbox := VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 16)
	panel.add_child(vbox)

	var title := Label.new()
	title.text = "PAUSED"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 40)
	title.add_theme_color_override("font_color", COLOR_TEXTO)
	vbox.add_child(title)

	resume_button = _make_menu_button("Resume", COLOR_TEXTO)
	resume_button.pressed.connect(_resume)
	vbox.add_child(resume_button)

	var menu_button := _make_menu_button("Exit to Main Menu", COLOR_TEXTO)
	menu_button.pressed.connect(_on_exit_to_main_menu)
	vbox.add_child(menu_button)

	var desktop_button := _make_menu_button("Exit to Desktop", COLOR_ACENTO)
	desktop_button.pressed.connect(_on_exit_to_desktop)
	vbox.add_child(desktop_button)


func _make_menu_button(text: String, color: Color) -> Button:
	var button := Button.new()
	button.text = text
	button.custom_minimum_size = Vector2(0, 52)
	button.add_theme_font_size_override("font_size", 22)
	button.add_theme_color_override("font_color", color)
	button.add_theme_color_override("font_hover_color", COLOR_HOVER)
	button.add_theme_color_override("font_focus_color", COLOR_HOVER)
	button.add_theme_stylebox_override("normal", _button_style_normal)
	button.add_theme_stylebox_override("hover", _button_style_hover)
	button.add_theme_stylebox_override("pressed", _button_style_pressed)
	button.add_theme_stylebox_override("focus", _button_style_hover)
	button.mouse_entered.connect(button.grab_focus)
	return button


func _on_scene_changed() -> void:
	var scene := get_tree().current_scene
	var path := scene.scene_file_path if scene != null else ""
	var pausable := path != "" and not NON_PAUSABLE_SCENES.has(path)
	if not pausable:
		if get_tree().paused:
			get_tree().paused = false
		overlay.visible = false
	pause_button.visible = pausable and not get_tree().paused


func _pause() -> void:
	if get_tree().paused:
		return
	overlay.visible = true
	pause_button.visible = false
	get_tree().paused = true
	resume_button.grab_focus()


func _resume() -> void:
	get_tree().paused = false
	overlay.visible = false
	pause_button.visible = true


func _on_exit_to_main_menu() -> void:
	get_tree().paused = false
	Global.new_game()
	get_tree().change_scene_to_file(MENU_SCENE)


func _on_exit_to_desktop() -> void:
	get_tree().paused = false
	get_tree().quit()
