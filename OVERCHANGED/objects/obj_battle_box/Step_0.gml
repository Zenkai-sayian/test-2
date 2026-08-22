bb_left   = approach(bb_left, target_left, resize_speed);
bb_top    = approach(bb_top, target_top, resize_speed);
bb_right  = approach(bb_right, target_right, resize_speed);
bb_bottom = approach(bb_bottom, target_bottom, resize_speed);

if (my_line != last_line) {
    last_line = my_line;
    char_idx = 0;
}

var is_resizing = (abs(bb_left - target_left) > 1 || abs(bb_top - target_top) > 1 || abs(bb_right - target_right) > 1 || abs(bb_bottom - target_bottom) > 1);

if (!is_resizing && my_line != "") {
    if (char_idx < string_length(my_line)) {
        char_idx += 1;
    }
}