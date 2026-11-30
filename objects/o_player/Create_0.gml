player = "Player"
gun_1 = o_gun_1
gun_2 = noone
//main variables
hp_max = 100; //health.
hp = hp_max;
shield_max = 50;
shield = shield_max;
facing = 1; //facing left or right
dir3 = 1; //direction of head
grenades = 2; //grenades 
hurt_col = c_white;
walk_speed_mod = 0;
jump_power_mod = 0;
over_shield = 0;
damage_multiplier = 1;
walk_ticker = 0;
jump_ticker = 0;
damage_ticker = 0;
//gun stuff
gun_slot_1 = noone; //gun in our hands
gun_slot_2 = noone; //gun in our pocket
gun_ground = noone; //the gun on the ground
slot = 1; //which gun we are holding (gun_slot_1 or gun_slot_2)
add_shield_point = true;
can_hit = true;

can_pickup = false;
state = "Air";
in_water = false;
meeting_climb = false;
on_ground = false;

if gun_1 != noone{
	with instance_create_layer(x,y,"Game_Objects", gun_1){ //create gun in our hands
	    o_player.gun_slot_1 = id;
	    slot = 1;
	    state = "Active";
	    sprite_index = gun_spr;
	    hurt_col = c_white;
	}
}

if gun_2 != noone{
	with instance_create_layer(x,y,"Game_Objects", gun_2){ //create gun in our hands
	    o_player.gun_slot_2 = id;
	    slot = 2;
		if other.gun_1 != noone{
			state = "Inactive";
		}
		else{
			state = "Active";
		}
	    sprite_index = gun_spr;
	    hurt_col = c_white;
	}
}

//other stuff
my_head = instance_create_layer(x, y - 13, "Game_Objects", o_head)
with my_head{
	depth = other.depth+DEPTH_OFFSET_PLAYER_HEAD
	parent = other.id;
}
