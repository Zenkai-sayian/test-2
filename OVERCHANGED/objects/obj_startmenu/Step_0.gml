if (state == 0) {
    if (keyboard_check_pressed(global.CONFIRM)) {
        if (intro_watched) {
            room_goto_next();
        } else {
            state = 1;
        }
    }

    if (blink_timer > 0) {
        blink_timer--;
    } else {
        layer_set_visible(letters_layer, !layer_get_visible(letters_layer));
        blink_timer = 30;
    }
    exit;
}

if (state == 1) {
    fade_alpha += fade_speed;
    if (fade_alpha >= 1) {
        fade_alpha = 1;
        layer_set_visible(letters_layer, false);
        if (title_layer != -1) {
            layer_set_visible(title_layer, false);
        }

        if (intro_music == -1 || !audio_is_playing(intro_music)) {
            intro_music = audio_play_sound(mus_calmer, 10, true);
        }

        slide_current = 0;
        slide_alpha = 0;
        set_subtext(0);

        state = 2;
    }
    exit;
}

if (state == 2) {
    fade_alpha -= fade_speed;
    if (fade_alpha <= 0) {
        fade_alpha = 0;
        state = 4;
    }
    exit;
}

if (state == 4) {
    if (slide_alpha < 1) {
        slide_alpha += slide_fade_speed;
        if (slide_alpha > 1) slide_alpha = 1;
    }

    if (keyboard_check_pressed(global.CONFIRM)) {
        slide_text_current = slide_text_full;
        slide_char_index = string_length(slide_text_full);
        slide_alpha = 1;
        state = 5;
        exit;
    }

    slide_type_timer++;
    if (slide_type_timer >= slide_type_speed) {
        slide_type_timer = 0;
        if (slide_char_index < string_length(slide_text_full)) {
            slide_char_index++;
            var _char = string_char_at(slide_text_full, slide_char_index);
            slide_text_current += _char;
            if (_char != " " && _char != "\n") {
                audio_play_sound(snd_txt2, 10, false);
            }
        } else {
            if (slide_alpha >= 1) {
                state = 5;
            }
        }
    }
    exit;
}

if (state == 5) {
    var _advance = keyboard_check_pressed(global.CONFIRM);

    if (!_advance) {
        slide_hold_timer++;
        if (slide_hold_timer >= slide_hold_duration) {
            _advance = true;
        }
    }

    if (_advance) {
        if (sub_text_index < array_length(slides[slide_current].texts) - 1) {
            set_subtext(sub_text_index + 1);
            state = 4;
        } else {
            state = 6;
        }
    }
    exit;
}

if (state == 6) {
    slide_alpha -= slide_fade_speed;
    if (slide_alpha <= 0) {
        slide_alpha = 0;
        slide_current++;

        if (slide_current < slide_total) {
            set_subtext(0);
            state = 4;
        } else {
            state = 7;
        }
    }
    exit;
}

if (state == 7) {
    fade_alpha += fade_speed;
    if (fade_alpha >= 1) {
        fade_alpha = 1;
        if (intro_music != -1 && audio_is_playing(intro_music)) {
            audio_stop_sound(intro_music);
            intro_music = -1;
        }

        layer_set_visible(letters_layer, true);
        if (title_layer != -1) {
            layer_set_visible(title_layer, true);
        }

        slide_text_current = "";
        intro_watched = true;
        blink_timer = 30;
        state = 8;
    }
    exit;
}

if (state == 8) {
    fade_alpha -= fade_speed;
    if (fade_alpha <= 0) {
        fade_alpha = 0;
        state = 0;
    }
    exit;
}
