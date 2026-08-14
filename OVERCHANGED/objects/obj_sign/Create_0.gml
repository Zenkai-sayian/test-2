event_inherited();
depth = -y;

interact = function() {
    if (instance_exists(obj_dialoguebox)) {
        instance_destroy(obj_dialoguebox);
    }
    if (instance_exists(obj_text)) {
        instance_destroy(obj_text);
    }
    
    var cam = view_camera[0];
    var cam_w = camera_get_view_width(cam);
    var cam_h = camera_get_view_height(cam);
    
    var spawn_x = camera_get_view_x(cam) + (cam_w / 2);
    var spawn_y = camera_get_view_y(cam) + cam_h - 10;
    
    if (cam_w == 0 && instance_exists(obj_plrmove)) {
        spawn_x = obj_plrmove.x;
        spawn_y = obj_plrmove.y + 80;
    }

    var box = instance_create_depth(spawn_x, spawn_y, -9999, obj_dialoguebox);
    box.start_dialogue(my_text);
    
    if (instance_exists(obj_plrmove)) {
        obj_plrmove.enablemovement = false;
        if (instance_exists(obj_plrmove.actor)) obj_plrmove.actor.image_speed = 0;
    }
}