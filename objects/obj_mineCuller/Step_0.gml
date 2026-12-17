if (tick > 0) {

	tick --;
	
} else {

	tick = maxTick;
	
	var mines = [];
	
	with (obj_mine) {
	
		array_push(mines, self);
	
	}
	
	var len = array_length(mines);
	
	if (len == 0) exit;
	
	array_shuffle(mines);
	
	var mine = mines[0];
	
	//mine.detonate();
	
	instance_destroy(mine);
	
	tick = round(max(maxTick * 0.5, maxTick - (len - 1) * 2));
	
}