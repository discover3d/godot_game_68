extends Control

var peer = ENetMultiplayerPeer.new()
@export var player: PackedScene  # Ensure this is assigned in the Inspector

func _on_host_pressed():
	peer.create_server(135)
	multiplayer.multiplayer_peer = peer
	multiplayer.peer_connected.connect(_add_player)

	# Change scene and defer player spawning
	get_tree().change_scene_to_file("res://Scenes/game.tscn")
	call_deferred("_deferred_add_host_player")

func _deferred_add_host_player():
	await get_tree().create_timer(0.1).timeout  # Ensure scene loads
	_add_player(multiplayer.get_unique_id())  # Add the host player

func _add_player(id):
	var game_scene = get_tree().current_scene  # Get the loaded game scene
	if not game_scene:
		print("Error: game.tscn not loaded yet")
		return
	
	if player == null:
		print("Error: Player scene is not assigned!")
		return
	
	var new_player = player.instantiate()
	new_player.name = str(id)
	game_scene.call_deferred("add_child", new_player)  # Add player after scene loads

func _on_join_pressed():
	peer.create_client("localhost", 135)
	multiplayer.multiplayer_peer = peer

	get_tree().change_scene_to_file("res://Scenes/game.tscn")
