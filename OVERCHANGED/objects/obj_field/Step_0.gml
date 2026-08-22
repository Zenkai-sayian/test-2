if (instance_exists(bar)) {
    var right_limit = bbox_right - (sprite_get_width(bar.sprite_index) * bar.image_xscale);
    
    if (bar.x >= right_limit) {
        bar.x = right_limit;
        bar.speed = 0;
        mult = 0;
        target.take_damage(0);
        manager.set_state(FightState.ENEMY_ATTACK);
        instance_destroy(bar);
        instance_destroy();
    } else if (keyboard_check_pressed(global.CONFIRM)) {
        keyboard_clear(global.CONFIRM);
        audio_play_sound(snd_laz, 1, false);
        bar.speed = 0;
        bar.image_speed = 2;
        hit = point_distance(bar.x, bar.y, perfect_hit, bar.y);
        if (hit < 15) mult = 2;
        
        var _dmg = (mult > 0) ? (global.at * mult) : 0;
        target.slash_dmg = _dmg;
        target.slash_playing = true;
        target.slash_frame = 0;
        
        alarm[0] = 40;
    }
}
