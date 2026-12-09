// Inherit the parent event
event_inherited();

if (setupSpawns) {

	setupSpawns = false;
	
    spawnWaitTime = 960 - level * 3;

    spawnMin = 4 + floor(min(level, 40) * 0.12 + max(0, level - 40) * 0.06);
    spawnMax = 6 + floor(min(level, 40) * 0.15 + max(0, level - 40) * 0.075);
	
	minNodes = 2;
	
	if (level >= 10) minNodes = 3;
	if (level >= 15) minNodes = 4;
	if (level >= 25) minNodes = 5;
	if (level >= 35) minNodes = 6;
	
	//plants
	if (level >= 8) maxPlants += 2;
	if (level >= 17) maxPlants += 2;
	if (level >= 25) maxPlants += 2;
	if (level >= 31) maxPlants += 1;
	if (level >= 36) maxPlants += 1;
	
	plantSpawnTime = max(60, 212 - (level div 2) - (level div 5));
	plantSpawnTick = plantSpawnTime;
	
	treeChance = min(20, 8 + level * 0.28);
	
}