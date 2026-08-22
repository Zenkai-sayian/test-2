draw_self();

if (slash_playing) {
    var _cx = bbox_left + (bbox_right - bbox_left) / 2;
    var _cy = bbox_top + (bbox_bottom - bbox_top) / 2;
    draw_sprite(spr_slash, floor(slash_frame), _cx, _cy);
}

if (show_bar_timer > 0) {
    var _bw = abs(bbox_right - bbox_left);
    if (_bw == 0) _bw = sprite_width; 
    if (_bw == 0) _bw = 100; 
    var _bh = 6;
    var _bx = hit_x - _bw / 2;
    var _by = hit_y + 10;
    
    var _perc = max(0, display_hp / max_hp);
    
    draw_set_color(c_dkgray);
    draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
    
    if (_perc > 0) {
        draw_set_color(c_lime);
        draw_rectangle(_bx, _by, _bx + (_bw * _perc), _by + _bh, false);
    }
    
    draw_set_color(c_white);
}

if (debug_mode) {
    draw_set_colour(c_red);
    draw_set_alpha(0.5);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
    draw_set_alpha(1.0);
}
