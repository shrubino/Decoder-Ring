extends Node2D

@onready var number_of_words = 4

@export var ring_number := 1
@export var letter_radius := 116

@export var is_active = false

@export var letter_1 := "S"
@export var letter_2 := "E"
@export var letter_3 := "V"
@export var letter_4 := "E"
@export var letter_5 := "N"

@export_category("Labels")
@onready var label1 = $Label1
@onready var label2 = $Label2
@onready var label3 = $Label3
@onready var label4 = $Label4
@onready var label5 = $Label5

@onready var ring1_sprite = $Ring1Sprite
@onready var ring2_sprite = $Ring2Sprite
@onready var ring3_sprite = $Ring3Sprite
@onready var ring4_sprite = $Ring4Sprite
@onready var ring5_sprite = $Ring5Sprite


func _ready() -> void:
	if number_of_words == 4:
		label5.visible = false
	put_letters_in_labels()
	position_labels()
	#set_sprites()

func _draw() -> void:
	if is_active == true:
		draw_circle(Vector2(0,0), letter_radius, Color(0.4392157, 0.6745098, 0.4980392), false, 4)
	if is_active == false:
		draw_circle(Vector2(0,0), letter_radius, Color(1.0000000, 0.9098039, 0.7607843) , false, 4)

func _process(delta) -> void:
	queue_redraw()

func put_letters_in_labels():
	label1.text = letter_1
	label2.text = letter_2
	label3.text = letter_3
	label4.text = letter_4
	label5.text = letter_5

func position_labels(): #AI Generated code here
	var labels = [label1, label2, label3, label4, label5]
	var angle_step = 2 * PI / number_of_words  # 360 degrees / 4-5 words
	
	for i in range(5):
		var angle = i * angle_step
		# Calculate position around the ring
		var x = letter_radius * cos(angle)
		var y = letter_radius * sin(angle)
		labels[i].position = Vector2(x, y)
		
		# Rotate label to face away from center
		# Add PI/2 (90 degrees) so text reads outward instead of tangent to circle
		labels[i].rotation = angle + PI / 2 #this is very funny when turned off
#
func letter_swap():
	var new_2 = label4.text
	var new_4 = label2.text
	label2.text = new_2
	label4.text = new_4
	
#func set_sprites():
	#if ring_number == 1:
		#ring1_sprite.visible = true
	#if ring_number == 2:
		#ring2_sprite.visible = true
	#if ring_number == 3:
		#ring3_sprite.visible = true
	#if ring_number == 4:
		#ring4_sprite.visible = true
	#if ring_number == 5:
		#ring5_sprite.visible = true

		
		
		
