event_inherited();
cursor = global.cursor;

name = "Player";
faction = "player";
damageDestructibles = true;
tags = ["bio"];

attackDelay = 12;
shootingCooldown = 12;
shootingTick = 0;

charData = global.gameData.playerData;

level = charData.level;
xp = charData.xp;
xpEarned = 0;
xpRequired = scr_progression_xpRequired(level);

audio_listener_position(x, y, 0);
audio_listener_orientation(0, 0, 1, 0, -1, 0);

gunCentred = false;
meleeRangeOffset = 16;

moveToSide = undefined;

setMaxCharges = true;

pullItemTick = 0;

getNearbyEnv = true;
teleport = false;

sprites = {

	left: spr_playerM_l,
	right: spr_playerM_r,
	up: spr_playerM_u,
	down: spr_playerM_d,
	spawn: spr_playerM_d,
	death: spr_playerM_death
	
}

hairColour = #141414;
skinColour = #70412D;

if (variable_struct_exists(charData, "hairColour")) {
	hairColour = charData.hairColour;
}

if (variable_struct_exists(charData, "skinColour")) {
	skinColour = charData.skinColour;
}

hairColourUniform = shader_get_uniform(shader_player, "hairColour");
skinColourUniform = shader_get_uniform(shader_player, "skinColour");
texelSizeUniform = shader_get_uniform(shader_player, "texelSize");
spriteUVUniform = shader_get_uniform(shader_player, "spriteUV");

//EQUIPMENT

gear = scr_data_loadEquippedGear();

var weaponsData = scr_data_loadEquippedWeapons();

//randomise();
//weaponsData.weapon1 = scr_genGuns_plasmaPulseRifle(10, 3);
//weaponsData.weapon2 = scr_genGuns_assassinatorAutoShotgun(15, 4);
//weaponsData.weapon2 = scr_genMelee_electricHammer(10, 3);

//weaponsData.weapon1 = scr_genUnique_falloutGun(50);

scr_weapons_collectWeapon(self, weaponsData.weapon1, true);
scr_weapons_collectWeapon(self, weaponsData.weapon2, false);

//randomise();
//var dev = scr_genUnique_bigBulletMod(13);
//gear.device1 = dev;
//dev = scr_genDevices_thermos(15, 5);
//dev.stats.meleeAttackSpeed = 200;
//gear.device2 = dev;
//var c = scr_genCoats_reflexCoat(12, 3);
//gear.coat = c;

//var hg = new headgearInst(1, 1);
//hg.stats.radDamPerc = 1000;
//gear.headgear = hg;

//gear.tie = scr_genUnique_drCurieTie(20);
//gear.coat = scr_genUnique_botanistCoat(13);

//STATS
baseStats.maxHp = 300;
baseStats.maxEnergy = 200;
baseStats.spd = 6;
baseStats.maxDashes = 2;
baseStats.hpRegen = 2;
baseStats.energyRegen = 5;

baseStats.maxStimPacks = 2;
baseStats.maxEnergyPacks = 1;

baseStats.maxShield = 0;

//baseStats.radDamPerc = 500;

//SKILLS
//skills.skill1 = new skill_chainLightning();
//skills.skill2 = new skill_antimatterBlast();

//skills.skill1.level = 3;
//skills.skill2.level = 3;