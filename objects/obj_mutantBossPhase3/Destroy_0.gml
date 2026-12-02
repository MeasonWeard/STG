event_inherited();

scr_char_standardDrops(self, obj_res_bio, obj_res_alienOrgan, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_alienOrgan, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_alienOrgan, 2);

var uniques = [];
array_push(uniques, scr_genUnique_bigBulletMod);
array_push(uniques, scr_genUnique_drCurieTie);
array_push(uniques, scr_genUnique_drKhaliliTie);
array_push(uniques, scr_genUnique_falloutGun);

scr_loot_dropUniqueFromList(uniques);

with(obj_trapDoorController) {

	active = false;
	
}

with(obj_trapDoor) {

	spawnAmount = 0;
	spawnTimer = 600;
	
	state = "closing";
	
}