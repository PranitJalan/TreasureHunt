extends CanvasLayer
@onready var texture_rect: TextureRect = $TextureRect
@onready var texture_rect_2: TextureRect = $TextureRect2
var tween : Tween
var menu = false
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		huhu()
@onready var label: Label = $TextureRect/Label

func huhu():
	if not menu:
			menu = true
			tween = create_tween()
			tween.tween_property(texture_rect, "position", Vector2(texture_rect.position.x, 0), 0.5)
			await tween.finished
			texture_rect_2.visible = true
			Engine.time_scale = 0
	else:
		Engine.time_scale = 1
		tween.kill()
		tween = create_tween()
		tween.tween_property(texture_rect, "position", Vector2(texture_rect.position.x, -texture_rect.size.y), 0.5)
		await tween.finished
		texture_rect_2.visible = false
		menu = false

func _on_button_3_pressed() -> void:
	huhu()
@onready var button_3: Button = $TextureRect2/MarginContainer/VBoxContainer/Button3
@onready var button_5: Button = $TextureRect2/MarginContainer/VBoxContainer/Button5

func win():
	label.text = "YOU WIN"
	button_3.visible = false
	button_5.visible = false
	huhu()
