randomize();

global.inventory = ["Pie", "Chocolate Coin", "", "", "", "", "", ""];
global.chest = ["", "", "", "", "", "", "", "", "", ""];

function apply_box_square(box) {
    var _h = (global.bbox_ideal[3] - global.bbox_ideal[1]) / 2;
    var _cx = (global.bbox_ideal[0] + global.bbox_ideal[2]) / 2;
    box.target_left = _cx - _h;
    box.target_right = _cx + _h;
    box.target_top = global.bbox_ideal[1];
    box.target_bottom = global.bbox_ideal[3];
}

function apply_box_rect(box) {
    box.use_ideal();
}

function use_item(item_name) {
    switch (item_name) {
        case "Pie":
            global.hp = global.maxhp;
            break;
        case "Chocolate Coin":
            global.hp = min(global.maxhp, global.hp + 10);
            break;
    }
}

function get_item_info(item_name) {
    switch (item_name) {
        case "Pie": return "* Butterscotch Pie\n* Heals all HP.";
        case "Chocolate Coin": return "* Chocolate Coin\n* Heals 10 HP.";
        default: return "* No info.";
    }
}

function get_call_text(call_index) {
    switch (call_index) {
        case 0: return "I AM A GREEN PIRATE";
        case 1: return "* You get the feeling that calling yourself wasn't the smartest idea.";
        default: return "...";
    }
}

