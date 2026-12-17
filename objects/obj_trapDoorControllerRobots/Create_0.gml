doors = [];
doorIndex = 0;

var lvl = 10;

if (instance_exists(global.runController)) lvl = global.runController.runLevel;

maxEnemies = min(28, 10 + floor(lvl * 0.45));
spawnTime = max(99, 360 - round(lvl * 2.6));
	
spawnTimer = 0;
	
spawnMin = 3 + min(4, floor(lvl * 0.1));
spawnMax = 5 + min(4, floor((lvl + 5) * 0.1));
	
char2Chance = min(25, 15 + lvl * 0.5);
char3Chance = min(35, 5 + lvl * 0.5);

active = false;

replaceChars = true;

getDoors = true;