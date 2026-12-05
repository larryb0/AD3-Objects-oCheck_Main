enum CLASS {
	NPC,
	OBJECT,
	PRODUCE,
	UNDEFINED
}

target_type = CLASS.UNDEFINED;

state_live = function () {
	mouse_left = mouse_check_button_pressed(mb_left);
	
	if (instance_exists(po_NPC) || instance_exists(po_Produce)) {
		if (place_meeting(x,y,po_NPC)) {
			target_type = CLASS.NPC;
			interact();
		}
		else if (place_meeting(x,y,po_Produce)) {
			target_type = CLASS.PRODUCE;
			interact();
			//if (mouse_left) {
			//	if (place_meeting(x,y,oApples)) {
			//		oApples.image_index++;
			//	}
			//	else if (place_meeting(x,y,oLemons)) {
			//		oLemons.image_index++;
			//	}
			//	else if (place_meeting(x,y,oLimes)) {
			//		oLimes.image_index++;
			//	}
			//	else if (place_meeting(x,y,oOranges)) {
			//		oOranges.image_index++;
			//	}
			//	else if (place_meeting(x,y,oRed_Onions)) {
			//		oRed_Onions.image_index++;
			//	}
			//	else if (place_meeting(x,y,oWhite_Onions)) {
			//		oWhite_Onions.image_index++;
			//	}
			//}
		}
		else {
			target_type = CLASS.UNDEFINED;
		}
	}
	else {
		
	}
	
	//switch (target_type) {
	//	case CLASS.NPC :
			
	//	break;
		
	//	case CLASS.PRODUCE :
	//		if (left_mouse_pressed) {
	//			if (place_meeting(x,y,oApples)) {
					
	//			}
	//		}
	//	break;
	//}
	
	
	//if (key_left) {
		
	//}
	//if (instance_exists(po_NPC)) {
	//	if (place_meeting(x,y,po_NPC)) {
	//		target_type = CLASS.NPC;
	//		//show_debug_message("NPC")
	//	}
	//	else {
	//		target_type = CLASS.UNDEFINED;
	//		//show_debug_message("UNDEFINED")
	//	}
	//}
	//if (instance_exists(po_Produce)) {
	//	if (place_meeting(x,y,po_Produce)) {
	//		target_type = CLASS.PRODUCE;
		
	//	}
	//}
		
}

state = state_live;