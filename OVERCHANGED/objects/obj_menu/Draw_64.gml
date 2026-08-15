draw_set_font(global.font);
draw_set_halign(fa_left);

var bw = 2; 

draw_set_color(c_white);
draw_rectangle(16, 16, 116, 84, false);
draw_set_color(c_black);
draw_rectangle(16 + bw, 16 + bw, 116 - bw, 84 - bw, false);

draw_set_color(c_white);
draw_text(22, 20, global.name);
draw_text(22, 38, "LV " + string(global.lv));
draw_text(22, 52, "HP " + string(global.hp) + "/" + string(global.maxhp));
draw_text(22, 66, "G  " + string(global.gold));

draw_set_color(c_white);
draw_rectangle(16, 88, 116, 160, false);
draw_set_color(c_black);
draw_rectangle(16 + bw, 88 + bw, 116 - bw, 160 - bw, false);

var btn_x = 48;
var btn_y = 96;
draw_set_color(c_white);
draw_text(btn_x, btn_y, "ITEM");
draw_text(btn_x, btn_y + 20, "STAT");
draw_text(btn_x, btn_y + 40, "CELL");

if (menu_state == 0) {
	draw_sprite(spr_heart, 0, btn_x - 12, btn_y + 8 + (selected * 20));
}

if (menu_state > 0) {
	draw_set_color(c_white);
	draw_rectangle(122, 16, 304, 180, false);
	draw_set_color(c_black);
	draw_rectangle(122 + bw, 16 + bw, 304 - bw, 180 - bw, false);
	
	draw_set_color(c_white);
	
	if (menu_state == 1 || menu_state == 11 || menu_state == 12) {
		if (menu_state == 12) {
			draw_text_ext(134, 26, info_text, 16, 150);
		} else {
			for (var i = 0; i < array_length(global.items); i++) {
				draw_text(150, 26 + (i * 20), global.items[i]);
			}
			if (menu_state == 1) {
				draw_sprite(spr_heart, 0, 138, 26 + 8 + (item_select * 20));
			}
			
			var act_y = 150;
			var act_col = (menu_state == 11) ? c_white : c_gray;
			draw_set_color(act_col);
			
			draw_text(146, act_y, "USE");
			draw_text(196, act_y, "INFO");
			draw_text(250, act_y, "DROP");
			
			if (menu_state == 11) {
				var heart_act_x = 134;
				if (action_select == 1) heart_act_x = 184;
				if (action_select == 2) heart_act_x = 238;
				draw_sprite(spr_heart, 0, heart_act_x, act_y + 8);
			}
		}
	} 
	else if (menu_state == 2) { 
		draw_text(132, 24, "\"" + global.name + "\"");
		draw_text(132, 48, "LV  " + string(global.lv));
		draw_text(132, 62, "HP  " + string(global.hp) + "/" + string(global.maxhp));
		draw_text(204, 48, "EXP " + string(global.xp));
		draw_text(204, 62, "NXT " + string(global.next_xp));
		draw_text(132, 86, "AT  " + string(global.at));
		draw_text(132, 100, "DEF " + string(global.def));
		draw_text(132, 124, "WEP: " + global.weapon);
		draw_text(132, 138, "ARM: " + global.armor);
	} 
	else if (menu_state == 3 || menu_state == 31) { 
		if (menu_state == 3) {
			draw_text(150, 26, "Call ???");
			draw_text(150, 46, "Call Frisk");
			draw_sprite(spr_heart, 0, 138, 26 + 8 + (cell_select * 20));
		} 
		else if (menu_state == 31) {
			if (call_phase == 0) {
				draw_text(134, 26, "Ringing...");
			} else {
				var sub_str = string_copy(call_text, 1, call_char_index);
				
				if (cell_select == 0) draw_set_font(fnt_wingdings);
				draw_text_ext(134, 26, sub_str, 16, 150);
				if (cell_select == 0) draw_set_font(global.font);
			}
		}
	}
}