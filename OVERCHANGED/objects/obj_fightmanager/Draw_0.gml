draw_set_font(global.font);
draw_set_halign(fa_left);
draw_set_valign(fa_middle);
draw_set_colour(c_white);

var bar_y = 194;

draw_text(30, bar_y, global.name);
draw_text(90, bar_y, "LV " + string(global.lv));

var bar_x = 180;
draw_text(bar_x - 30, bar_y, "HP");

var hp_draw = max(0, global.hp);
var max_w = global.maxhp * 1.2;

draw_rectangle_colour(bar_x, bar_y - 6, bar_x + max_w, bar_y + 6, c_red, c_red, c_red, c_red, false);
draw_rectangle_colour(bar_x, bar_y - 6, bar_x + (hp_draw * 1.2), bar_y + 6, c_yellow, c_yellow, c_yellow, c_yellow, false);

draw_text(bar_x + max_w + 14, bar_y, string(hp_draw) + "/" + string(global.maxhp));

draw_set_halign(fa_left);
draw_set_valign(fa_top);

if (state == FightState.TARGET_SELECT && line_set && menu_selection == 0 && !player_attack_started) {
    for (var i = 0; i < array_length(encounter.enemies); ++i) {
        var _e = encounter.enemies[i];
        
        if (instance_exists(_e) && !_e.dead && (!variable_instance_exists(_e, "spared_done") || !_e.spared_done)) {
            var _dy = bbox.target_top + 16 + (i * string_height("M"));
            var _bw = 65;
            var _bh = 10;
            var _bar_x = bbox.target_right - _bw - 20;
            var _hp_perc = _e.hp / _e.max_hp;
            
            draw_set_color(c_red);
            draw_rectangle(_bar_x, _dy, _bar_x + _bw, _dy + _bh, false);
            
            if (_hp_perc > 0) {
                draw_set_color(c_lime);
                draw_rectangle(_bar_x, _dy, _bar_x + (_bw * _hp_perc), _dy + _bh, false);
            }
            draw_set_color(c_white);
        }
    }
}