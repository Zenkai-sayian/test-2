if (instance_exists(heart) && heart.is_dead) return;

show_debug_message("State: " + string(state) + " | Selection: " + string(menu_selection));

if (keyboard_check_pressed(global.CANCEL)) {
    if (state == FightState.TARGET_SELECT || state == FightState.ITEM_SELECT || state == FightState.MERCY_SELECT || state == FightState.ACT_SELECT) {
        keyboard_clear(global.CANCEL);
        audio_play_sound(snd_squeak, 1, false);
        if (state == FightState.ACT_SELECT) {
            set_state(FightState.TARGET_SELECT);
            submenu_selection = 0;
        } else {
            set_state(FightState.PLAYER_MENU);
            heart.x = heart_positions_menu[menu_selection][0];
            heart.y = heart_positions_menu[menu_selection][1];
        }
        selection_changed = true; 
    }
}

if (!variable_instance_exists(id, "is_fleeing")) is_fleeing = false;

switch (state) {
    case FightState.INTRO:
        if (!encounter.initialized) {
            encounter.init(encounter);
        }
        set_state(FightState.PLAYER_MENU);
        break;
        
    case FightState.PLAYER_MENU:
        heart.visible = true;
        heart.enablemovement = false;
        heart.sprite_index = spr_heart;
        heart.image_xscale = 1;
        heart.image_yscale = 1;
        heart.image_alpha = 1;
        
        var living = 0;
        for (var i = 0; i < array_length(encounter.enemies); ++i) {
            if (!encounter.enemies[i].dead && (!variable_instance_exists(encounter.enemies[i], "spared_done") || !encounter.enemies[i].spared_done)) living++;
        }
        
        if (!living) {
            is_fleeing = false;
            set_state(FightState.PLAYER_WON);
        }
    
        if (!line_set) {
            bbox.my_line = encounter.intro_line;
            line_set = true;
        }
        
        if (menu_reset) {
            bbox.use_ideal();
            menu_reset = false;
        }
    
        if (keyboard_check_pressed(global.LEFT)) {
            audio_play_sound(snd_squeak, 1, false);
            menu_selection--;
            if (menu_selection < 0) menu_selection = 3; 
            selection_changed = true;
        }
        
        if (keyboard_check_pressed(global.RIGHT)) {
            audio_play_sound(snd_squeak, 1, false);
            menu_selection++;
            if (menu_selection > 3) menu_selection = 0;
            selection_changed = true;
        }
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            keyboard_clear(global.CONFIRM);
            audio_play_sound(snd_select, 1, false);
            switch (menu_selection) {
                case 0: set_state(FightState.TARGET_SELECT); break;
                case 1: set_state(FightState.TARGET_SELECT); break;
                case 2: 
                    if (global.inventory[0] != "") { 
                        item_page = 0;
                        set_state(FightState.ITEM_SELECT); 
                    }
                    break;
                case 3: set_state(FightState.MERCY_SELECT); break;
            }
        }
        
        if (selection_changed) {
            heart.x = heart_positions_menu[menu_selection][0];
            heart.y = heart_positions_menu[menu_selection][1];
            selection_changed = false;
        }
        break;

    case FightState.TARGET_SELECT:
        if (!line_set) {
            bbox.my_line = "";
            for (var i = 0; i < array_length(encounter.enemies); ++i) {
                var _enemy = encounter.enemies[i];
                if (instance_exists(_enemy) && !_enemy.dead && !_enemy.spared_done) {
                    var _prefix = ((variable_instance_exists(_enemy, "mercy") && _enemy.mercy >= 100) || (variable_instance_exists(_enemy, "spared") && _enemy.spared)) ? "[Y]" : "";
                    bbox.my_line += _prefix + "   * " + _enemy.name + "\n";
                } else {
                    bbox.my_line += "\n";
                }
            }
            bbox.last_line = bbox.my_line;
            bbox.char_idx = string_length(bbox.my_line);
            line_set = true;
            submenu_selection = 0;
        }
        
        if (keyboard_check_pressed(global.UP)) { submenu_selection--; audio_play_sound(snd_squeak, 1, false); }
        if (keyboard_check_pressed(global.DOWN)) { submenu_selection++; audio_play_sound(snd_squeak, 1, false); }
        
        submenu_selection = clamp(submenu_selection, 0, array_length(encounter.enemies) - 1);
        
        var start_sel = submenu_selection;
        while (encounter.enemies[submenu_selection].dead || encounter.enemies[submenu_selection].spared_done) {
            submenu_selection++;
            if (submenu_selection >= array_length(encounter.enemies)) submenu_selection = 0;
            if (submenu_selection == start_sel) break;
        }
        
        draw_set_font(global.font);
        var _sw = string_width(" ");
        var _hw = (sprite_get_width(heart.sprite_index) * heart.image_xscale) / 2;
        heart.x = round(bbox.target_left + 16 + (_sw * 2) - _hw);
        heart.y = round(bbox.target_top + 20 + (submenu_selection * string_height("M")));
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            keyboard_clear(global.CONFIRM);
            audio_play_sound(snd_squeak, 1, false);
            if (menu_selection == 0) {
                if (!player_attack_started) start_player_attack(encounter.enemies[submenu_selection]);
            } else if (menu_selection == 1) {
                active_enemy = encounter.enemies[submenu_selection];
                set_state(FightState.ACT_SELECT);
            }
        }
        break;

    case FightState.ITEM_SELECT:
        if (!line_set) {
            var _abbr = function(_str) {
                var _pos = string_pos(" ", _str);
                if (_pos > 0) return string_char_at(_str, 1) + "." + string_copy(_str, _pos, string_length(_str) - _pos + 1);
                return _str;
            };

            var off = item_page * 4;
            var i1 = global.inventory[off];
            var i2 = global.inventory[off+1];
            var i3 = global.inventory[off+2];
            var i4 = global.inventory[off+3];
            
            var r1 = (i1 != "" ? "   * " + _abbr(i1) : "");
            while (string_length(r1) < 15) r1 += " ";
            if (i2 != "") r1 += "   * " + _abbr(i2);
            
            var r2 = (i3 != "" ? "   * " + _abbr(i3) : "");
            if (r2 != "") {
                while (string_length(r2) < 15) r2 += " ";
                if (i4 != "") r2 += "   * " + _abbr(i4);
            }
            
            bbox.my_line = r1 + "\n" + (r2 != "" ? r2 : "") + "\n                     PAGE " + string(item_page + 1);
            
            bbox.last_line = bbox.my_line;
            bbox.char_idx = string_length(bbox.my_line);
            line_set = true;
            submenu_selection = 0; 
        }
        
        if (keyboard_check_pressed(global.RIGHT)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection == 0 || submenu_selection == 2) {
                if (global.inventory[item_page * 4 + submenu_selection + 1] != "") submenu_selection++;
                else if (item_page == 0 && global.inventory[4] != "") { item_page = 1; line_set = false; }
            } else if (item_page == 0 && global.inventory[4] != "") {
                item_page = 1; submenu_selection--; line_set = false;
            }
        }
        if (keyboard_check_pressed(global.LEFT)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection == 1 || submenu_selection == 3) {
                submenu_selection--;
            } else if (item_page == 1) {
                item_page = 0; submenu_selection++; line_set = false;
            }
        }
        if (keyboard_check_pressed(global.DOWN)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection == 0 && global.inventory[item_page * 4 + 2] != "") submenu_selection = 2;
            else if (submenu_selection == 1 && global.inventory[item_page * 4 + 3] != "") submenu_selection = 3;
        }
        if (keyboard_check_pressed(global.UP)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection == 2) submenu_selection = 0;
            else if (submenu_selection == 3) submenu_selection = 1;
        }
        
        draw_set_font(global.font);
        var _sw = string_width(" ");
        var _hw = (sprite_get_width(heart.sprite_index) * heart.image_xscale) / 2;
        var _ast1 = bbox.target_left + 16 + (_sw * 3);
        var _ast2 = bbox.target_left + 16 + (_sw * 18);
        
        heart.x = round((submenu_selection % 2 == 0) ? (_ast1 - _sw - _hw) : (_ast2 - _sw - _hw));
        heart.y = round(bbox.target_top + 20 + (floor(submenu_selection / 2) * string_height("M")));
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            keyboard_clear(global.CONFIRM);
            var actual_idx = item_page * 4 + submenu_selection;
            var item_name = global.inventory[actual_idx];
            
            if (item_name != "") {
                audio_play_sound(snd_heal_c, 1, false);
                use_item(item_name); 
                
                for (var k = actual_idx; k < array_length(global.inventory) - 1; k++) {
                    global.inventory[k] = global.inventory[k+1];
                }
                global.inventory[array_length(global.inventory) - 1] = "";
                
                bbox.my_line = "";
                bbox.last_line = "";
                bbox.char_idx = 0;
                
                set_state(FightState.ENEMY_ATTACK);
                heart.visible = false;
            }
        }
        break;

    case FightState.ACT_SELECT:
        if (!line_set) {
            var _acts = active_enemy.acts;
            var _r1 = "", _r2 = "", _r3 = "";
            
            for (var i = 0; i < array_length(_acts); i++) {
                var _act_item = _acts[i];
                var _act_name = is_struct(_act_item) ? _act_item.name : string(_act_item);
                
                if (string_copy(_act_name, 1, 2) == "* ") {
                    _act_name = string_delete(_act_name, 1, 2);
                }
                
                var _col = "   * " + _act_name;
                if (i % 2 == 0) {
                    while (string_length(_col) < 15) _col += " ";
                    if (i < 2) _r1 = _col;
                    else if (i < 4) _r2 = _col;
                    else _r3 = _col;
                } else {
                    if (i < 2) _r1 += _col;
                    else if (i < 4) _r2 += _col;
                    else _r3 += _col;
                }
            }
            
            bbox.my_line = _r1;
            if (_r2 != "") bbox.my_line += "\n" + _r2;
            if (_r3 != "") bbox.my_line += "\n" + _r3;
            
            bbox.last_line = bbox.my_line;
            bbox.char_idx = string_length(bbox.my_line);
            line_set = true;
            submenu_selection = 0; 
        }
        
        var _act_count = array_length(active_enemy.acts);
        
        if (keyboard_check_pressed(global.RIGHT)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection % 2 == 0 && submenu_selection + 1 < _act_count) submenu_selection++;
        }
        if (keyboard_check_pressed(global.LEFT)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection % 2 != 0) submenu_selection--;
        }
        if (keyboard_check_pressed(global.DOWN)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection + 2 < _act_count) submenu_selection += 2;
        }
        if (keyboard_check_pressed(global.UP)) {
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection - 2 >= 0) submenu_selection -= 2;
        }
        
        draw_set_font(global.font);
        var _sw = string_width(" ");
        var _hw = (sprite_get_width(heart.sprite_index) * heart.image_xscale) / 2;
        var _ast1 = bbox.target_left + 16 + (_sw * 3);
        var _ast2 = bbox.target_left + 16 + (_sw * 18);
        
        heart.x = round((submenu_selection % 2 == 0) ? (_ast1 - _sw - _hw) : (_ast2 - _sw - _hw));
        heart.y = round(bbox.target_top + 20 + (floor(submenu_selection / 2) * string_height("M")));
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            keyboard_clear(global.CONFIRM);
            audio_play_sound(snd_squeak, 1, false);
            var _chosen_act = active_enemy.acts[submenu_selection];
            
            if (is_struct(_chosen_act)) {
                act_text = variable_struct_exists(_chosen_act, "text") ? _chosen_act.text : "* ...";
                if (variable_instance_exists(active_enemy, "mercy") && variable_struct_exists(_chosen_act, "mercy_add")) {
                    active_enemy.mercy += _chosen_act.mercy_add;
                }
            } else {
                var _act_str = string(_chosen_act);
                var _clean_name = string_upper(string_replace(_act_str, "* ", ""));
                if (_clean_name == "CHECK" && variable_instance_exists(active_enemy, "check_text")) {
                    act_text = active_enemy.check_text;
                } else {
                    act_text = "* You used " + _act_str + ".";
                }
            }
            
            set_state(FightState.ACT_TEXT);
            heart.visible = false;
        }
        break;

    case FightState.ACT_TEXT:
        if (!line_set) {
            bbox.my_line = act_text;
            line_set = true;
        }
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            audio_play_sound(snd_squeak, 1, false);
            if (bbox.char_idx >= string_length(bbox.my_line)) {
                keyboard_clear(global.CONFIRM);
                bbox.my_line = "";
                bbox.last_line = "";
                bbox.char_idx = 0;
                set_state(FightState.ENEMY_ATTACK);
            } else {
                bbox.char_idx = string_length(bbox.my_line);
            }
        }
        break;

    case FightState.MERCY_SELECT:
        if (!line_set) {
            var can_spare = false;
            for (var i = 0; i < array_length(encounter.enemies); ++i) {
                var _e = encounter.enemies[i];
                if (instance_exists(_e) && !_e.dead && !_e.spared_done && _e.mercy >= 100) {
                    can_spare = true;
                    break;
                }
            }
            
            bbox.my_line = (can_spare ? "[Y]" : "") + "   * Spare\n   * Flee";
            bbox.last_line = bbox.my_line;
            bbox.char_idx = string_length(bbox.my_line);
            line_set = true;
            submenu_selection = 0;
        }
        
        if (keyboard_check_pressed(global.UP)) { submenu_selection--; audio_play_sound(snd_squeak, 1, false); }
        if (keyboard_check_pressed(global.DOWN)) { submenu_selection++; audio_play_sound(snd_squeak, 1, false); }
        submenu_selection = clamp(submenu_selection, 0, 1);
        
        draw_set_font(global.font);
        var _sw = string_width(" ");
        var _hw = (sprite_get_width(heart.sprite_index) * heart.image_xscale) / 2;
        heart.x = round(bbox.target_left + 16 + (_sw * 2) - _hw);
        heart.y = round(bbox.target_top + 20 + (submenu_selection * string_height("M")));
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            keyboard_clear(global.CONFIRM);
            audio_play_sound(snd_squeak, 1, false);
            if (submenu_selection == 0) { 
                var spared_anyone = false;
                for (var i = 0; i < array_length(encounter.enemies); ++i) {
                    var _e = encounter.enemies[i];
                    if (instance_exists(_e) && !_e.dead && !_e.spared_done && _e.mercy >= 100) {
                        _e.spared_done = true;
                        _e.image_alpha = 0.5;
                        spared_anyone = true;
                    }
                }
                
                if (spared_anyone) {
                    var all_done = true;
                    for (var i = 0; i < array_length(encounter.enemies); ++i) {
                        var _e = encounter.enemies[i];
                        if (instance_exists(_e) && !_e.dead && !_e.spared_done) {
                            all_done = false;
                        }
                    }
                    if (all_done) {
                        is_fleeing = false;
                        heart.visible = false;
                        heart.enablemovement = false;
                        set_state(FightState.PLAYER_WON);
                    } else {
                        act_text = "* You spared the enemy.";
                        set_state(FightState.ACT_TEXT);
                    }
                } else {
                    act_text = "* You spared the enemy.\n* But its name wasn't yellow.";
                    set_state(FightState.ACT_TEXT);
                }
                heart.visible = false;
                
            } else if (submenu_selection == 1) { 
                is_fleeing = true;
                heart.enablemovement = false;
                if (variable_global_exists("battle_music") && audio_is_playing(global.battle_music)) {
                    audio_stop_sound(global.battle_music);
                }
                set_state(FightState.PLAYER_WON);
            }
        }
        break;

    case FightState.ENEMY_ATTACK:
        var all_dead_or_spared = true;
        
        if (!enemy_attack_started) {
            bbox.my_line = "";
            bbox.last_line = "";
            bbox.char_idx = 0;
            
            heart.x = round((global.bbox_ideal[0] + global.bbox_ideal[2]) / 2);
            heart.y = round((global.bbox_ideal[1] + global.bbox_ideal[3]) / 2);
            heart.visible = true;
            heart.sprite_index = spr_heart_fight;
            heart.image_xscale = 0.5;
            heart.image_yscale = 0.5;
            heart.image_alpha = 1;
            heart.enablemovement = true;
            
            for (var i = 0; i < array_length(encounter.enemies); ++i) {
                var _e = encounter.enemies[i];
                if (instance_exists(_e) && !_e.dead && (!variable_instance_exists(_e, "spared_done") || !_e.spared_done)) {
                    if (variable_instance_exists(_e, "get_next_attack")) {
                        _e.current_attack = _e.get_next_attack();
                    } else if (variable_instance_exists(_e, "attacks") && array_length(_e.attacks) > 0) {
                        _e.current_attack = _e.attacks[irandom(array_length(_e.attacks) - 1)];
                    }
                }
            }
            enemy_attack_started = true;
        }
        
        var max_length = 0;
        for (var i = 0; i < array_length(encounter.enemies); ++i) {
            var _e = encounter.enemies[i];
            if (instance_exists(_e) && !_e.dead && (!variable_instance_exists(_e, "spared_done") || !_e.spared_done)) {
                all_dead_or_spared = false;
                if (variable_instance_exists(_e, "current_attack") && _e.current_attack != noone) {
                    max_length = max(max_length, _e.current_attack.length);
                    _e.current_attack.behavior();
                }
            }
        }
        
        if (!all_dead_or_spared) {
            if (attack_time < max_length) {
                attack_time++;
            } else {
                set_state(FightState.PLAYER_MENU);
                enemy_attack_started = false;
                player_attack_started = false;
                menu_reset = true;
                attack_time = 0;
                
                with (obj_simple_bullet) instance_destroy();
            }
            
            heart.x = clamp(heart.x, bbox.bb_left + 8, bbox.bb_right - 8);
            heart.y = clamp(heart.y, bbox.bb_top + 8, bbox.bb_bottom - 8);
        } else {
            is_fleeing = false;
            heart.visible = false;
            heart.enablemovement = false;
            set_state(FightState.PLAYER_WON);
        }
        break;
        
    case FightState.PLAYER_WON:
        if (variable_instance_exists(id, "is_fleeing") && is_fleeing) {
            if (heart.x > -15) {
                if (heart.sprite_index != spr_heart_fight_run) {
                    heart.sprite_index = spr_heart_fight_run;
                    heart.image_xscale = 0.5;
                    heart.image_yscale = 0.5;
                    heart.image_speed = 0; 
                    heart.visible = true;
                    audio_play_sound(snd_escaped, 1, false);
                }
                heart.image_index = (heart.image_index + (7.5 / game_get_speed(gamespeed_fps))) % sprite_get_number(spr_heart_fight_run);
                heart.x -= 2.5;
                return;
            } else {
                heart.visible = false;
            }
        } else {
            heart.visible = false;
            if (variable_global_exists("battle_music") && audio_is_playing(global.battle_music)) {
                audio_stop_sound(global.battle_music);
            }
        }
        
        heart.enablemovement = false;
        
        if (!line_set) {
            if (variable_instance_exists(id, "is_fleeing") && is_fleeing) {
                bbox.my_line = "* Escaped...";
            } else {
                var total_xp = 0;
                var total_gold = 0;
                var spared_count = 0;
                
                for (var i = 0; i < array_length(encounter.enemies); i++) {
                    var _e = encounter.enemies[i];
                    if (instance_exists(_e)) {
                        if (variable_instance_exists(_e, "spared_done") && _e.spared_done) {
                            spared_count++;
                        } else if (_e.dead) {
                            total_xp += _e.xp;
                            total_gold += _e.gold;
                        }
                    }
                }
                
                if (spared_count > 0 && total_xp == 0) {
                    bbox.my_line = "* You won!\n* You earned 0 XP and 0 gold.";
                } else {
                    bbox.my_line = "* You won!\n* You earned " + string(total_xp) + " XP and " + string(total_gold) + " gold.";
                }
            }
            bbox.last_line = bbox.my_line;
            bbox.char_idx = 0;
            line_set = true;
        }
        
        if (keyboard_check_pressed(global.CONFIRM)) {
            if (bbox.char_idx >= string_length(bbox.my_line)) {
                obj_plrmove.fight = false;
                obj_plrmove.enablemovement = true;
                obj_plrmove.alarm[1] = 10;
                obj_plrmove.actor.image_speed = 1;
                obj_plrmove.steps = 100;
                instance_create_depth(0, 0, -999, obj_fade, { 
                    target_room : global.return_room, 
                    set_x : obj_plrmove.x, 
                    set_y : obj_plrmove.y 
                });
                global.resume_music_after_fade = true;
            } else {
                bbox.char_idx = string_length(bbox.my_line);
            }
        }
        break;
}

var show_bt = (state == FightState.PLAYER_MENU);

layer_sprite_change(fight_bt, (show_bt && menu_selection == 0) ? spr_fight_bt_sel : spr_fight_bt);
layer_sprite_change(act_bt,   (show_bt && menu_selection == 1) ? spr_act_bt_sel : spr_act_bt);
layer_sprite_change(item_bt,  (show_bt && menu_selection == 2) ? spr_item_bt_sel : spr_item_bt);
layer_sprite_change(mercy_bt, (show_bt && menu_selection == 3) ? spr_mercy_bt_sel : spr_mercy_bt);
