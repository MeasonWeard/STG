// Inherit the parent event
event_inherited();

charName = "Fat Cop";
tags = ["mech", "boss"];
bulletHitSounds = global.data.soundProfiles.bulletHitMetalHigh;

boss = true;

if (instance_number(obj_trapDoorControllerRobots) == 0) instance_create_layer(x, y, "Instances", obj_trapDoorControllerRobots);

instance_create_layer(x, y, "Instances", obj_mineCuller);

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
baseStats.maxHp = 5800;
baseStats.spd = 6;
baseStats.maxShield = 6;
baseStats.shieldRegenDelay -= 0.38;
baseStats.shieldRegen += 1.26;
baseStats.maxEnergy = 420;
baseStats.energyRegen += 2.6;

baseStats.kinRes = 15;
baseStats.chemRes = 12;
baseStats.fireRes = 10;
baseStats.elecRes = -5;
baseStats.radRes = 12;

baseStats.da += 56;
baseStats.oa += 15;

levelUpFunc = function() {

	if (level > 1) {
		
		baseStats.maxHpPerc += 12;
		baseStats.maxEnergyPerc += 12;
		baseStats.energyRegenPerc += 10;
		
	}
	
	if (level mod 2 == 0) {
	
		baseStats.da ++;
	
	}


	if (level mod 3 == 0) {
	
		baseStats.maxShield ++;
		baseStats.shieldRegen += level <= 24 ? 0.12 : 0.08;
		baseStats.shieldRegenDelay -= level <= 15 ? 0.02 : 0.01;
		
		baseStats.reloadSpeed ++;
		baseStats.gunFireRate ++;
	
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
var pad = 390;

var left = pad;
var right = room_width - pad;
var top = pad;
var bottom = room_height - pad;

var xGap = (right - left) / 3;
var yGap = (bottom - top) / 3;

teleportLocations = [

	//top
	{xx: left, yy: top},
	{xx: left + xGap, yy: top},
	{xx: left + xGap * 2, yy: top},
	{xx: right, yy: top},

	//right
	{xx: right, yy: top + yGap},
	{xx: right, yy: top + yGap * 2},

	//bottom
	{xx: right, yy: bottom},
	{xx: left + xGap * 2, yy: bottom},
	{xx: left + xGap, yy: bottom},
	{xx: left, yy: bottom},

	//left
	{xx: left, yy: top + yGap * 2},
	{xx: left, yy: top + yGap}
	
];

setupTeleport = true;
firstTrapDoorActivate = true;
lastTeleportLocation = teleportLocations[0];
teleportTick = 0;
teleportTime = 120;
teleports = 0;
maxTeleports = 8;
teleportThreshold = baseStats.maxHp;
teleportChunk = 0;
antimatterTick = 0;
antimatterTime = 8;
rechargeTick = 0;
rechargeTime = 60;
rechargeAmount = 4;

auraFarmingTime = 1200;
auraFarmingTick = 0;
auraShieldRegenTime = 12;
auraShieldRegenTick = 0;
auraEffect = noone;
startedFarmingWithHp = 0;

extraSkillsSetup = true;

electricBallChargeRate = 0.003;
electricBallsMax = 2;
electricBallCharges = 0;
electricBallDamage = undefined;
electricBallRadius = 112;

phase = "normal";

mines = 9;
maxMines = 18;
mineDamage = undefined;

chooseTeleportLocation = function() {

	var tries = 0;
	
	var loc = scr_randomElement(teleportLocations);
	
	var same = loc == lastTeleportLocation;
	
	while (same and tries < 60) {
		
		tries ++;
		
		loc = scr_randomElement(teleportLocations);
		
		if (loc != lastTeleportLocation) break;
	
	}
	
	lastTeleportLocation = loc;
	
	return loc;
	
}

teleport = function(loc) {

	var point = scr_randomPointInCircle(loc.xx, loc.yy, 32);
	
	var px = point.xx;
	var py = point.yy;
	
	var mir1 = instance_create_layer(x, y, "Instances", obj_teleportMirage);
	var mir2 = instance_create_layer(px, py, "Instances", obj_teleportMirage);
	
	mir1.image_index = image_index;
	mir2.image_index = image_index;
	
	mir1.sprite_index = spr_spiderBoss;
	mir2.sprite_index = spr_spiderBoss;
	
	scr_audio_playSoundAt(snd_teleport, x, y);
	scr_audio_playSoundAt(snd_teleport, px, py);
	
	scr_movement_teleport(self, px, py);
	
	xspd = 0;
	yspd = 0;
	
}

createMines = function() {

	var mc = instance_create_layer(x, y, "Instances", obj_mineCreator);
	mc.damage = mineDamage;
	mc.faction = faction;
	mc.mines = mines;
	mc.maxMines = maxMines;
	
}

antimatterBlast = function() {
	
	scr_ai_aimAtTarget(self, target, aimAngle, aimBias);
	
	skills.skill1.cooldown = 0;
	skills.skill1.castCooldown = 0;
	
	scr_char_castSkillAtDist(self, skills.skill1, 999999, true);
	
}

//rewards
minData = 2432;
maxData = 2592;

lootChance = 6;
lootImproveChance = 20;
lootAmount = 2;