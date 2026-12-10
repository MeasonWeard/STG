event_inherited();

scr_char_standardDrops(self, obj_res_bio, obj_res_mutantOrgan, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_mutantOrgan, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_mutantOrgan, 2);

var uniques = [];
array_push(uniques, scr_genUnique_mouse);
array_push(uniques, scr_genUnique_drGreenCoat);
array_push(uniques, scr_genUnique_styroLaser);
array_push(uniques, scr_genUnique_shieldedShotgun);
array_push(uniques, scr_genUnique_rainbowCoat);
array_push(uniques, scr_genUnique_chungGun);

scr_char_dropUnique(uniques, level);

with(obj_trapDoorControllerMutants) {

	active = false;
	
}

with(obj_trapDoor) {

	spawnAmount = 0;
	spawnTimer = 600;
	
	state = "closing";
	
}