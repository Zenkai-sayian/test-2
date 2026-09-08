visible = true;
depth = -9999;
display_set_gui_size(320, 240);

letters_layer = layer_get_id("letters");
title_layer = -1;

var _all_layers = layer_get_all();
for (var i = 0; i < array_length(_all_layers); i++) {
    var _lay = _all_layers[i];
    var _elements = layer_get_all_elements(_lay);
    for (var j = 0; j < array_length(_elements); j++) {
        if (layer_get_element_type(_elements[j]) == layerelementtype_sprite) {
            if (layer_sprite_get_sprite(_elements[j]) == spr_title) {
                title_layer = _lay;
                break;
            }
        }
    }
    if (title_layer != -1) break;
}

font_spr = object_get_sprite(obj_letters);
if (font_spr == -1) {
    if (asset_get_index("spr_font1") != -1) font_spr = asset_get_index("spr_font1");
    else if (asset_get_index("spr_font") != -1) font_spr = asset_get_index("spr_font");
    else if (asset_get_index("spr_font_main") != -1) font_spr = asset_get_index("spr_font_main");
    else if (asset_get_index("spr_letters") != -1) font_spr = asset_get_index("spr_letters");
}

char_space = 2;
blink_timer = 30;
intro_watched = false;

state = 0;
fade_alpha = 0;
fade_speed = 0.08;

slide_current = 0;
slide_alpha = 0;
slide_fade_speed = 0.08;

sub_text_index = 0;
full_lines = [];

slides = [
    {
        sprite : pxArt__9_,
        shake : false,
        texts : [
            "Long ago, humans and monsters used to share the surface; that was until the humans grew scared."
        ]
    },
    {
        sprite : spr_heart,
        shake : true,
        texts : [
            "They were terrified of them, and what was the Final straw, for whatever reason, somehow, someway. The humans saw a monster absorbing a human soul which started the war."
        ]
    },
    {
        sprite : pxArt__2_,
        shake : false,
        texts : [
            "But as the humans were about to slay the queen's Daughter, ASGORE, they were stopped by another human…"
        ]
    },
    {
        sprite : pxArt__3_,
        shake : false,
        texts : [
            "A human called Chamberlain. Following this action, other humans dropped their weapons and gave up; they didn’t want to fight, they didn’t want to kill any longer, they were tired, and wanted this to end."
        ]
    },
    {
        sprite : pxArt__4_,
        shake : false,
        texts : [
            "The legends foretell that 7 human souls can break the barrier…but if that’s the case, why haven’t they broken out yet?"
        ]
    },
    {
        sprite : pxArt__5_,
        shake : false,
        texts : [
            "201X\nThe humans, still fearing the barrier breaking and the monsters coming to rage war on the surface, have continued to train the next generation-at incredibly young ages."
        ]
    },
    {
        sprite : pxArt__6_,
        shake : false,
        texts : [
            "But what happens if one child doesn't want to fight in a battle that was never their own to start with?",
            "And what happens when those on the surface do not take any kinder than they did with TRAITORS before them."
        ]
    },
    {
        sprite : pxArt__7_,
        shake : false,
        texts : [
            "The child runs.",
            "No aim of direction, just running, DETERMINED to get away, to escape this hell."
        ]
    },
    {
        sprite : pxArt__5_,
        shake : false,
        texts : [
            "There is one place a scared child might go. A mountain, with stories stating that those who climb the mountain will find themselves to never return, if you manage to get up there before you're dead.",
            "Despite it all, the child takes a risk-running until they reach an entrance, running in, and then."
        ]
    },
    {
        sprite : pxArt__8_,
        shake : false,
        texts : [
            "They fall, whether intentional or not-the child falls into the mountain, landing on a bed of flowers, and whatever the child decides to do next is unclear from here."
        ]
    }
];

slide_total = array_length(slides);

get_str_width = function(_str, _scale = 1) {
    if (!variable_global_exists("font1")) return string_width(_str) * _scale;
    var _w = 0;
    var _len = string_length(_str);
    for (var i = 1; i <= _len; i++) {
        var _ord = ord(string_char_at(_str, i)) - 32;
        if (_ord >= 0 && _ord < array_length(global.font1)) {
            _w += (global.font1[_ord] + char_space) * _scale;
        }
    }
    if (_len > 0) _w -= char_space * _scale;
    return _w;
};

wrap_text = function(_str, _max_w) {
    var _paras = string_split(_str, "\n");
    var _result = "";

    for (var p = 0; p < array_length(_paras); p++) {
        var _words = string_split(_paras[p], " ");
        var _cur_line = "";
        var _para_res = "";

        for (var i = 0; i < array_length(_words); i++) {
            var _w = _words[i];
            if (_w == "") continue;
            if (_cur_line == "") {
                _cur_line = _w;
            } else {
                var _test_line = _cur_line + " " + _w;
                if (get_str_width(_test_line) > _max_w) {
                    _para_res += (_para_res == "" ? "" : "\n") + _cur_line;
                    _cur_line = _w;
                } else {
                    _cur_line = _test_line;
                }
            }
        }
        if (_cur_line != "") {
            _para_res += (_para_res == "" ? "" : "\n") + _cur_line;
        }

        _result += (_result == "" ? "" : "\n") + _para_res;
    }
    return _result;
};

set_subtext = function(_sub_idx) {
    sub_text_index = _sub_idx;
    var _raw = slides[slide_current].texts[_sub_idx];
    slide_text_full = wrap_text(_raw, 260);
    full_lines = string_split(slide_text_full, "\n");
    slide_text_current = "";
    slide_char_index = 0;
    slide_type_timer = 0;
    slide_hold_timer = 0;
};

slide_text_full = "";
slide_text_current = "";
slide_char_index = 0;
slide_type_speed = 2;
slide_type_timer = 0;
slide_hold_timer = 0;
slide_hold_duration = 200;

intro_music = -1;
