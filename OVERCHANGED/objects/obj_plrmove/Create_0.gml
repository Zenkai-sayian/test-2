room_persistent = false;

spd = 2;
space = 5;
state = 0; 

popup = false;
fight = false;

enablemovement = true;
enableactorspritemovement = true;
steps = 100;

actor = instance_create_depth(x, y, depth, obj_actor, {
	sprite_index : spr_krisdown,
	persistent : true
});

if (variable_global_exists("spawn_x")) {
    x = global.spawn_x;
    y = global.spawn_y;
    
    if (instance_exists(actor)) {
        actor.x = x;
        actor.y = y;
        actor.depth = -y;
    }
}