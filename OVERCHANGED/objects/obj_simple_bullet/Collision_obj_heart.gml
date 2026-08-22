if (!other.iframes && !other.is_dead) {
    global.hp -= damage;
    audio_play_sound(snd_hurt1, 99, false);
    other.iframes = 15;
    instance_destroy();
}
