if (instance_exists(obj_battle_box)) {
    var box = instance_find(obj_battle_box, 0);
    var sl = box.bb_left + 4;
    var st = box.bb_top + 4;
    var sw = (box.bb_right - 4) - sl;
    var sh = (box.bb_bottom - 4) - st;
    
    gpu_set_scissor(sl, st, sw, sh);
    draw_set_color(c_white);
    draw_circle(x, y, radius, false);
    gpu_set_scissor(0, 0, 10000, 10000);
}
