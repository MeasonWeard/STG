event_inherited();

boss = true;

name = undefined;
tags = ["bio", "boss"];
bloodCol = c_red;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

gun1 = new gun_bigAlienSpit(1, 1);
gun1.range += 460;
scr_weapons_collectWeapon(self, gun1, true);

mw = new melee_alienSlap(1, 1);
scr_weapons_collectWeapon(self, mw, false);

sprites = {

	up: spr_mutantBossPhase2,
	down: spr_mutantBossPhase2,
	left: spr_mutantBossPhase2,
	right: spr_mutantBossPhase2,
	death: spr_mutantBossPhase2,
	spawn: spr_mutantBossPhase2
	
}

//stats
baseStats.maxHp = 1200;

baseStats.kinRes = 5;
baseStats.fireRes = 5;
baseStats.chemRes = 5;
baseStats.radRes = 5;

baseStats.spd += 1.5;
baseStats.da += 15;

baseStats.hpRegen += 2;

baseStats.kinDam += 3;
baseStats.chemDam += 4;

baseStats.chemDamPerc += 20;
baseStats.kinDamPerc += 20;

baseStats.spd -= 0.5; 

levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 11;
	
	if (level mod 10 == 0) {
		
		baseStats.kinDam += 1;
		baseStats.chemDam += 2;
		
	}
	
	if (level mod 2 == 0) {
	
		baseStats.projRes += 1;
		baseStats.meleeRes += 1;
	
	}
	
	if (level mod 4 == 0) {
	
		baseStats.oa ++;
		baseStats.da ++;
	
	}
	
	if (level mod 5 == 0) {
	
		baseStats.kinRes += 1;
		baseStats.chemRes += 1;
		baseStats.fireRes += 1;
		baseStats.elecRes += 1;
		baseStats.radRes += 1;
	
	}

	baseStats.chemDamPerc += 12;
	baseStats.kinDamPerc += 12;
	
	baseStats.radResPerc += 4;
	
	baseStats.oa ++;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.1;
	
}

standardAI = false;

chooseDestTimer = 0;
destX = 0;
destY = 0;

minData = 1024;
maxData = 1280;

lootChance = 100;
lootAmount = 4;
lootMaxRarity = 6;
lootImproveChance = 45;