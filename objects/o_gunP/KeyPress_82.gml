if state == "Active" and hit == false and hold_grenade != "Holding"{
    if ammo < clip_size and total_ammo > 0 and (reload_state == "Out" or reload_state == "Ready"){
        event_user(0);
    }
}

