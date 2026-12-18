if (life < 1 or (flashAlpha <= 0 and jitterAlpha <= 0)) instance_destroy();

life--;

if (doDamage) {

	doDamage = false;
	
	var dec = 1 + mechBonus * 0.01;
	
	var nearby = scr_hash_getNearby(global.stageController.charHash, x, y);
	var nearbyLen = array_length(nearby);
	
	for (var i = 0; i < nearbyLen; i++) {

		var char = nearby[i];
	
		if (!instance_exists(char)) continue;
		if (char.faction == owner.faction) continue;
		
		var nearestX = clamp(x, char.colLeft, char.colRight);
		var nearestY = clamp(y, char.colTop, char.colBottom);

		var dist = point_distance(x, y, nearestX, nearestY);

		if (dist > radius) continue;
		
		if (!scr_physics_hasLineOfSight(owner.x, owner.y, nearestX, nearestY)) continue;

		var isMech = scr_char_hasTag(char, "mech");
			
		var dam = isMech? scr_stats_multiplyDamageProfile(damage, dec) : damage;
			
		scr_char_damage(char, dam, undefined, false);
			
		if (scr_random_chance(irradiateChance)) scr_effects_applyIrradiated(char, irradiateDamage);

	}
	
}