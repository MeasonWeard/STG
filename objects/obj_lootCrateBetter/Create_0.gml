event_inherited();

projCanHit = false;
meleeCanHit = false;

hp = 100;

var runLevel = 1;

if (instance_exists(rc)) runLevel = rc.runLevel;

var polyChance = 8 + runLevel * 1.75;

scr_env_addDrop(self, obj_res_metals, 88, 6);
scr_env_addDrop(self, obj_res_bio, 88, 6);
scr_env_addDrop(self, obj_res_polymers, polyChance, 6);
scr_env_addDrop(self, obj_res_metals, 44, 10);
scr_env_addDrop(self, obj_res_bio, 44, 10);
scr_env_addDrop(self, obj_res_polymers, polyChance * 0.5, 10);

var lvlMod = 1 + runLevel * 0.05;
var chance = 0.75 * lvlMod;
scr_env_addDrop(self, obj_res_alienOrgan, chance, 1);
scr_env_addDrop(self, obj_res_mutantOrgan, chance, 1);
scr_env_addDrop(self, obj_res_pollen, chance, 1);
scr_env_addDrop(self, obj_res_chip, chance, 1);

var fissChance = 4 + runLevel * 0.75;
var fissVal = scr_random_chance(fissChance * 0.25) ? 3 : 2;
scr_env_addDrop(self, obj_res_fissiles, fissChance, fissVal);

scr_env_addDrop(self, obj_lootOrb, 100, 2);
scr_env_addDrop(self, obj_lootOrb, 65, 1);
scr_env_addDrop(self, obj_lootOrb, 20, 1);
scr_env_addDrop(self, obj_lootOrb, 10, 1);

spawnChance = 50;

lootMaxRarity = 5;
lootImproveChance = 55;

createArrow = true;