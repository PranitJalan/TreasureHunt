extends CanvasLayer
@onready var texture_rect: TextureRect = $TextureRect

func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_cancel"):
		var tween = create_tween()
		tween.tween_property(texture_rect, "position", Vector2(texture_rect.position.x, texture_rect.position.y+texture_rect.size.y), 0.5)
