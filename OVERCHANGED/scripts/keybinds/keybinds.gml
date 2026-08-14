global.LEFT = vk_left;
global.RIGHT = vk_right;
global.UP = vk_up;
global.DOWN = vk_down;
global.CONFIRM = ord("Z");
global.CANCEL = ord("X");
global.MENU = ord("C");
global.LANCER = ord("L");

keyboard_set_map(ord("W"), vk_up);
keyboard_set_map(ord("A"), vk_left);
keyboard_set_map(ord("S"), vk_down);
keyboard_set_map(ord("D"), vk_right);

keyboard_set_map(vk_enter, ord("Z"));
keyboard_set_map(vk_shift, ord("X"));
keyboard_set_map(vk_lshift, ord("X"));
keyboard_set_map(vk_rshift, ord("X"));
keyboard_set_map(vk_control, ord("C"));
keyboard_set_map(vk_lcontrol, ord("C"));
keyboard_set_map(vk_rcontrol, ord("C"));