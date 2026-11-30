if state == "Ground" and !in_water{
    vspeed =- jump_power;
}
else if in_water and state != "Climb"{
    vspeed =- jump_power * global.water_movement_reduction;
}
