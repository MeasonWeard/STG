if (delay > 0) exit;

if (charCheck > 0) {

	charCheck --;
	
} else {

	charCheck = 15;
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
			
			if (dist <= radius) {
			
				found = true;
				
				scr_char_damage(char, damage, damageTypes.ability, true);

				break;
			
			}
	
		}
		
	}
	
}