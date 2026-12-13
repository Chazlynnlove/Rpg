extends Control

var story = [
	"Hello, peasant boy.",
	"hmm.. you arent very nice-looking.",
	"But since i am a nobel princess, i will answer you",
	"Villager Tom Nook is chillin at the beach, better than you will ever be.",
	"Villager Jessie is in the park.",
	"And I am out here living my best life out here in the village.",
	"Now, if you wanna live here, GET TO WORK!",
	"now you are under me employment; you must work for me and do my command."
]

var page = 0

func _ready() -> void:
	$Button.pressed.connect(_on_button_pressed)
	update_page()

func _on_button_pressed() -> void:
	page += 1
	if page < story.size():
		update_page()
	else:
		get_tree().change_scene_to_file("res://main.tscn")

func update_page() -> void:
	$Story.text = story[page]
