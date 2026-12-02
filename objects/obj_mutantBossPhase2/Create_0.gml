event_inherited();

dropOnDestroy = false;
player = global.player;

with (obj_trapDoorController) {

	//var lvl = global.runController.runLevel;

	active = true;
	
	//maxEnemies = min(36, 12 + floor(lvl * 0.5));
	//spawnTime = max(90, 300 - lvl * 3);
	
	//spawnTimer = irandom_range(0, spawnTime);
	
	//spawnMin = 2 + min(4, floor(lvl * 0.1));
	//spawnMax = 4 + min(4, floor((lvl + 5) * 0.1));
	
	//celiaChance = min(35, 15 + lvl * 0.5);
	//fourGunsChance = min(25, 5 + lvl * 0.5);
	
}

charName = "Big Boi";
tags = ["bio", "boss"];
bloodCol = c_red;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

w1 = new melee_mutantBoss(1, 1);
scr_weapons_collectWeapon(self, w1, true);

sprites = {

	up: spr_mutantBossPhase2,
	down: spr_mutantBossPhase2,
	left: spr_mutantBossPhase2,
	right: spr_mutantBossPhase2,
	death: spr_mutantBossPhase2,
	spawn: spr_mutantBossPhase2
	
}

///bees!

targetMinDist = 120;
targetMaxDist = 240;
targetReaquireDist = 320;

gunDist = 70;

meleeRange += 40;

//stats

baseStats.maxHp = 4600;

baseStats.kinRes = 5;
baseStats.fireRes = 5;
baseStats.chemRes = 5;
baseStats.radRes = 5;
baseStats.elecRes = 1;

baseStats.projRes += 1;
baseStats.meleeRes += 1;

baseStats.spd += 1.6;

baseStats.da += 15;
baseStats.oa += 40;

levelUpFunc = function() {

	if (level >= 2) baseStats.maxHpPerc += 12;
	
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
		
		baseStats.da ++;
		
		baseStats.meleeAttackSpeed += 1;
		baseStats.meleeRechargeSpeed += 1;
		baseStats.meleeDamPerc += 1;
	
	}
	
	if (level mod 5 == 0) {
	
		baseStats.kinRes += 1;
		baseStats.chemRes += 1;
		baseStats.fireRes += 1;
		baseStats.radRes += 1;
		baseStats.elecRes += 1;
		
		baseStats.meleeRechargeSpeed += 1;
		baseStats.meleeDamPerc += 1;
	
	}
	
	if (level <= 50) {
		
		baseStats.meleeAttackSpeed += 0.45;
		baseStats.meleeRechargeSpeed += 0.15;
		
	} else {
		
		baseStats.meleeAttackSpeed += 0.22;
		baseStats.meleeRechargeSpeed += 0.1;
		
	}
	
	baseStats.kinDamPerc += 12;

	baseStats.oa += 2;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.15;
	
	baseStats.spd += 0.012;

}

standardAI = false;

chooseDestTimer = 60;
destX = x;
destY = y;

rushCool = 198 + irandom_range(-12, 12);
rush = 0;

setupRushSpeeds = true;
normalSpeed = baseStats.spd;
rushSpeed = normalSpeed * 2;