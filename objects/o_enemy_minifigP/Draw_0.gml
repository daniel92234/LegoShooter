draw_sprite_ext(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, hurt_col, 1);
if sprite_index == asset_get_index("s_enemy_jump_jetpack_" + enemy_type){
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 1.0);
	}
		draw_sprite_ext(s_enemy_jump_jetpack_glow, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 0.0);
	}
}
