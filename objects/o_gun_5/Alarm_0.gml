if (state == "Active" or state == "Inactive"){
	if ammo < clip_size and total_ammo > 0{
		ammo += 1;
		total_ammo -= 1;
		event_user(0);
	}
	else{
		reload_state = "Ready";
	}
}
