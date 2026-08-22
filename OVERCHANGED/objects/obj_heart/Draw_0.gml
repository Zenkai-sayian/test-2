if (is_dead) {
    draw_clear(c_black);
}

if (array_length(shards) > 0) {
    for (var i = 0; i < array_length(shards); i++) {
        draw_sprite_ext(spr_heart_fight_debris, floor(shards[i].img), shards[i].x, shards[i].y, image_xscale, image_yscale, 0, c_white, 1);
    }
} else {
    draw_self();
}
