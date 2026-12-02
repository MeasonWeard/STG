//active
if (active) {
	
	if (spawnTimer > 0) {
	
		spawnTimer --;
	
	} else {
		
		spawnTimer = spawnTime + irandom_range(-15, 15);
		
		var enemies = instance_number(obj_enemy) - instance_number(obj_mutantBossPhase2) - instance_number(obj_mutantBossPhase3);
		
		var average = (spawnMin + spawnMax) * 0.5;
		
		if (enemies < maxEnemies - average) {
		
			var door = doors[doorIndex];
			
			door.spawnMin = spawnMin;
			door.spawnMax = spawnMax;

			door.celiaChance = celiaChance;
			door.fourGunsChance = fourGunsChance;
			
			door.spawn();
			
			doorIndex ++;
			
			if (doorIndex >= array_length(doors)) {
			
				doorIndex = 0;
				array_shuffle(doors);
				
			}
		
		}
		
	}
	
}