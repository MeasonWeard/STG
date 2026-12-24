// Inherit the parent event
event_inherited();

scr_char_standardDrops(self, obj_res_metals, obj_res_chip, 2);
scr_char_standardDrops(self, obj_res_metals, obj_res_chip, 2);
scr_char_standardDrops(self, obj_res_metals, obj_res_chip, 2);

var uniques = [];
array_push(uniques, scr_genUnique_electronGun);
array_push(uniques, scr_genUnique_securityShield);
array_push(uniques, scr_genUnique_this);
array_push(uniques, scr_genUnique_that);
array_push(uniques, scr_genUnique_startrooperGun);

scr_char_dropUnique(uniques, level);

with (obj_trapDoorControllerRobots) {

	active = false;
	
}

with(obj_trapDoor) {

	spawnAmount = 0;
	spawnTimer = 600;
	
	state = "closing";
	
}