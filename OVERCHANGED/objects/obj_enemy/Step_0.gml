if (slash_playing) {
    slash_frame += (sprite_get_speed(spr_slash) / game_get_speed(gamespeed_fps));
    if (slash_frame >= sprite_get_number(spr_slash)) {
        slash_playing = false;
        take_damage(slash_dmg);
    }
}

if (shake > 0) {
    shake--;
    x = base_x + choose(-4, 4, -2, 2);
} else if (x != base_x) {
    x = base_x;
}

if (hp <= max_hp * 0.2 && !dead && !spared_done) {
    mercy = 100;
}

if (spared_done) {
    image_speed = 0;
} else if (hp <= 0 && !dead) {
    dead = true;
    sprite_index = dead_sprite;
    audio_play_sound(snd_vaporized, 1, false);
}

if (dead) {
    if (image_index > image_number - 1) instance_destroy();
}

if (display_hp != hp) {
    display_hp += (hp - display_hp) * 0.25;
    if (abs(display_hp - hp) < 0.5) display_hp = hp;
} else if (show_bar_timer > 10) {
    show_bar_timer = 10;
}

if (show_bar_timer > 0) {
    show_bar_timer--;
}
