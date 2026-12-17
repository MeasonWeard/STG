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
	
	mines = array_shuffle(mines);
	
    for (var i = 0; i < len; i++) {

        var mine = mines[i];

        if (!instance_exists(mine)) continue;
		
        instance_destroy(mine);

        break;

    }
	
	var total = instance_number(obj_mine);
	
	tick = round(max(maxTick * 0.5, maxTick - (total) * 2));
	
}