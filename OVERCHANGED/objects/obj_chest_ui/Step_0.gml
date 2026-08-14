if (pos_x == 0) {
    if (keyboard_check_pressed(global.DOWN)) pos_y_inv = (pos_y_inv + 1) % 8;
    if (keyboard_check_pressed(global.UP)) pos_y_inv = (pos_y_inv + 7) % 8;
    if (keyboard_check_pressed(global.RIGHT)) pos_x = 1;
} else {
    if (keyboard_check_pressed(global.DOWN)) pos_y_chest = (pos_y_chest + 1) % 10;
    if (keyboard_check_pressed(global.UP)) pos_y_chest = (pos_y_chest + 9) % 10;
    if (keyboard_check_pressed(global.LEFT)) pos_x = 0;
}

if (keyboard_check_pressed(global.CONFIRM)) {
    if (pos_x == 0) {
        if (pos_y_inv < array_length(global.items)) {
            var _item = global.items[pos_y_inv];
            var _slot = -1;
            for (var i = 0; i < 10; i++) {
                if (global.chest[i] == "") {
                    _slot = i;
                    break;
                }
            }
            if (_slot != -1) {
                global.chest[_slot] = _item;
                array_delete(global.items, pos_y_inv, 1);
                if (array_length(global.items) > 0) {
                    pos_y_inv = min(pos_y_inv, array_length(global.items) - 1);
                } else {
                    pos_y_inv = 0;
                }
            }
        }
    } else {
        if (pos_y_chest < array_length(global.chest)) {
            var _item = global.chest[pos_y_chest];
            if (_item != "" && array_length(global.items) < 8) {
                array_push(global.items, _item);
                global.chest[pos_y_chest] = "";
            }
        }
    }
}

if (keyboard_check_pressed(global.CANCEL)) {
    if (instance_exists(obj_plrmove)) obj_plrmove.enablemovement = true;
    io_clear();
    instance_destroy();
}