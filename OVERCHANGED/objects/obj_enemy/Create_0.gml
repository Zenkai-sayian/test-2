dead = false;
spared_done = false;
base_x = x;
shake = 0;
slash_playing = false;
slash_frame = 0;
slash_dmg = 0;

if (!variable_instance_exists(id, "monster_id")) monster_id = "test_enemy";

var stats = get_monster_data(monster_id);

name = stats.name;
hp = stats.hp;
max_hp = stats.max_hp;
atk = stats.atk;
def = stats.def;
xp = stats.xp;
gold = stats.gold;

display_hp = hp;
show_bar_timer = 0;
hit_x = x;
hit_y = y;

sprite_index = stats.sprite;
idle_sprite = stats.sprite;
hurt_sprite = stats.hurt_sprite;
dead_sprite = stats.dead_sprite; 

acts = variable_struct_exists(stats, "acts") ? stats.acts : ["Check"];
check_text = variable_struct_exists(stats, "check_text") ? stats.check_text : "* No data.";
mercy = variable_struct_exists(stats, "mercy") ? stats.mercy : 0;
spared = variable_struct_exists(stats, "spared") ? stats.spared : false;
attacks = variable_struct_exists(stats, "attacks") ? stats.attacks : [];
current_attack = noone;

attack_deck = [];
get_next_attack = function() {
    if (array_length(attacks) == 0) return noone;
    if (array_length(attack_deck) == 0) {
        randomize();
        for (var i = 0; i < array_length(attacks); i++) {
            array_push(attack_deck, i);
        }
        attack_deck = array_shuffle(attack_deck);
    }
    return attacks[array_pop(attack_deck)];
};

take_damage = function(dmg) {
    show_bar_timer = 90;
    
    hit_x = ((bbox_left + bbox_right) / 2) + irandom_range(-25, 25);
    hit_y = ((bbox_top + bbox_bottom) / 2) - irandom_range(10, 40);
    
    if (dmg <= 0) {
        instance_create_depth(hit_x, hit_y - 20, -9999, obj_damagetext, { val: "MISS" });
        return;
    }
    
    audio_play_sound(snd_damage, 1, false);
    
    var final_dmg = max(1, round(dmg) - def);
    hp -= final_dmg;
    sprite_index = hurt_sprite;
    alarm[0] = 30;
    shake = 15;
    
    instance_create_depth(hit_x, hit_y - 20, -9999, obj_damagetext, { val: final_dmg });
};
