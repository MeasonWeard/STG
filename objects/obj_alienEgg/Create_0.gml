event_inherited();

charName = "Alien Egg";
tags = ["bio"];
bloodCol = #197B30;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

deathSounds = [snd_hatch];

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

baseStats.hpRegen = 80;

baseStats.projRes = 10;
baseStats.meleeRes = 10;

baseStats.kinRes = 5;
baseStats.chemRes = 5;
baseStats.fireRes = 5;
baseStats.elecRes = 5;
baseStats.radRes = 10;

levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 10;
	
	if (level mod 10 == 0) {
		
		baseStats.kinDam += 1;
		baseStats.chemDam += 2;
					
	}
	
	if (level mod 5 == 0) {
				
		baseStats.projRes += 1;
		baseStats.meleeRes += 1;
		
		baseStats.kinRes += 1;
		baseStats.chemRes += 1;
		baseStats.fireRes += 1;
		baseStats.elecRes += 1;
		baseStats.radRes += 1;
			
	}
	
	baseStats.hpRegen += 2;

	baseStats.chemDamPerc += 10;
	baseStats.kinDamPerc += 10;
	
	baseStats.oa ++;
	baseStats.da ++;
	
	bigAlienChance += 0.5;
	
	if (bigAlienChance > 33) bigAlienChance = 33;

	
}

standardAI = false;
image_speed = 0;
pickSpawn = true;
spawn = undefined;
dropOnDestroy = false;

bigAlienChance = 8;

hatchTimer = 600 + irandom_range(-30, 30);