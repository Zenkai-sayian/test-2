depth = -1000; 

audio_play_sound(snd_battlefall, 1, false);

if (variable_global_exists("song") && audio_is_playing(global.song)) {
    audio_pause_sound(global.song);
} else {
    audio_stop_all();
}
global.battle_music = audio_play_sound(mus_panic_valor, 1, true);

item_page = 0;
if (!variable_global_exists("lv")) global.lv = 1;
if (!variable_global_exists("name")) global.name = "CHARA";

encounter = {
    name        : global.encounters[global.use_encounter].name,
    intro_line  : global.encounters[global.use_encounter].intro_line,
    initialized : global.encounters[global.use_encounter].initialized,
    init        : global.encounters[global.use_encounter].init,
    enemies     : []
};

bbox  = instance_find(obj_battle_box, 0);
heart = instance_find(obj_heart, 0);

button_layer = layer_get_id("Assets_Buttons");
fight_bt     = layer_sprite_get_id(button_layer, "inst_fight");
act_bt       = layer_sprite_get_id(button_layer, "inst_act");
item_bt      = layer_sprite_get_id(button_layer, "inst_item");
mercy_bt     = layer_sprite_get_id(button_layer, "inst_mercy");

state = FightState.INTRO;

line_set = false;
menu_reset = true;

menu_selection    = 0;
submenu_selection = 0;
selection_changed = true;

player_attack_started = false;
enemy_attack_started  = false;
attack_time = 0;

heart_positions_menu = [
    [30, 220],
    [105, 220],
    [180, 220],
    [250, 220]
];

set_state = function(_state) {
    state = _state;
    selection_changed = true;
    line_set = false;
};

start_player_attack = function(target) {
    bbox.my_line = ""; 
    heart.visible = false;
    heart.x = -9999;
    heart.y = -9999;
    heart.enablemovement = false;
    instance_create_depth(bbox.target_left, bbox.target_top, -600, obj_field, {target : target});
    player_attack_started = true;
};

var fx = layer_sprite_get_x(fight_bt);
var fy = layer_sprite_get_y(fight_bt);
var ax = layer_sprite_get_x(act_bt);
var ay = layer_sprite_get_y(act_bt);
var ix = layer_sprite_get_x(item_bt);
var iy = layer_sprite_get_y(item_bt);
var mx = layer_sprite_get_x(mercy_bt);
var my = layer_sprite_get_y(mercy_bt);
