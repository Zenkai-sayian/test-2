if (instance_exists(obj_battle_box)) {
    var box = instance_find(obj_battle_box, 0);
    
    var _cam = view_camera[0];
    var _cam_x = 0;
    var _cam_y = 0;
    var _cam_w = room_width;
    var _cam_h = room_height;
    
    if (view_enabled && view_visible[0]) {
        _cam_x = camera_get_view_x(_cam);
        _cam_y = camera_get_view_y(_cam);
        _cam_w = camera_get_view_width(_cam);
        _cam_h = camera_get_view_height(_cam);
    }
    
    var _surf_w = surface_get_width(application_surface);
    var _surf_h = surface_get_height(application_surface);
    var _scale_x = _surf_w / _cam_w;
    var _scale_y = _surf_h / _cam_h;
    
    var _sl = (box.bb_left + 4 - _cam_x) * _scale_x;
    var _st = (box.bb_top + 4 - _cam_y) * _scale_y;
    var _sw = (box.bb_right - box.bb_left - 8) * _scale_x;
    var _sh = (box.bb_bottom - box.bb_top - 8) * _scale_y;
    
    gpu_set_scissor(_sl, _st, _sw, _sh);
    
    if (sprite_index != -1 && sprite_exists(sprite_index)) {
        draw_self();
    } else {
        draw_set_color(c_white);
        draw_circle(x, y, radius, false);
    }
    
    gpu_set_scissor(0, 0, _surf_w, _surf_h);
} else {
    if (sprite_index != -1 && sprite_exists(sprite_index)) {
        draw_self();
    } else {
        draw_set_color(c_white);
        draw_circle(x, y, radius, false);
    }
}

if (debug_mode) {
    draw_set_colour(c_red);
    draw_set_alpha(0.5);
    draw_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, false);
    draw_set_alpha(1.0);
}
