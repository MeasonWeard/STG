var nodes = instance_number(obj_plantNode);

if (nodes > 0) ready = true;

if (supplyTick > 0) {
	
	supplyTick --;
	
} else {

	supplyTick = supplyTime;
	
	var gain = supply;

	if (nodes == 0) {
	    gain = 4;
	} else {
	    gain += max(0, 5 - nodes) * 0.1;
	}
	
	ox += gain;
	
	if (ox <= 0 and instance_exists(player)) {

		var amount = player.maxHp * 0.05;
	
		player.hp -= amount;
	
	}

}

if (ox > maxOx) ox = maxOx;