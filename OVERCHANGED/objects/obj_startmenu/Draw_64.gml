if (state >= 2 && state <= 6) {
    draw_set_alpha(1);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 320, 240, false);

    var _pic_cx = 160;
    var _pic_cy = 80;
    var _cur_slide = slides[slide_current];

    if (slide_alpha > 0) {
        var _spr = _cur_slide.sprite;
        var _sw = sprite_get_width(_spr);
        var _sh = sprite_get_height(_spr);
        var _scale = min(1, 160 / _sw, 90 / _sh);

        var _draw_x = _pic_cx;
        var _draw_y = _pic_cy;

        if (sprite_get_xoffset(_spr) == 0 && sprite_get_yoffset(_spr) == 0) {
            _draw_x -= (_sw * _scale) / 2;
            _draw_y -= (_sh * _scale) / 2;
        }

        if (_cur_slide.shake) {
            _draw_x += choose(-1, 0, 1);
            _draw_y += choose(-1, 0, 1);
        }

        draw_sprite_ext(_spr, 0, _draw_x, _draw_y, _scale, _scale, 0, c_white, slide_alpha);
    }

    if (string_length(slide_text_current) > 0) {
        var _text_alpha = (slide_current == slide_total - 1 && state == 6) ? slide_alpha : 1;
        draw_set_alpha(_text_alpha);

        var _text_y = 138;
        var _line_h = 13;

        if (variable_global_exists("font1") && font_spr != -1) {
            var _cur_lines = string_split(slide_text_current, "\n");
            for (var l = 0; l < array_length(_cur_lines); l++) {
                var _line_str = _cur_lines[l];
                var _full_w = (l < array_length(full_lines)) ? get_str_width(full_lines[l]) : get_str_width(_line_str);
                var _lx = 160 - (_full_w / 2);
                var _ly = _text_y + (l * _line_h);

                var _line_len = string_length(_line_str);
                for (var c = 1; c <= _line_len; c++) {
                    var _ord = ord(string_char_at(_line_str, c)) - 32;
                    if (_ord >= 0 && _ord < array_length(global.font1)) {
                        draw_sprite_ext(font_spr, _ord, _lx, _ly, 1, 1, 0, c_white, _text_alpha);
                        _lx += global.font1[_ord] + char_space;
                    }
                }
            }
        } else {
            draw_set_font(-1);
            draw_set_color(c_white);
            draw_set_halign(fa_center);
            draw_set_valign(fa_top);
            draw_text(160, _text_y, slide_text_current);
            draw_set_halign(fa_left);
        }
    }
    draw_set_alpha(1);
}

if (fade_alpha > 0) {
    draw_set_alpha(fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, 320, 240, false);
    draw_set_alpha(1);
}
