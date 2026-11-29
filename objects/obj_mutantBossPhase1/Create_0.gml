event_inherited();

boss = true;

name = undefined;
tags = ["bio", "boss"];
bloodCol = c_red;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

gun1 = new gun_bigMutantPulseGun(1, 1);
gun1.range += 60;
gun1.clipSize += 2;
scr_weapons_collectWeapon(self, gun1, true);

sprites = {

	up: spr_mutantBossPhase1,
	down: spr_mutantBossPhase1,
	left: spr_mutantBossPhase1,
	right: spr_mutantBossPhase1,
	death: spr_mutantBossPhase1,
	spawn: spr_mutantBossPhase1
	
}

//bees!

targetMinDist = 120;
targetMaxDist = 240;
targetReaquireDist = 320;

gunDist = 80;

//stats

baseStats.maxHp = 1200;

baseStats.kinRes = 5;
baseStats.fireRes = 5;
baseStats.chemRes = 5;
baseStats.radRes = 5;
baseStats.elecRes = 1;

baseStats.projRes += 1;
baseStats.meleeRes += 1;

baseStats.spd += 1.8;

baseStats.da += 25;
baseStats.oa += 35;

baseStats.kinDam += 4;

levelUpFunc = function() {

	if (level > 2) baseStats.maxHpPerc += 12;
	
	if (level mod 5 == 0) {
		
		baseStats.kinDam += 1;
		
	}
	
	if (level mod 2 == 0) {
	
		baseStats.projRes ++;
		baseStats.meleeRes ++;
		
		baseStats.kinResPerc ++;
		baseStats.chemResPerc ++;
		baseStats.fireResPerc ++;
		baseStats.radResPerc ++;
	
	}
	
	if (level mod 4 == 0) {
	
		baseStats.oa += 4;
		baseStats.da += 2;
	
	}
	
	if (level mod 5 == 0) {
	
		baseStats.kinRes += 1;
		baseStats.chemRes += 1;
		baseStats.fireRes += 1;
		baseStats.radRes += 1;
		baseStats.elecRes += 1;
	
	}
	
	baseStats.kinDamPerc += 12;
	
	baseStats.oa ++;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.15;

}

standardAI = false;

chooseDestTimer = 0;
destX = 0;
destY = 0;

//minData = 1024;
//maxData = 1280;

//lootChance = 100;
//lootAmount = 4;
//lootMaxRarity = 6;
//lootImproveChance = 45;