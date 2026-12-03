enum CLASS {
	NPC,
	OBJECT,
	UNDEFINED
}

target_type = CLASS.UNDEFINED;

state_live = function () {
	if (instance_exists(po_NPC)) {
		if (place_meeting(x,y,po_NPC)) {
			target_type = CLASS.NPC;
			//show_debug_message("NPC")
		}
		else {
			target_type = CLASS.UNDEFINED;
			//show_debug_message("UNDEFINED")
		}
	}
	if (instance_exists(po_Produce)) {
		if (place_meeting(x,y,po_Produce)) {
			target_type = CLASS.OBJECT;
		}
	}
		
}

state = state_live;