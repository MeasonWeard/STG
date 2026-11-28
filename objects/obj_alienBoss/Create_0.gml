event_inherited();

boss = true;

name = "Alien";
tags = ["bio"];
bloodCol = c_purple;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

gun1 = new gun_bigAlienSpit(1, 1);
scr_weapons_collectWeapon(self, gun1, true);

mw = new melee_alienSlap(1, 1);
scr_weapons_collectWeapon(self, mw, false);


sprites = {

	up: spr_alienBoss,
	down: spr_alienBoss,
	left: spr_alienBoss,
	right: spr_alienBoss,
	death: spr_alienBoss,
	spawn: spr_alienBoss
	
}

//stats
baseStats.maxHp = 4000;
baseStats.radRes = 10;
baseStats.da += 5;
baseStats.hpRegen += 1;

baseStats.kinDam += 2;
baseStats.chemDam += 3;

baseStats.chemDamPerc += 20;
baseStats.kinDamPerc += 20;


levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 10;
	
	if (level mod 10 == 0) {
			baseStats.kinDam += 1;
			baseStats.chemDam += 2;
	}

	baseStats.chemDamPerc += 10;
	baseStats.kinDamPerc += 10;
	baseStats.radResPerc += 4;
	
	baseStats.oa ++;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.1;
	
	newEggsTime = max(400, newEggsTime - 15);
	maxEnemies = min(32, maxEnemies + 1);
	extraEggChance = max(40, extraEggChance + 1);
	
}

eggs = 0;
eggTimer = 20;
eggTime = 20;
extraEggChance = 5;
eggsPerCycle = 3;
newEggsTimer = 300;
newEggsTime = 900;
maxEnemies = 12;

standardAI = false;

chooseDestTimer = 0;
destX = 0;
destY = 0;