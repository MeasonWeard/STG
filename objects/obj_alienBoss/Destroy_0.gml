event_inherited();

scr_char_standardDrops(self, obj_res_bio, obj_res_alienOrgan, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_alienOrgan, 2);
scr_char_standardDrops(self, obj_res_bio, obj_res_alienOrgan, 2);

var uniques = [];
array_push(uniques, scr_genUnique_bigBulletMod);
array_push(uniques, scr_genUnique_drCurieTie);
array_push(uniques, scr_genUnique_drKhaliliTie);
array_push(uniques, scr_genUnique_falloutGun);
array_push(uniques, scr_genUnique_keyboard);
array_push(uniques, scr_genUnique_mechanistCoat);

scr_char_dropUnique(uniques, level);