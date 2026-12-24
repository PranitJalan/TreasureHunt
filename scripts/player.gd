extends CharacterBody2D

@export var friction := 200
@export var acceleration := 150
@export var max_speed := 400
@export var gravity := 200
@export var jump_strength := 400
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var label: Label = $CanvasLayer/MarginContainer/HBoxContainer/Label
@onready var label_2: Label = $CanvasLayer/MarginContainer2/HBoxContainer/Label
@onready var canvas_layer: CanvasLayer = $CanvasLayer

var direction := 1
var jump := false
var spawn
var potions = 0
var max_potions = 2
var swords = 0
var done = false
func _ready() -> void:
	spawn = position
	
func die():
	position = spawn
func _physics_process(delta: float) -> void:
	label.text = str(potions) + "/" + str(max_potions)
	label_2.text = str(swords)
	if max_potions <= potions and not done:
		done = true
		canvas_layer.call_deferred("win")
	get_input()
	move(delta)
	move_and_slide()
	animate()


func animate():
	if velocity.x:
		animated_sprite_2d.play("run")
	else:
		animated_sprite_2d.play("default")
	if velocity.x > 0:
		animated_sprite_2d.flip_h = false
	elif velocity.x < 0:
		animated_sprite_2d.flip_h = true


func get_input():
	@warning_ignore("narrowing_conversion")
	direction = Input.get_axis("left", "right")
	if Input.is_action_just_pressed("jump"):
		jump = true



func move(delta):
	if direction:
		velocity.x = move_toward(velocity.x, max_speed*direction, acceleration*delta)
	else:
		velocity.x = move_toward(velocity.x, 0, friction*delta)
	if not is_on_floor():
		velocity.y += gravity*delta
	elif jump:
		velocity.y -= jump_strength
	jump = false
