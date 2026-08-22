draw_set_font(global.font);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

draw_set_colour(c_black);
draw_text(x - 2, y, string(val));
draw_text(x + 2, y, string(val));
draw_text(x, y - 2, string(val));
draw_text(x, y + 2, string(val));
draw_text(x - 2, y - 2, string(val));
draw_text(x + 2, y + 2, string(val));
draw_text(x - 2, y + 2, string(val));
draw_text(x + 2, y - 2, string(val));

if (val == "MISS") {
    draw_set_colour(c_silver);
} else {
    draw_set_colour(c_red);
}

draw_text(x, y, string(val));

draw_set_halign(fa_left);
draw_set_valign(fa_top);