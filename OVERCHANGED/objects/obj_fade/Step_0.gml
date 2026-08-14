event_inherited();

fade_alpha += fade_speed * fade_state;
fade_alpha = clamp(fade_alpha, 0, 1);

if (fade_alpha == 1 && fade_state == 1) {
    if (run_once == 0) {
        if (room_exists(target_room)) {
            if (instance_exists(obj_plrmove)) {
                obj_plrmove.x = set_x;
                obj_plrmove.y = set_y;
                if (instance_exists(obj_plrmove.actor)) {
                    obj_plrmove.actor.x = set_x;
                    obj_plrmove.actor.y = set_y;
                    obj_plrmove.actor.image_speed = 0;
                    obj_plrmove.actor.image_index = 3;
                }
            }
            room_goto(target_room);
        }
        alarm[0] = 20;
        run_once = 1;
    }
}

if (fade_alpha == 0 && fade_state == -1) {
    if (instance_exists(obj_plrmove)) {
        obj_plrmove.enablemovement = true;
        if (instance_exists(obj_plrmove.actor)) {
            obj_plrmove.actor.image_speed = 0;
            obj_plrmove.actor.image_index = 3;
        }
    }
    instance_destroy();
}