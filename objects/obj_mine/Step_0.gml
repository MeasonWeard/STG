event_inherited();

if (delay > 0) {

	delay --;
	exit;
	
}

if (!triggered and charCheck > 0) {

	charCheck --;
	
} else {

	charCheckTick = 16;
	var found = false;
	
	for (var k = 0; k < 9; k++) {
	
		if (found) break;
	
		var key = charHashKeys[k];
	
		if (!variable_struct_exists(charHash, key)) continue;
	
		var nearby = charHash[$ key];
		var len = array_length(nearby);
	
		for (var i = 0; i < len; i++) {
	
			var char = nearby[i];
		
			if (!instance_exists(char)) continue;
			
			if (char.faction == faction) continue;
		
			var dist = point_distance(x, y, char.x, char.y);
			
			if (dist <= charDist) {
			
				scr_audio_playSoundAt(snd_armThermite, x, y);
				triggered = true;
				found = true;
				image_speed = 1;
				break;
			
			}
	
		}
		
	}
	
}

if (triggered) {

	if (expDelay > 0) {
	
		expDelay --;
	
	} else {
		
		detonate();
		
	}
	
}