enum CLASS {
	NPC,
	OBJECT,
	UNDEFINED
}

target_type = CLASS.UNDEFINED;

state_live = function () {
	if (place_meeting(x,y,po_NPC)) {
		target_type = CLASS.NPC;
		//show_debug_message("NPC")
	}
	else {
		target_type = CLASS.UNDEFINED;
		//show_debug_message("UNDEFINED")
	}
}

state = state_live;