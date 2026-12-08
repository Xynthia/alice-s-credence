class_name ActionSwap extends DropAction

#based on idea that there is one dropzone with item#2 in it and you drag item#1 into it, and you want to swap them

var pushed_item: Area2D #item 2 (in dropzone rn)
var old_spot: SnappingSpot #	item 1's old spot
var old_zone: DropZone #item 1 old_zone (being dragged from rn)

func _init(p_pushed_item: Area2D, p_old_spot: SnappingSpot, p_old_zone: DropZone):
	pushed_item = p_pushed_item
	old_spot = p_old_spot
	old_zone = p_old_zone

func execute(drop_zone: DropZone) -> void:
	#zone = the drop zone, where the swap happens
	# where item 2 was sitting and item 1 is being dropped
	var old_occupant : Area2D = old_spot.occupant
	old_spot.occupant = pushed_item #item 2 (Area2D) now in item 1's old spot
	old_zone.occupant_changed.emit(old_zone, old_spot, old_occupant, pushed_item)

	#swap part
	drop_zone._detach(pushed_item) #detach item 2 from the dropzone
	#old_zone here = item 1's old dropzone node, the zone that has childed old_spot
	old_zone._attach(pushed_item) #item 1's old zone, attach item 2

	var draggable = pushed_item.get_meta("draggable")
	if draggable:
		draggable.move_to(old_spot.point.global_position)
