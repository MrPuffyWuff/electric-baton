extends Node

var bluetooth: BluetoothManager
var baton: BleDevice

func _ready() -> void:
	bluetooth = BluetoothManager.new()
	add_child(bluetooth)

	bluetooth.adapter_initialized.connect(_on_initialized)
	bluetooth.device_discovered.connect(_on_discovered)
	bluetooth.ble_event.connect(_on_ble_event)

	var startup = preload("res://addons/gdble/permission_startup.gd").new()
	add_child(startup)
	startup.permission_denied.connect(func(missing):
		print("Bluetooth is not initialized; please grant permission in system settings:", missing))
	startup.start(bluetooth)

func _on_initialized(success: bool, error: String) -> void:
	if success:
		bluetooth.start_scan(10.0)
	else:
		push_error(error)

func _on_discovered(info: Dictionary) -> void:
	#print(info["address"])
	if info.get("address") == "34:5F:45:3F:36:4E":
		print("YAHOO")
		bluetooth.stop_scan()
		baton = bluetooth.get_or_create_device(info.address)
		baton.connected.connect(func(): baton.discover_services())
		baton.services_discovered.connect(_on_services_found)
		baton.characteristic_notified.connect(_on_baton_update)
		baton.connect_async()

func _on_services_found(services: Array):
	#print("Services:")
	for characteristic : Array[Dictionary] in services[0]["uuid"]:
		print(characteristic[0]["uuid"])

func _on_baton_update(char_uuid: String, data: PackedByteArray):
	print("Update:")
	print(char_uuid, data)

func _on_ble_event(event: Dictionary) -> void:
	if event.terminal:
		print(event.operation_id, " ", event.operation, " -> ", event.phase)

'''
[
  {
    "uuid": "00001800-0000-1000-8000-00805f9b34fb",
    "characteristics": [
      {
        "uuid": "00002a00-0000-1000-8000-00805f9b34fb",
        "properties": {
          "read": true,
          "write": false,
          "write_without_response": false,
          "notify": false,
          "indicate": false
        }
      },
      {
        "uuid": "00002a01-0000-1000-8000-00805f9b34fb",
        "properties": {
          "read": true,
          "write": false,
          "write_without_response": false,
          "notify": false,
          "indicate": false
        }
      },
      {
        "uuid": "00002aa6-0000-1000-8000-00805f9b34fb",
        "properties": {
          "read": true,
          "write": false,
          "write_without_response": false,
          "notify": false,
          "indicate": false
        }
      }
    ]
  },
  {
    "uuid": "00001801-0000-1000-8000-00805f9b34fb",
    "characteristics": [
      {
        "uuid": "00002a05-0000-1000-8000-00805f9b34fb",
        "properties": {
          "read": false,
          "write": false,
          "write_without_response": false,
          "notify": false,
          "indicate": true
        }
      }
    ]
  },
  {
    "uuid": "03b80e5a-ede8-4b33-a751-6ce34ec4c700",
    "characteristics": [
      {
        "uuid": "7772e5db-3868-4112-a1a9-f2669d106bf3",
        "properties": {
          "read": true,
          "write": true,
          "write_without_response": true,
          "notify": true,
          "indicate": false
        }
      }
    ]
  }
]
'''
