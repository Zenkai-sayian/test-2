if (is_dead) {
    death_timer++;
    
    if (death_timer == 90) {
        audio_play_sound(snd_break2, 99, false);
        var _num_frames = sprite_get_number(spr_heart_fight_debris);
        for (var i = 0; i < 6; i++) {
            array_push(shards, {
                x: x,
                y: y,
                hsp: random_range(-4, 4),
                vsp: random_range(-6, -2),
                img: irandom(max(_num_frames - 1, 0))
            });
        }
    }
    
    if (array_length(shards) > 0) {
        var _num_frames = sprite_get_number(spr_heart_fight_debris);
        var _anim_spd = 7.5 / game_get_speed(gamespeed_fps);
        for (var i = 0; i < array_length(shards); i++) {
            shards[i].x += shards[i].hsp;
            shards[i].y += shards[i].vsp;
            shards[i].vsp += 0.2; 
            shards[i].img += _anim_spd;
            if (shards[i].img >= _num_frames) shards[i].img -= _num_frames;
        }
    }
    
    if (death_timer == 240) {
        var _rm_go = asset_get_index("room_gameover");
        if (_rm_go != -1 && room_exists(_rm_go)) {
            instance_create_depth(0, 0, -999, obj_fade, { 
                target_room : _rm_go, 
                set_x : 0, 
                set_y : 0,
                spd: 0.01,
                fade_spd: 0.01,
                fade_speed: 0.01
            });
        } else {
            room_restart();
        }
    }
    return;
}

if (global.hp <= 0 && !is_dead) {
    global.hp = 0;
    is_dead = true;
    enablemovement = false;
    sprite_index = spr_break_heart_fight;
    image_speed = 0;
    image_index = 0;
    iframes = 0;
    
    if (variable_global_exists("battle_music") && audio_is_playing(global.battle_music)) {
        audio_stop_sound(global.battle_music);
    }
    
    audio_play_sound(snd_break1, 99, false);
    
    with (obj_fightmanager) visible = false;
    with (obj_battle_box) visible = false;
    with (obj_enemy) visible = false;
    with (obj_simple_bullet) visible = false;
    with (obj_field) visible = false;
    with (obj_attack_bar) visible = false;
    with (obj_damagetext) visible = false;
    return;
}

if (enablemovement) {
    var h = (keyboard_check(global.RIGHT) - keyboard_check(global.LEFT)) * spd;
    var v = (keyboard_check(global.DOWN) - keyboard_check(global.UP)) * spd;
    x += h;
    y += v;
}

if (sprite_index != spr_heart_fight_run) {
    if (iframes > 0) {
        iframes--;
        image_index = (iframes div 4) mod 2;
    } else {
        image_index = 0;
    }
}
