event_inherited();

image_speed = 0;

active = false;

spawnTime = 300;
spawnTimer = irandom_range(0, 300);
spawnMin = 2;
spawnMax = 4;
maxEnemies = 12;

state = "closes";

spawnAmount = 0;

celiaChance = 15;
fourGunsChance = 5;

spawn = function() {

	spawnAmount = irandom_range(spawnMin, spawnMax);
	state = "opening";
	
}
