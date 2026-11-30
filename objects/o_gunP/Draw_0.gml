var glow_sprite = asset_get_index(sprite_get_name(sprite_index) + "_glow")
if state == "Ground"{
	draw_self()
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 1.0);
	}
		if sprite_exists(glow_sprite){
			draw_sprite(glow_sprite, image_index, x, y);
		}
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 0.0);
	}
}
else if state == "Active"{
	draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, o_player.hurt_col, 1);
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 1.0);
	}
	if sprite_exists(glow_sprite){
		draw_sprite_ext(glow_sprite, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
	}
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 0.0);
	}
}
