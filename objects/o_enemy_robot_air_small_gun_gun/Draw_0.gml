draw_sprite_ext(sprite_index,image_index,x,y,image_xscale,image_yscale,image_angle,parent.hurt_col,image_alpha)
if instance_exists(o_bkg_lighting){
	shader_set_uniform_f(o_bkg_lighting.u_emissive, 1.0);
}
	draw_sprite_ext(s_enemy_robot_air_small_part6_glow, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
if instance_exists(o_bkg_lighting){
	shader_set_uniform_f(o_bkg_lighting.u_emissive, 0.0);
}
