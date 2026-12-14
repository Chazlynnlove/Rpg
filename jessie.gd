extends Area2D

@export var n_scene: PackedScene

func _on_body_entered(body: Node2D) -> void:
	if n_scene:
		get_tree().change_scene_to_packed(n_scene)
