timer++;

if (instance_exists(obj_heart) && place_meeting(x, y, obj_heart) && obj_heart.iframes <= 0) {
    global.hp -= damage;
    obj_heart.iframes = 60;
}

if (mode == 1) {
    if (timer < 25) {
        speed *= 0.85;
    } else if (timer == 25) {
        speed = 0;
        if (instance_exists(obj_heart)) {
            direction = point_direction(x, y, obj_heart.x, obj_heart.y);
        }
    } else if (timer == 35) {
        speed = 8.5;
    }
} else if (mode == 2) {
    x += lengthdir_x(spd, direction) + lengthdir_x(4, direction + 90) * sin(timer * 0.2);
    y += lengthdir_y(spd, direction) + lengthdir_y(4, direction + 90) * sin(timer * 0.2);
} else if (mode == 3) {
    vspeed += 0.25;
} else if (mode == 5) {
    if (timer < 30) {
        speed *= 0.92;
    } else if (timer == 30) {
        speed = 0;
    } else if (timer == 45) {
        direction += 180 + irandom_range(-20, 20);
        speed = 4.5;
        mode = 0;
    }
}

if (instance_exists(obj_fightmanager)) {
    var bx = obj_fightmanager.bbox;
    
    if (bounces > 0 && y >= bx.bb_bottom - radius - 4) {
        y = bx.bb_bottom - radius - 4;
        vspeed = -abs(vspeed) * 0.85;
        bounces--;
    }
    
    if (y > bx.bb_bottom + 250 || y < bx.bb_top - 250 || x < bx.bb_left - 250 || x > bx.bb_right + 250) {
        instance_destroy();
    }
}
