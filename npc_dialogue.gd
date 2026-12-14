extends Control

var story: Array[String] = [ "Hello, peasant boy.", 
"hmm.. you arent very nice-looking.", 
"But since i am a nobel princess, i will answer you", 
"Villager Tom Nook is chillin at the beach, better than you will ever be.", 
"Villager Jessie is in the park.", 
"And I am out here living my best life out here in the village.", 
"Now, if you wanna live here, GET TO WORK!", 
"now you are under me employment; you must work for me and do my command."
]

var page: int = 0

@onready var button: Button = %Button
@onready var story_label: Label = %Story

func _ready() -> void:
	if not button.pressed.is_connected(_on_button_pressed):
		button.pressed.connect(_on_button_pressed)
	update_page()

func _on_button_pressed() -> void:
	print("Button clicked! Current page: ", page, " / Total: ", story.size())
	page += 1
	if page < story.size():
		update_page()
	else:
		Win.win += 1
		print("Attempting to change scene...")
		var error = get_tree().change_scene_to_file("res://main.tscn")
		if error != OK:
			print("Scene change failed with error code: ", error)


func update_page() -> void:
	story_label.text = story[page]
