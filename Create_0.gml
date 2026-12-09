enum CLASS {
	NPC,
	SHOPKEEPER,
	OBJECT,
	PRODUCE,
	UNDEFINED
}

target_type = CLASS.UNDEFINED;

state_live = function () {
	mouse_left = mouse_check_button_pressed(mb_left);
	
	if (instance_exists(po_NPC) || instance_exists(po_Produce)) {
		if (place_meeting(x,y,po_NPC)) {
			target_type = CLASS.SHOPKEEPER;
			interact();
		}
		else if (place_meeting(x,y,po_Produce)) {
			target_type = CLASS.PRODUCE;
			interact();
		}
		else {
			target_type = CLASS.UNDEFINED;
		}
	}
	else {
		
	}
}

state = state_live;