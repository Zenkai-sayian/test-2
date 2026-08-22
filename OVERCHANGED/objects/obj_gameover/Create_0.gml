depth = -9999;
selected = 0;
image_alpha = 0;

var _bg_layer = layer_get_id("Background");
if (_bg_layer != -1) {
    var _bg_id = layer_background_get_id(_bg_layer);
    if (_bg_id != -1) {
        layer_background_alpha(_bg_id, 0);
    }
}

if (view_enabled && view_visible[0]) {
    x = camera_get_view_x(view_camera[0]) + (camera_get_view_width(view_camera[0]) / 2);
    y = camera_get_view_y(view_camera[0]) + (camera_get_view_height(view_camera[0]) / 3);
} else {
    x = room_width / 2;
    y = room_height / 3;
}
