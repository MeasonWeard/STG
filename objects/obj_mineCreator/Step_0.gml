var currentMines = instance_number(obj_mine);

if (mines <= 0 or currentMines >= maxMines) {

	instance_destroy();
	exit;
	
}

if (tick > 0) {

	tick --;
	
} else {
	
    tick = 4;
    mines--;

	var mx = random_range(pad, room_width - pad);
	var my = random_range(pad, room_height - pad);

    var mine = instance_create_layer(mx, my, "Instances", obj_mine);
	mine.faction = faction;
	mine.damage = damage;
	
}