event_inherited();

var h_input = keyboard_check(global.RIGHT) - keyboard_check(global.LEFT);
var v_input = keyboard_check(global.DOWN) - keyboard_check(global.UP);

var movex = h_input * spd * enablemovement;
var movey = v_input * spd * enablemovement;

for (var i = 0; i < array_length(global.collideables); i++) {
	if (place_meeting(x + movex, y, global.collideables[i])) movex = 0;
	if (place_meeting(x, y + movey, global.collideables[i])) movey = 0;
}

x += movex;
y += movey;

if (actor != noone && instance_exists(actor)) {
	actor.x = x;
	actor.y = y;
	actor.depth = -y;
	
	if (enablemovement) {
		if (h_input == 0 && v_input == 0) {
			actor.image_index = 3; 
			actor.image_speed = 0;
		} else {
			if (actor.image_speed == 0) actor.image_index = 0;
			actor.image_speed = 1;
			
			if (keyboard_check(global.UP)) { actor.sprite_index = spr_krisup; state = 1; }
			else if (keyboard_check(global.DOWN)) { actor.sprite_index = spr_krisdown; state = 0; }
			else if (keyboard_check(global.RIGHT)) { actor.sprite_index = spr_krisright; state = 2; }
			else if (keyboard_check(global.LEFT)) { actor.sprite_index = spr_krisleft; state = 3; }
		}
	}
}

if (keyboard_check_pressed(global.CONFIRM) && enablemovement) {
    var dist = 16; 
    var cx = x;
    var cy = y - 10; 
    
    if (state == 0) cy += dist;
    else if (state == 1) cy -= dist;
    else if (state == 2) cx += dist;
    else if (state == 3) cx -= dist;
    
    var inst = instance_position(cx, cy, obj_interactable);
    
    if (inst == noone) inst = instance_place(x, y + (state==0?dist:(state==1?-dist:0)), obj_interactable);
    if (inst == noone) inst = instance_place(x + (state==2?dist:(state==3?-dist:0)), y, obj_interactable);
    
    if (inst != noone) {
        var has_func = variable_instance_exists(inst, "interact");
        if (has_func) {
            inst.interact();
        }
    }
}

var _trans = instance_place(x, y, obj_room_transition);

if (_trans != noone && !instance_exists(obj_fade)) {
    enablemovement = false;
    var _fade = instance_create_depth(0, 0, -999, obj_fade, {
        target_room : _trans.target_room,
        set_x : _trans.set_x,
        set_y : _trans.set_y
    });
    _fade.persistent = true;
}

if (steps <= 0 && !fight) {
	enablemovement = false;
	popup = true;
	fight = true;
	steps = 300;
	if (instance_exists(actor)) actor.image_speed = 0;
	audio_play_sound(snd_surprise, 999, false);
	alarm[0] = 20;
}

if (keyboard_check_pressed(vk_f1) && debug_mode) {
	show_debug_overlay(!is_debug_overlay_open());
}

if (keyboard_check_pressed(global.MENU) && enablemovement && !instance_exists(obj_menu)) {
	enablemovement = false;
	if (instance_exists(actor)) actor.image_speed = 0;
	instance_create_depth(0, 0, -9999, obj_menu);
}