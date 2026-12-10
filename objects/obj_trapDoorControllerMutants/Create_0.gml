doors = [];
doorIndex = 0;

var lvl = 10;

if (instance_exists(global.runController)) lvl = global.runController.runLevel;

maxEnemies = min(36, 12 + floor(lvl * 0.5));
spawnTime = max(90, 315 - lvl * 3);
	
spawnTimer = irandom_range(0, spawnTime);
	
spawnMin = 2 + min(4, floor(lvl * 0.1));
spawnMax = 4 + min(4, floor((lvl + 5) * 0.1));
	
char2Chance = min(35, 15 + lvl * 0.5);
char3Chance = min(25, 5 + lvl * 0.5);

active = false;

getDoors = true;