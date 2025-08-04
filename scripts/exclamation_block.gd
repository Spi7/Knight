extends Area2D

@export var tile_actions: Array[Dictionary] = []
#@export var collision_only := false

var tilemap: TileMapLayer

func _ready():
	var tilemap_node = get_parent().get_node("TileMap/Mid")
	tilemap = tilemap_node as TileMapLayer
	
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		for action in tile_actions:
			var pos = action.get("pos", Vector2i.ZERO)
			var is_add = action.get("add", false)
			var tile_id = action.get("atlas", Vector2i.ZERO)

			if is_add:
				add_tile(pos.x, pos.y, tile_id)
			else:
				remove_tile(pos.x, pos.y)

		# Prevent multiple trigger
		set_deferred("monitoring", false)
		$EB_collision.set_deferred("disabled", true)

func remove_tile(x: int, y: int) -> void:
	tilemap.set_cell(Vector2i(x, y), -1)

func add_tile(x: int, y: int, atlas: Vector2i) -> void:
	tilemap.set_cell(Vector2i(x, y), 0, atlas) 
#func add_tile(x: int, y: int, id: int) -> void:
	#tilemap.set_cell(Vector2i(x, y), id, Vector2i(0,0)) 
	
#format:
#tilemap.set_cell(
	#layer: int,
	#position: Vector2i,
	#source_id: int,
	#atlas_coords: Vector2i,
	#alternative_tile: int = 0
#)
