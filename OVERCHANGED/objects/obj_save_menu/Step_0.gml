if (menu_state == 0) {
	if (keyboard_check_pressed(global.LEFT)) selected = 0;
	if (keyboard_check_pressed(global.RIGHT)) selected = 1;
	
	if (keyboard_check_pressed(global.CANCEL)) {
		if (instance_exists(obj_plrmove)) obj_plrmove.enablemovement = true;
		instance_destroy();
	}
	
	if (keyboard_check_pressed(global.CONFIRM)) {
		if (selected == 0) {
			menu_state = 1;
		} else {
			if (instance_exists(obj_plrmove)) obj_plrmove.enablemovement = true;
			instance_destroy();
		}
	}
} else if (menu_state == 1) {
	if (keyboard_check_pressed(global.CONFIRM) || keyboard_check_pressed(global.CANCEL)) {
		if (instance_exists(obj_plrmove)) obj_plrmove.enablemovement = true;
		instance_destroy();
	}
}