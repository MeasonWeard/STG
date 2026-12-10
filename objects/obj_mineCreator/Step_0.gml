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

    //var mx;
    //var my;
	
	var mx = random_range(0, room_width);
	var my = room_height * 0.5 + random_range(-range, range);

	//if (choose(true, false)) {

	//    //horizontal
	//    mx = random_range(0, room_width);
	//    my = room_height * 0.5 + random_range(-range, range);

	//} else {

	//    //vertical
	//    mx = room_width * 0.5 + random_range(-range, range);
	//    my = random_range(0, room_height);

	//}

    var mine = instance_create_layer(mx, my, "Instances", obj_mine);
	mine.faction = faction;
	mine.damage = damage;
	
}