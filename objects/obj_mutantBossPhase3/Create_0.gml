event_inherited();

dropOnDestroy = false;

//image_xscale = 2;
//image_yscale = 2;

charName = "Him";
tags = ["bio", "boss"];
bloodCol = c_red;

boss = true;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

w1 = new melee_mutantBoss(1, 1);
w1.maxCharges += 2;
w1.size *= 1.35;
scr_weapons_collectWeapon(self, w1, true);

sprites = {

	up: spr_mutantBossPhase3,
	down: spr_mutantBossPhase3,
	left: spr_mutantBossPhase3,
	right: spr_mutantBossPhase3,
	death: spr_mutantBossPhase3,
	spawn: spr_mutantBossPhase3
	
}

///bees!
with (obj_trapDoorControllerMutants) {

	fourGunsChance += 10;
	spawnTime -= 15;
	
}

targetMinDist = 120;
targetMaxDist = 240;
targetReaquireDist = 320;

gunDist = 240;

meleeRange += 200;

//stats

baseStats.maxHp = 7200;
baseStats.maxEnergy = 120;

baseStats.kinRes = 5;
baseStats.fireRes = 5;
baseStats.chemRes = 5;
baseStats.radRes = 5;
baseStats.elecRes = 1;

baseStats.projRes += 1;

baseStats.spd += 1.3;

baseStats.da += 15;
baseStats.oa += 35;

baseStats.meleeDamPerc = 15;

levelUpFunc = function() {

	if (level >= 2) {
		
		baseStats.maxHpPerc += 12;
		baseStats.maxEnergyPerc += 5;
		
	}
	
	if (level mod 10 == 0) {
		
		baseStats.kinDam += 1;
		
	}
	
	if (level mod 2 == 0) {
	
		baseStats.projRes ++;
		
		baseStats.kinResPerc ++;
		baseStats.chemResPerc ++;
		baseStats.fireResPerc ++;
		baseStats.radResPerc ++;
		
		baseStats.oa ++;
		
		baseStats.meleeAttackSpeed += 1;
		baseStats.meleeRechargeSpeed += 1;
		baseStats.meleeDamPerc += 1;
		
		baseStats.energyRegen += 0.15;
	
	}
	
	if (level mod 3 == 0) {
	
		baseStats.meleeRes ++;
	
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
		
		baseStats.meleeAttackSpeed += 1;
		baseStats.meleeRechargeSpeed += 0.25;
		
	} else {
		
		baseStats.meleeAttackSpeed += 0.5;
		baseStats.meleeRechargeSpeed += 0.1;
		
	}
	
	baseStats.kinDamPerc += 12;
	baseStats.elecDamPerc += 12;

	baseStats.oa += 2;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.15;
	
	baseStats.spd += 0.01;

}

standardAI = false;

chooseDestTimer = 60;
destX = x;
destY = y;

rushCool = 300 + irandom_range(-30, 30);
rush = 0;

setupRushSpeeds = true;
normalSpeed = baseStats.spd;
rushSpeed = normalSpeed * 2.2;

//skills
skills.skill1 = new skill_EMP();
skills.skill1.level = 5;

skillCheckIndex = scr_timeSlicing_assignTurnIndex("skillCheck");

warning = instance_create_layer(x, y, "Instances", obj_warning);

warning.owner = self;
warning.radius = 150;
warning.timerMax = 46;
warning.useAim = false;

//rewards

minData = 1920;
maxData = 2080;

lootChance = 100;
lootAmount = 5;
lootMaxRarity = 6;
lootImproveChance = 52;