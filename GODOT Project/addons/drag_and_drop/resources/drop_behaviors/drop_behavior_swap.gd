class_name DropBehaviorSwap extends DropBehavior

func find_itemIn_spot (zone: DropZone, target: Area2D) -> SnappingSpot:
	var spot : SnappingSpot = null #set a null so we can return something
	
	for currentSpot in zone.snapping_points:
		if currentSpot.occupant == target:
			spot = currentSpot
			break
			
	return spot

func evaluate(zone: DropZone, dropped_area: Area2D) -> DropPlan:
	var plan := DropPlan.new()
	var result := DropUtils.evaluate_drop_target(zone, dropped_area, false)
	if not result.can_drop:
		return plan  #exit/refuse
	# V related to item1
	plan.can_drop = true
	plan.drop_target = result.target	

	if plan.drop_target and plan.drop_target.occupant and plan.drop_target.occupant != dropped_area:
		var item2 : Area2D = plan.drop_target.occupant
		var item2_spot : SnappingSpot = plan.drop_target

		var item1 : Area2D = dropped_area
		
		var item1_draggable : Draggable = item1.get_meta("draggable")
		var item1_previousParent : Node = item1_draggable.previous_parent #could be something that is not area2d so just expect 'Node'
		var item1_oldZone : DropZone = item1_previousParent.get_meta("dropzone", null)
	
		if item1_oldZone == null:
			plan.can_drop = false
			
			return plan #exit/refuse
		
		var item1_oldSpot : SnappingSpot = find_itemIn_spot(item1_oldZone, item1)
	
		if item1_oldSpot == null:
			plan.can_drop = false
		
			return plan #exit/refuse
		
		#add swap action
		plan.actions.append(ActionSwap.new(item2, item1_oldSpot, item1_oldZone))
			
	return plan
