(instance_exists(target)) { target.take_damage(stored_dmg); }

if (instance_exists(manager)) {
    manager.set_state(FightState.ENEMY_ATTACK);
}

instance_destroy();

}
