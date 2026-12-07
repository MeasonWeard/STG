event_inherited();

global.o2metre = instance_create_layer(0, 0, "Instances", obj_oxMetre);

charName = "Him";
tags = ["bio", "boss"];
bloodCol = #C3D9B6;

boss = true;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

hunger = 1.4 + min(level, 15) * 0.08 + max(0, level - 15) * 0.4;

w1 = new gun_plantBoss(1, 1);
scr_weapons_collectWeapon(self, w1, true);

w2 = new melee_plantBoss(1, 1);
scr_weapons_collectWeapon(self, w2, false);

sprites = {

	up: spr_plantBoss,
	down: spr_plantBoss,
	left: spr_plantBoss,
	right: spr_plantBoss,
	death: spr_plantBoss,
	spawn: spr_plantBoss
	
}

targetMinDist = 120;
targetMaxDist = 240;
targetReaquireDist = 320;

gunDist = 120;

meleeRange += 200;

//stats

baseStats.maxHp = 12000;
baseStats.hpRegen = 9;
baseStats.maxEnergy = 200;

baseStats.fireRes = -6;
baseStats.kinRes = 8;
baseStats.chemRes = 8;
baseStats.elecRes = 14;
baseStats.radRes = 6;

baseStats.projRes = 4;
baseStats.meleeRes = 4;

baseStats.da = 0;
baseStats.oa = 15;

levelUpFunc = function() {

	if (level >= 2) {
		
		baseStats.maxHpPerc += 12;
		baseStats.maxEnergyPerc += 5;
		
	}
	
	if (level mod 10 == 0) {
		
		baseStats.kinDam += 1;
		baseStats.chemDam += 1;
		
	}
	
	if (level mod 2 == 0) {
	
		baseStats.projRes ++;
		
		baseStats.kinResPerc ++;
		baseStats.chemResPerc ++;
		baseStats.elecResPerc ++;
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
	baseStats.chemDamPerc += 12;

	baseStats.oa += 2;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.45;

}

standardAI = false;


//skills
skills.skill1 = new skill_acidFlasks();
skills.skill1.level = 5;
skills.skill1.spr = spr_alienAcid;

skillCheckIndex = scr_timeSlicing_assignTurnIndex("skillCheck");

//warning = instance_create_layer(x, y, "Instances", obj_warning);

//warning.owner = self;
//warning.radius = 150;
//warning.timerMax = 46;
//warning.useAim = false;

//rewards

minData = 1920;
maxData = 2080;

lootChance = 100;
lootAmount = 5;
lootMaxRarity = 6;
lootImproveChance = 52;

//spawns
setupSpawns = true;

spawnRad = 200;

spawnWaitTime = 1600;
spawnTickTime = 30;

spawnTick = spawnTickTime;
spawnWait = spawnWaitTime;

spawnAmount = 0;
spawnMin = 4;
spawnMax = 6;
spawns = 0;

minNodes = 0;

var spawnPad = 250;

sp1 = {
    xx: spawnPad,
    yy: spawnPad
};

sp2 = {
    xx: room_width - spawnPad,
    yy: spawnPad
};

sp3 = {
    xx: spawnPad,
    yy: room_height - spawnPad
};

sp4 = {
    xx: room_width - spawnPad,
    yy: room_height - spawnPad
};

spawnPoints = [sp1, sp2, sp3, sp4];
