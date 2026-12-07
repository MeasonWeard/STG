// Inherit the parent event
event_inherited();

if (setupSpawns) {

	setupSpawns = false;
	
    spawnWaitTime = 900 - level * 3;

    spawnMin = 4 + floor(min(level, 40) * 0.12 + max(0, level - 40) * 0.06);
    spawnMax = 6 + floor(min(level, 40) * 0.15 + max(0, level - 40) * 0.075);
	
	minNodes = 0;
	if (level >= 10) minNodes = 1;
	if (level >= 15) minNodes = 2;
	if (level >= 25) minNodes = 3;
	if (level >= 35) minNodes = 5;
	
}