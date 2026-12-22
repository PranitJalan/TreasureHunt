extends CanvasLayer
@onready var texture_rect: TextureRect = $TextureRect
@onready var texture_rect_2: TextureRect = $TextureRect2
var tween : Tween
var menu = false
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		if not menu:
			menu = true
			tween = create_tween()
			tween.tween_property(texture_rect, "position", Vector2(texture_rect.position.x, 0), 0.5)
			await tween.finished
			texture_rect_2.visible = true
		else:
			tween.kill()
			tween = create_tween()
			tween.tween_property(texture_rect, "position", Vector2(texture_rect.position.x, -texture_rect.size.y), 0.5)
			await tween.finished
			texture_rect_2.visible = false
			menu = false
