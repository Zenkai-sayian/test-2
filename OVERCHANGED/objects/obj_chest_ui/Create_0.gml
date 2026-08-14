pos_x = 0;
pos_y_inv = 0;
pos_y_chest = 0;

if (!variable_global_exists("chest")) {
    global.chest = array_create(10, "");
}