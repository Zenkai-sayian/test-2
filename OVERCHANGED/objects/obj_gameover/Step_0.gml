if (image_alpha < 1) {
    image_alpha += 0.015;
    var _bg_layer = layer_get_id("Background");
    if (_bg_layer != -1) {
        var _bg_id = layer_background_get_id(_bg_layer);
        if (_bg_id != -1) {
            layer_background_alpha(_bg_id, image_alpha);
        }
    }
}

if (instance_exists(obj_plrmove)) {
    obj_plrmove.enablemovement = false;
}
keyboard_clear(ord("C"));
keyboard_clear(vk_escape);
if (variable_global_exists("MENU")) keyboard_clear(global.MENU);

if (image_alpha >= 0.5) {
    var _g_left = variable_global_exists("LEFT") ? global.LEFT : vk_left;
    var _g_right = variable_global_exists("RIGHT") ? global.RIGHT : vk_right;
    var _g_confirm = variable_global_exists("CONFIRM") ? global.CONFIRM : vk_enter;

    var k_left = keyboard_check_pressed(_g_left) || keyboard_check_pressed(vk_left) || keyboard_check_pressed(ord("A"));
    var k_right = keyboard_check_pressed(_g_right) || keyboard_check_pressed(vk_right) || keyboard_check_pressed(ord("D"));
    var k_confirm = keyboard_check_pressed(_g_confirm) || keyboard_check_pressed(ord("Z")) || keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

    if (k_left || k_right) {
        selected = (selected == 0) ? 1 : 0;
        audio_play_sound(snd_squeak, 1, false);
    }

    if (k_confirm) {
        if (variable_global_exists("CONFIRM")) keyboard_clear(global.CONFIRM);
        keyboard_clear(vk_enter);
        
        if (selected == 0) {
            global.inventory = ["Pie", "Chocolate Coin", "", "", "", "", "", ""];
            global.chest = ["", "", "", "", "", "", "", "", "", ""];
            if (variable_global_exists("maxhp")) global.hp = global.maxhp;
            else global.hp = 20;
            if (variable_global_exists("lv")) global.lv = 1;
            
            game_restart();
        } else {
            game_end();
        }
    }
}
