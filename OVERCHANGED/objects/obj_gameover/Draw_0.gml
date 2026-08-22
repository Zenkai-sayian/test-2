if (sprite_index != -1 && sprite_exists(sprite_index)) {
    draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}

if (variable_global_exists("font") && font_exists(global.font)) {
    draw_set_font(global.font);
}

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var _bx = room_width / 2;
var _by = room_height * 0.75;

if (view_enabled && view_visible[0]) {
    var _cam = view_camera[0];
    _bx = camera_get_view_x(_cam) + (camera_get_view_width(_cam) / 2);
    _by = camera_get_view_y(_cam) + (camera_get_view_height(_cam) * 0.75);
}

draw_set_alpha(image_alpha);

draw_set_color((selected == 0) ? c_yellow : c_white);
draw_text(_bx - 70, _by, "CONTINUE");

draw_set_color((selected == 1) ? c_yellow : c_white);
draw_text(_bx + 70, _by, "GIVE UP");

draw_set_color(c_white);
draw_set_alpha(1.0);
