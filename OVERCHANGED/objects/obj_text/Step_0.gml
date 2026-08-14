event_inherited();

var _len = array_length(letterz);

if (drawn < _len) {
    drawn += 1;
}

if (drawn > 1) {
    if (keyboard_check_pressed(global.CONFIRM) || keyboard_check_pressed(global.CANCEL)) {
        if (drawn < _len) {
            drawn = _len;
        } else {
            if (variable_instance_exists(id, "text_array") && page_index < array_length(text_array) - 1) {
                if (instance_exists(my_box)) {
                    my_box.start_dialogue(text_array, speaker, page_index + 1);
                }
                instance_destroy();
            } else {
                if (instance_exists(obj_dialoguebox)) {
                    instance_destroy(obj_dialoguebox);
                }
                if (instance_exists(obj_plrmove)) {
                    obj_plrmove.enablemovement = true;
                }
                io_clear();
                instance_destroy();
            }
        }
    }
}