// Inherit the parent event
event_inherited();

charName = "Fat Cop";
tags = ["mech", "boss"];
bulletHitSounds = global.data.soundProfiles.bulletHitMetalHigh;

boss = true;

if (instance_number(obj_trapDoorControllerRobots) == 0) instance_create_layer(x, y, "Instances", obj_trapDoorControllerRobots);

sprites = {

	up: spr_spiderBoss,
	down: spr_spiderBoss,
	left: spr_spiderBoss,
	right: spr_spiderBoss,
	death: spr_bigSpiderDeath,
	spawn: spr_spiderBoss
	
}

deathSounds = [snd_bigSpiderDeath];

gun1 = new gun_spiderBoss(1, 1);
scr_weapons_collectWeapon(self, gun1, true);

gunYoffset = -32;

//stats
baseStats.maxHp = 7000;
baseStats.spd = 5;
baseStats.maxShield = 6;
baseStats.shieldRegenDelay -= 0.32;
baseStats.shieldRegen += 1.26;
baseStats.maxEnergy = 400;
baseStats.energyRegen += 2;

baseStats.kinRes = 15;
baseStats.chemRes = 12;
baseStats.fireRes = 10;
baseStats.elecRes = -5;
baseStats.radRes = 12;

baseStats.da += 15;
baseStats.oa += 15;

levelUpFunc = function() {

	if (level > 1) {
		
		baseStats.maxHpPerc += 12;
		baseStats.maxEnergyPerc += 12;
		baseStats.energyRegenPerc += 10;
		
	}
	

	if (level mod 3 == 0) {
	
		baseStats.da ++;
		
		baseStats.maxShield ++;
		baseStats.shieldRegen += level <= 24 ? 0.12 : 0.08;
		baseStats.shieldRegenDelay -= level <= 15 ? 0.02 : 0.01;
	
	}
	
	if (level mod 4 == 0) {
	
		baseStats.oa ++;
	
	}
	
	if (level mod 5 == 0) {
		
			baseStats.kinRes += 2;
			baseStats.chemRes ++;
			baseStats.fireRes ++;
			baseStats.elecRes ++;
			baseStats.radRes ++;
			
			baseStats.energyRegen += level <= 30 ? 0.1 : 0.05;
			
	}
	
	if (level mod 6 == 0) {
		
		scr_skills_increaseLevel(skills.skill1);
		scr_skills_increaseLevel(skills.skill2);

	}
	
	
	if (level mod 10 == 0) {
			baseStats.kinDam ++;
			baseStats.radDam ++;
			baseStats.elecDam ++;
			baseStats.da ++;
	}
	
	baseStats.kinDamPerc += 10;
	baseStats.elecDamPerc += 9;
	baseStats.radDamPerc += 9;
	
	baseStats.oa ++;
	baseStats.da ++;
	
}

//skills
skillCheckIndex = scr_timeSlicing_assignTurnIndex("skillCheck");

skills.skill1 = new skill_antimatterBlast();
skills.skill1.level = 4;

skills.skill2 = new skill_teleport();
skills.skill2.level = 3;

//teleport
var pad = 316;

teleportLocations = [
    {xx: room_width * 0.5, yy: room_height * 0.5},
    {xx: pad, yy: pad},
    {xx: room_width - pad, yy: pad},
    {xx: pad, yy: room_height - pad},
    {xx: room_width - pad, yy: room_height - pad}
];

setupTeleport = true;
lastTeleportLocation = teleportLocations[0];
teleportThreshold = baseStats.maxHp;
teleportChunk = 0;
teleportedWithHp = 0;

auraFarmingTime = 1200;
auraFarmingTick = 0;
auraShieldRegenTime = 12;
auraShieldRegenTick = 0;
auraEffect = noone;

teleportEnemies = false;
teleportEnemies2 = false;
teleportEnemies2Tick = 0;

extraSkillsSetup = true;

electricBallChargeRate = 0.003;
electricBallsMax = 2;
electricBallCharges = 0;
electricBallDamage = undefined;
electricBallRadius = 112;

mines = 16;
maxMines = 24;
mineDamage = undefined;


//rewards
minData = 2432;
maxData = 2592;

lootChance = 6;
lootImproveChance = 20;
lootAmount = 2;