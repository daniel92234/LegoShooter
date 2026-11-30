draw_self()

// Handle sprites with glow
var glow_sprite = asset_get_index(sprite_get_name(sprite_index) + "_glow")

if sprite_exists(glow_sprite){
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 1.0);
	}
		draw_sprite_ext(glow_sprite, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
	if instance_exists(o_bkg_lighting){
		shader_set_uniform_f(o_bkg_lighting.u_emissive, 0.0);
	}
}
