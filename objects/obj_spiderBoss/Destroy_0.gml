// Inherit the parent event
event_inherited();

scr_char_standardDrops(self, obj_res_metals, obj_res_chip, 1);

with (obj_trapDoorControllerRobots) {

	active = false;
	
}

with(obj_trapDoor) {

	spawnAmount = 0;
	spawnTimer = 600;
	
	state = "closing";
	
}