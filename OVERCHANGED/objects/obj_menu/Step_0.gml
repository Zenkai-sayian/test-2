if (menu_state == 0) {
	if (keyboard_check_pressed(global.DOWN)) selected = (selected + 1) % 3;
	if (keyboard_check_pressed(global.UP)) selected = (selected + 2) % 3;
	
	if (keyboard_check_pressed(global.CONFIRM)) {
		if (selected == 0 && array_length(global.items) == 0) {
		} else {
			menu_state = selected + 1;
			item_select = 0;
			cell_select = 0;
		}
	}
	
	if (keyboard_check_pressed(global.CANCEL) || keyboard_check_pressed(global.MENU)) {
		if (instance_exists(obj_plrmove)) obj_plrmove.enablemovement = true;
		instance_destroy();
	}
} 
else if (menu_state == 1) {
	var len = array_length(global.items);
	if (len > 0) {
		if (keyboard_check_pressed(global.DOWN)) item_select = (item_select + 1) % len;
		if (keyboard_check_pressed(global.UP)) item_select = (item_select - 1 + len) % len;
		
		if (keyboard_check_pressed(global.CONFIRM)) {
			menu_state = 11;
			action_select = 0;
		}
	}
	if (keyboard_check_pressed(global.CANCEL)) menu_state = 0;
}
else if (menu_state == 11) {
	if (keyboard_check_pressed(global.RIGHT)) action_select = (action_select + 1) % 3;
	if (keyboard_check_pressed(global.LEFT)) action_select = (action_select + 2) % 3;
	
	if (keyboard_check_pressed(global.CANCEL)) menu_state = 1;
	
	if (keyboard_check_pressed(global.CONFIRM)) {
		var item = global.items[item_select];
		
		if (action_select == 0) {
			use_item(item);
			array_delete(global.items, item_select, 1);
			if (array_length(global.items) == 0) menu_state = 0;
			else {
				item_select = min(item_select, array_length(global.items) - 1);
				menu_state = 1;
			}
		} 
		else if (action_select == 1) {
			info_text = get_item_info(item);
			menu_state = 12;
		} 
		else if (action_select == 2) {
			array_delete(global.items, item_select, 1);
			if (array_length(global.items) == 0) menu_state = 0;
			else {
				item_select = min(item_select, array_length(global.items) - 1);
				menu_state = 1;
			}
		}
	}
}
else if (menu_state == 12) {
	if (keyboard_check_pressed(global.CONFIRM) || keyboard_check_pressed(global.CANCEL)) menu_state = 11;
}
else if (menu_state == 2) {
	if (keyboard_check_pressed(global.CANCEL)) menu_state = 0;
}
else if (menu_state == 3) {
	if (keyboard_check_pressed(global.DOWN)) cell_select = (cell_select + 1) % 2;
	if (keyboard_check_pressed(global.UP)) cell_select = (cell_select + 1) % 2;
	
	if (keyboard_check_pressed(global.CONFIRM)) {
		call_text = get_call_text(cell_select);
		call_char_index = 0;
		call_timer = 0;
		call_phase = 0; 
		menu_state = 31;
	}
	if (keyboard_check_pressed(global.CANCEL)) menu_state = 0;
}
else if (menu_state == 31) {
	call_timer++;
	
	if (call_phase == 0) {
		if (call_timer >= 60) { 
			call_phase = 1;
			call_timer = 0;
		}
	} else {
		if (call_char_index < string_length(call_text) && call_timer >= 4) {
			call_timer = 0;
			call_char_index++;
		}
	}
	
	if (keyboard_check_pressed(global.CANCEL) || keyboard_check_pressed(global.CONFIRM)) {
		if (call_phase == 1 && call_char_index >= string_length(call_text)) {
			menu_state = 3;
		} else if (call_phase == 1) {
			call_char_index = string_length(call_text);
		}
	}
}