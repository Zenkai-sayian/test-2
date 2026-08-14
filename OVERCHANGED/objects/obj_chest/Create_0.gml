event_inherited();
depth = -y;

interact = function() {
    if (!instance_exists(obj_chest_ui)) {
        instance_create_depth(0, 0, -9999, obj_chest_ui);
        
        if (instance_exists(obj_plrmove)) {
            obj_plrmove.enablemovement = false;
            if (instance_exists(obj_plrmove.actor)) obj_plrmove.actor.image_speed = 0;
        }
    }
}