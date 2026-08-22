
var _width  = bb_right - bb_left;
var _height = bb_bottom - bb_top;

draw_sprite_stretched(sprite_index, image_index, bb_left, bb_top, _width, _height);

if (my_line != "") {
    if (my_line != last_line) {
        last_line = my_line;
        char_idx = 0;
    }

    draw_set_font(global.font);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    
    var str_draw = string_copy(my_line, 1, floor(char_idx));
    
    var _lines = string_split(str_draw, "\n");
    var _dy = bb_top + 12;
    var _line_h = string_height("M");
    
    for (var i = 0; i < array_length(_lines); i++) {
        var _line_str = _lines[i];
        
        if (string_starts_with(_line_str, "[Y]")) {
            draw_set_colour(c_yellow);
            _line_str = string_delete(_line_str, 1, 3);
        } else {
            draw_set_colour(c_white);
        }
        
        draw_text(bb_left + 16, _dy, _line_str);
        _dy += _line_h;
    }
}