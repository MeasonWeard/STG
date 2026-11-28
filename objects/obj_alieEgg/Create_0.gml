event_inherited();

name = "Alien Egg";
tags = ["bio"];
bloodCol = c_purple;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

//gun1 = new gun_alienSpit(1, 1);
//scr_weapons_collectWeapon(self, gun1, true);

sprites = {

	up: spr_alienEgg,
	down: spr_alienEgg,
	left: spr_alienEgg,
	right: spr_alienEgg,
	death: spr_alienEgg,
	spawn: spr_alienEgg
	
}

//stats
baseStats.maxHp = 600;
baseStats.radRes = 5;
baseStats.hpRegen = 90;

levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 10;
	
	if (level mod 10 == 0) {
			baseStats.kinDam += 1;
			baseStats.chemDam += 2;
	}
	
	baseStats.hpRegen += 2;

	baseStats.chemDamPerc += 10;
	baseStats.kinDamPerc += 10;
	
	baseStats.oa ++;
	baseStats.da ++;
	
}

standardAI = false;
image_speed = 0;
pickSpawn = true;
spawn = undefined;
dropOnDestroy = false;

hatchTimer = 600 + irandom_range(-30, 30);