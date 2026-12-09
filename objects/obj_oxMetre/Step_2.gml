var nodes = instance_number(obj_plantNode);

if (!ready and nodes > 0) {
	
	ready = true;
	
	var lvl = 1;
	
	with (obj_plantBoss) {
	
		lvl = level;
	
	}
	
	baseChange = 2 + min(lvl, 20) * 0.03 + max(0, lvl - 20) * 0.01;
	
}

if (!ready) exit;

if (changeTick > 0) {
	
	changeTick --;
	
} else {

	changeTick = changeTime;
	
	if (nodes == 0) {
		
	    change = 6;
		
	} else {
		
		if (nodes == 1) change = 2.5;
		if (nodes == 2) change = 1;
		
		if (nodes >= 3) {
		
			change = -(baseChange + (nodes - 3) * 0.5);
		
		}
		
	}
	
	ox += change;
	
	if (ox <= 0 and instance_exists(player)) {

		var amount = ceil(player.maxHp * 0.033);
	
		player.hp -= amount;
	
	}

}

if (ox > maxOx) ox = maxOx;
if (ox < 0) ox = 0;