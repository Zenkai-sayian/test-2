if (instance_number(obj_plrmove) > 1) {
    instance_destroy();
    exit;
}

persistent = true;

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