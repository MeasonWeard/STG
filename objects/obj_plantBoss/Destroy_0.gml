event_inherited();

scr_char_standardDrops(self, obj_res_bio, obj_res_pollen, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_pollen, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_pollen, 2);

var uniques = [];
array_push(uniques, scr_genUnique_botanistTie);
array_push(uniques, scr_genUnique_botanistCoat);
array_push(uniques, scr_genUnique_clippers);
array_push(uniques, scr_genUnique_chungTie);

scr_char_dropUnique(uniques, level);

with(obj_trapDoorControllerMutants) {

	active = false;
	
}

with(obj_trapDoor) {

	spawnAmount = 0;
	spawnTimer = 600;
	
	state = "closing";
	
}