global.monsters = {
    test_enemy: {
        name: "Test Enemy",
        sprite: spr_enemy_test,
        hurt_sprite: spr_enemy_test_hurt,
        dead_sprite: spr_enemy_test_dead,
        hp: 30,
        max_hp: 30,
        atk: 4,
        def: 0,
        xp: 10,
        gold: 20,
        mercy: 0,
        acts: [
            { name: "Check", text: "* TEST ENEMY - ATK 4 DEF 0\n* Gives you a tough time.", mercy_add: 0 },
            { name: "Talk", text: "* You talk to the enemy.\n* It ignores you.", mercy_add: 0 },
            { name: "Compliment", text: "* You compliment the enemy.\n* It blushes.", mercy_add: 50 },
            { name: "Hug", text: "* You hug the enemy.\n* It feels warm inside.", mercy_add: 50 }
        ],
        attacks: [
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var _cx = (box.target_left + box.target_right) / 2;
                    var _cy = (box.target_top + box.target_bottom) / 2;
                    
                    if (_time == 1) {
                        apply_box_square(box);
                        _mgr.ring_gap = irandom(7);
                        _mgr.ring_offset = 0;
                    }
                    
                    if (_time > 15 && (_time % 45 == 20)) {
                        _mgr.ring_gap = irandom(7);
                        _mgr.ring_offset = (_time + 25) * 3;
                        var g_dir = _mgr.ring_offset + (_mgr.ring_gap * 45);
                        var g_bx = _cx + lengthdir_x(140, g_dir);
                        var g_by = _cy + lengthdir_y(140, g_dir);
                        var g_b = instance_create_depth(g_bx, g_by, -1001, obj_simple_bullet);
                        g_b.direction = point_direction(g_bx, g_by, _cx, _cy);
                        g_b.speed = 1.8;
                        g_b.radius = 3.5;
                    }
                    
                    if (_time > 15 && (_time % 45 == 0)) {
                        var gap = variable_instance_exists(_mgr, "ring_gap") ? _mgr.ring_gap : irandom(7);
                        var offset = variable_instance_exists(_mgr, "ring_offset") ? _mgr.ring_offset : (_time * 3);
                        for (var i = 0; i < 8; i++) {
                            if (i == gap) continue;
                            var dir = offset + (i * 45);
                            var bx = _cx + lengthdir_x(140, dir);
                            var by = _cy + lengthdir_y(140, dir);
                            var b = instance_create_depth(bx, by, -1001, obj_simple_bullet);
                            b.direction = point_direction(bx, by, _cx, _cy);
                            b.speed = 2.2;
                            b.radius = 4.5;
                        }
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var heart = instance_find(obj_heart, 0);
                    
                    if (_time == 1) apply_box_rect(box);
                    
                    if (_time > 10 && _time % 6 == 0) {
                        var bx = irandom_range(box.target_left - 30, box.target_right + 30);
                        var by = box.target_top - 25;
                        var b = instance_create_depth(bx, by, -1001, obj_simple_bullet);
                        if (instance_exists(heart) && _time % 18 == 0) {
                            b.direction = point_direction(bx, by, heart.x, heart.y);
                        } else {
                            b.direction = choose(250, 260, 270, 280, 290);
                        }
                        b.speed = random_range(3.8, 5.5);
                        b.radius = choose(3.5, 4.5);
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    
                    if (_time == 1) apply_box_rect(box);
                    
                    if (_time > 10 && _time % 7 == 0) {
                        var _side = (_time div 7) % 2;
                        var _sx = (_side == 0) ? (box.target_left - 20) : (box.target_right + 20);
                        var _dir = (_side == 0) ? 0 : 180;
                        var _sy = irandom_range(box.target_top + 8, box.target_bottom - 8);
                        
                        var b = instance_create_depth(_sx, _sy, -1001, obj_simple_bullet);
                        b.direction = _dir;
                        b.spd = random_range(2.2, 3.0);
                        b.mode = 2;
                        b.radius = 3.5;
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var _cx = (box.target_left + box.target_right) / 2;
                    
                    if (_time == 1) apply_box_square(box);
                    
                    if (_time > 15 && _time % 5 == 0) {
                        var angle = 220 + abs(sin(_time * 0.04)) * 100;
                        var b = instance_create_depth(_cx, box.target_top - 25, -1001, obj_simple_bullet);
                        b.direction = angle;
                        b.speed = 3.5;
                        b.radius = 3.5;
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var _cx = (box.target_left + box.target_right) / 2;
                    var _cy = (box.target_top + box.target_bottom) / 2;
                    
                    if (_time == 1) apply_box_square(box);
                    
                    if (_time > 15 && _time % 40 == 0) {
                        var sides = [
                            [_cx, box.target_top - 30],
                            [box.target_right + 30, _cy],
                            [_cx, box.target_bottom + 30],
                            [box.target_left - 30, _cy]
                        ];
                        
                        for (var i = 0; i < 4; i++) {
                            var b = instance_create_depth(sides[i][0], sides[i][1], -1001, obj_simple_bullet);
                            b.speed = 2.2;
                            b.direction = point_direction(sides[i][0], sides[i][1], _cx, _cy);
                            b.mode = 1;
                            b.radius = 4.0;
                        }
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    
                    if (_time == 1) apply_box_square(box);
                    
                    if (_time > 10 && _time % 12 == 0) {
                        var bx = irandom_range(box.target_left + 10, box.target_right - 10);
                        var by = box.target_top - 30;
                        var b = instance_create_depth(bx, by, -1001, obj_simple_bullet);
                        b.vspeed = random_range(2, 3.5);
                        b.hspeed = random_range(-2, 2);
                        b.mode = 3;
                        b.bounces = 4;
                        b.radius = choose(4.5, 6);
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var _cx = (box.target_left + box.target_right) / 2;
                    var _cy = (box.target_top + box.target_bottom) / 2;
                    
                    if (_time == 1) apply_box_square(box);
                    
                    if (_time > 15 && _time % 55 == 0) {
                        var rot = irandom(360);
                        for (var i = 0; i < 8; i++) {
                            var dir = rot + (i * 45);
                            var bx = _cx + lengthdir_x(130, dir);
                            var by = _cy + lengthdir_y(130, dir);
                            var b = instance_create_depth(bx, by, -1001, obj_simple_bullet);
                            b.direction = point_direction(bx, by, _cx, _cy) + irandom_range(-8, 8);
                            b.speed = 2.4;
                            b.radius = 4.0;
                        }
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var heart = instance_find(obj_heart, 0);
                    
                    if (_time == 1) apply_box_rect(box);
                    
                    if (_time > 10 && _time % 14 == 0) {
                        var target_x = instance_exists(heart) ? heart.x : ((box.target_left + box.target_right) / 2);
                        var spawn_x = clamp(target_x + irandom_range(-30, 30), box.target_left + 8, box.target_right - 8);
                        var b = instance_create_depth(spawn_x, box.target_top - 20, -1001, obj_simple_bullet);
                        b.vspeed = 3.0;
                        b.hspeed = random_range(-0.5, 0.5);
                        b.radius = 4;
                    }
                    
                    if (_time > 30 && _time % 30 == 0) {
                        var from_left = choose(true, false);
                        var sx = from_left ? (box.target_left - 15) : (box.target_right + 15);
                        var sy = instance_exists(heart) ? heart.y : ((box.target_top + box.target_bottom) / 2);
                        var b2 = instance_create_depth(sx, sy, -1001, obj_simple_bullet);
                        b2.hspeed = from_left ? 2.4 : -2.4;
                        b2.vspeed = 0;
                        b2.radius = 4.5;
                    }
                }
            },
            {
                length: 320,
                behavior: function() {
                    var _mgr = instance_find(obj_fightmanager, 0);
                    var _time = _mgr.attack_time;
                    var box = _mgr.bbox;
                    var heart = instance_find(obj_heart, 0);
                    var _cx = (box.target_left + box.target_right) / 2;
                    var _cy = (box.target_top + box.target_bottom) / 2;
                    
                    if (_time == 1) apply_box_square(box);
                    
                    if (_time > 10 && _time % 12 == 0) {
                        var dir = _time * 9;
                        var bx = _cx + lengthdir_x(140, dir);
                        var by = _cy + lengthdir_y(140, dir);
                        var b = instance_create_depth(bx, by, -1001, obj_simple_bullet);
                        var target_x = instance_exists(heart) ? heart.x : _cx;
                        var target_y = instance_exists(heart) ? heart.y : _cy;
                        b.direction = point_direction(bx, by, target_x, target_y);
                        b.speed = 2.6;
                        b.radius = 3.5;
                    }
                }
            }
        ]
    }
};

function get_monster_data(monster_id) {
    if (variable_struct_exists(global.monsters, monster_id)) {
        var base = global.monsters[$ monster_id];
        return {
            name: base.name,
            sprite: base.sprite,
            hurt_sprite: base.hurt_sprite,
            dead_sprite: base.dead_sprite,
            hp: base.hp,
            max_hp: base.max_hp,
            atk: base.atk,
            def: base.def,
            xp: base.xp,
            gold: base.gold,
            mercy: base.mercy,
            acts: base.acts,
            spared: false,
            attacks: variable_struct_exists(base, "attacks") ? base.attacks : []
        };
    }
    return noone;
}
