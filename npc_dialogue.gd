extends Control

var story: Array[String] = [
	"What is the likes of you doing here, blocking my shade?!",
	"I miss my private island. At least i dont have to deal with a bunch of ugly noobs. ",
	"Get out of my way. If you are looking for something, it's not here.",
	"Go find villager jessie.",
	"Villager Jessie is in the park.",
	"And while you are at it, go fill my hot cocoa.",
	"Now GOOD RIDDANCE!!!"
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
		print("Attempting to change scene...")
		var error = get_tree().change_scene_to_file("res://main.tscn")
		if error != OK:
			print("Scene change failed with error code: ", error)


func update_page() -> void:
	story_label.text = story[page]
