alarm[0] = reload_speed_per_ammo;
if ammo < clip_size and total_ammo > 0{
	if ammo == 0{
		reload_state = "Reloading";
	}
	else if ammo > 0{
		reload_state = "Reloading-Ready"
	}
	sprite_index = gun_spr_reload;
	image_index = 0;
	image_speed = sprite_get_number(sprite_index) / reload_speed_per_ammo;
}
else{
	sprite_index = gun_spr;
	image_index = 7;
	image_speed = 0.2;
}