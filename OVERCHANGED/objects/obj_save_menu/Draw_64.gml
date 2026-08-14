draw_set_font(global.font);
draw_set_halign(fa_left);

var bx = 60;
var by = 50;
var bw = 2;

var txt_col = (menu_state == 1) ? c_yellow : c_white;

draw_set_color(c_white);
draw_rectangle(bx, by, bx + 200, by + 100, false);
draw_set_color(c_black);
draw_rectangle(bx + bw, by + bw, bx + 200 - bw, by + 100 - bw, false);

draw_set_color(txt_col);
draw_text(bx + 16, by + 16, global.name);
draw_text(bx + 90, by + 16, "LV " + string(global.lv));
draw_text(bx + 150, by + 16, time_str);
draw_text(bx + 16, by + 36, global.room_name);

if (menu_state == 0) {
	draw_text(bx + 40, by + 70, "Save");
	draw_text(bx + 120, by + 70, "Return");
	
	var hx = (selected == 0) ? (bx + 24) : (bx + 104);
	draw_set_color(c_white);
	draw_sprite(spr_heart, 0, hx, by + 78);
} else {
	draw_text(bx + 40, by + 70, "File saved.");
}