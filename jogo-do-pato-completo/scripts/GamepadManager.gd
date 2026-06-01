extends Node

var player_devices := {1: -1, 2: -1}

func _ready():
	Input.joy_connection_changed.connect(_on_joy_connection_changed)
	_assign_connected_joypads()

func _process(_delta):
	_assign_connected_joypads()

func _assign_connected_joypads():
	var joypads = Input.get_connected_joypads()
	if joypads.size() >= 1:
		player_devices[1] = joypads[0]
	if joypads.size() >= 2:
		player_devices[2] = joypads[joypads.size() - 1]

func _on_joy_connection_changed(device: int, connected: bool):
	if connected:
		_assign_connected_joypads()
	else:
		for pid in player_devices:
			if player_devices[pid] == device:
				player_devices[pid] = -1

func get_device(player_id: int) -> int:
	return player_devices.get(player_id, -1)
