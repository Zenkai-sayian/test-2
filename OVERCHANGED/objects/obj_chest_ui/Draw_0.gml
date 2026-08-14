draw_set_font(global.font);
draw_set_valign(fa_top);

var bw = 2;

draw_set_color(c_white);
draw_rectangle(16, 16, 304, 180, false);
draw_set_color(c_black);
draw_rectangle(16 + bw, 16 + bw, 304 - bw, 180 - bw, false);

draw_set_color(c_white);
draw_rectangle(160 - 1, 16, 160 + 1, 180, false);

draw_set_halign(fa_center);
draw_text(88, 22, "INVENTORY");
draw_text(232, 22, "BOX");
draw_set_halign(fa_left);

var format_item_name = function(_str, _max_w) {
    if (string_width(_str) <= _max_w) return _str;
    
    var _space_pos = string_pos(" ", _str);
    if (_space_pos > 0) {
        var _first_char = string_char_at(_str, 1);
        var _rest = string_delete(_str, 1, _space_pos);
        _str = _first_char + "." + _rest;
    }
    
    while (string_length(_str) > 0 && string_width(_str) > _max_w) {
        _str = string_delete(_str, string_length(_str), 1);
    }
    
    return _str;
};

for (var i = 0; i < 8; i++) {
    var _yy = 40 + (i * 13);
    if (i < array_length(global.items)) {
        draw_set_color(c_white);
        draw_text(36, _yy, format_item_name(global.items[i], 110));
    } else {
        draw_set_color(c_red);
        draw_line(36, _yy + 7, 136, _yy + 7);
    }
}

for (var i = 0; i < 10; i++) {
    var _yy = 40 + (i * 13);
    if (i < array_length(global.chest) && global.chest[i] != "") {
        draw_set_color(c_white);
        draw_text(180, _yy, format_item_name(global.chest[i], 110));
    } else {
        draw_set_color(c_red);
        draw_line(180, _yy + 7, 280, _yy + 7);
    }
}

draw_set_color(c_white);
var heart_x = (pos_x == 0) ? 28 : 172;
var heart_y = 40 + 8 + ((pos_x == 0 ? pos_y_inv : pos_y_chest) * 13);
draw_sprite(spr_heart, 0, heart_x, heart_y);