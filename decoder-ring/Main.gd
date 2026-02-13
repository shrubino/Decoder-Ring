extends Node2D

@onready var words = ["able", "area", "baby", "bank", "beat", "bird", "born", "bowl", "calm", "case", "cell", "clip", "come", "copy", "care", "down", "dust", "earn", "edge" ,"ever", "fail", "farm", "feet", "fire", "food", "free", "gate", "give", "gold", "gray", "hand", "have", "here", "home", "idea", "jump", "kind", "last", "leaf", "like", "list", "look", "made", "make", "mean", "mine", "most", "name", "news", "nine", "only", "page", "part", "pray", "play", "pull", "quit", "read", "ride", "role", "rose", "rule", "same", "seat", "shop", "site", "slow", "soil", "sort", "stay", "such", "talk", "team", "than", "then", "this", "town", "west", "zest"]
@onready var number_of_words = 4
@onready var words_list = []
@onready var ring1 = $Ring1
@onready var ring2 = $Ring2
@onready var ring3 = $Ring3
@onready var ring4 = $Ring4
#@onready var ring5 = $Ring5 4x4 for now!

@onready var ticksound = $TickSound
@onready var current_ring := 0  # 0 = ring1, 1 = ring2, 2 = ring3
@onready var rings = [ring1, ring2, ring3, ring4]

@onready var can_rotate := true

func _ready() -> void:
	choose_words()
	apply_words()
	mix_up()

func _process(delta: float) -> void:
	rings[current_ring].is_active = true
	var non_active_rings := rings.duplicate()
	non_active_rings.remove_at(current_ring)
	for ring in non_active_rings:
		ring.is_active = false
	# Switch rings
	if Input.is_action_just_pressed("Down"):
		current_ring = min(current_ring + 1, rings.size() - 1)
	if Input.is_action_just_pressed("Up"):
		current_ring = max(current_ring - 1, 0)
	
	# Rotate current ring
	if Input.is_action_just_pressed("Left") and can_rotate == true:
		can_rotate = false
		var RotTween = get_tree().create_tween()
		RotTween.set_trans(Tween.TRANS_CUBIC)
		RotTween.tween_property(rings[current_ring], "rotation", rings[current_ring].rotation-(2*PI/number_of_words) , 0.25)
		ticksound.play()
		await get_tree().create_timer(0.25).timeout
		can_rotate = true
	if Input.is_action_just_pressed("Right") and can_rotate == true:
		can_rotate = false
		var RotTween = get_tree().create_tween()
		RotTween.set_trans(Tween.TRANS_CUBIC)
		RotTween.tween_property(rings[current_ring], "rotation", rings[current_ring].rotation+(2*PI/number_of_words) , 0.25)
		#rings[current_ring].rotate(2*PI/number_of_words)
		ticksound.play()
		await get_tree().create_timer(0.25).timeout
		can_rotate = true

	if Input.is_action_just_pressed("Space"):
		rings[current_ring].letter_swap() #needs sound effect and probably a tween or somethin
	if Input.is_action_just_pressed("R"):
		get_tree().reload_current_scene()
		
func choose_words():
	for i in number_of_words:
		words_list.append(words[randi_range(0, words.size()-1)])
	print(words_list) #needs to pull FROM words list to not duplicate, save for later

func apply_words():
	for ring_index in rings.size():
		for word_index in words_list.size():
			var letter = words_list[word_index][ring_index].capitalize()
			rings[ring_index].set("letter_" + str(word_index + 1), letter)
			rings[ring_index].put_letters_in_labels()
			
func mix_up():
	for ring in rings:
		ring.rotate((2*PI/number_of_words)*randi_range(0,3))
		if randi_range(0,1) == 1:
			ring.letter_swap()
