event_inherited();

image_speed = 0;

spawnMin = 2;
spawnMax = 4;
spawnAmount = 0;

state = "closed";

char1 = obj_bertha;
char2 = obj_celia;
char3 = obj_fourGuns;

char2Chance = 15;
char3Chance = 5;

spawn = function() {

	spawnAmount = irandom_range(spawnMin, spawnMax);
	state = "opening";
	
}