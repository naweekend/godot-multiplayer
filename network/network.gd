extends Node

@onready var ipaddress_text_box: LineEdit = $NetworkUI/PanelContainer/VBoxContainer/IPAddressTextBox
const PLAYER = preload("res://player/player.tscn")
@onready var network_ui: CanvasLayer = $NetworkUI

const PORT = 8080
const MAX_CLIENTS = 10
var IP_ADDRESS = "localhost"
var enet_peer = ENetMultiplayerPeer.new()

func _start_server():
	network_ui.hide()

	enet_peer.create_server(8080, MAX_CLIENTS)
	multiplayer.multiplayer_peer = enet_peer
	multiplayer.peer_connected.connect(add_player)

	add_player(multiplayer.get_unique_id())

func _start_client():
	network_ui.hide()

	# IP_ADDRESS = ipaddress_text_box.text
	enet_peer.create_client("localhost", PORT)
	multiplayer.multiplayer_peer = enet_peer

func add_player(peer_id):
	var player = PLAYER.instantiate()
	player.name = str(peer_id)
	get_tree().root.get_node("Game").add_child(player)