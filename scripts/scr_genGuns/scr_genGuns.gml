#region //HELPER FUNCTIONS
function scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes) {
	
	if (rarity < 1) {
		return gun;
	}
	
	var baseDamage = gun.baseDamage;
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	var baseDamType = scr_weapons_getHighestDamageType(gun).key;

	if (level == 1) {
		bonusDamage = choose(0, bonusDamage);
	}

	var newDamType = baseDamType;

	if (rarity > 1) {
		newDamType = scr_randomElement(damTypes);
	}

	scr_weapons_addDamageToTypesSpread(gun, bonusDamage, [baseDamType, newDamType]);
	//scr_weapons_addDamage(gun, newDamType, bonusDamage);
	
	return gun;
	
}

function scr_genGuns_applyGenericBonuses(gun, level, rarity, config, bonusChanceMod = 1) {

	if (rarity < 1) {
		return gun;
	}

	// Store original values before modifying anything
	var baseStats = {
		
		clipSize: gun.clipSize,
		fireRate: gun.fireRate,
		reloadTime: gun.reloadTime,
		recoil: gun.recoil,
		stability: gun.stability,
		minAimOff: gun.minAimOff,
		maxAimOff: gun.maxAimOff,
		range: gun.range,
		blastProjectiles: gun.blastProjectiles,
		blastSpread: gun.blastSpread,
		baseDamage: gun.baseDamage
		
	};

	var standardKeys = [];
	array_copy(standardKeys, 0, config.standardStats, 0, array_length(config.standardStats));

	var bonusKeys = [];
	array_copy(bonusKeys, 0, config.bonusStats, 0, array_length(config.bonusStats));

	repeat (rarity - 1) {

		var bonusChance = max(0, ((rarity - 2) * 5) * bonusChanceMod);
		var useBonusStat = rarity > 2 and array_length(bonusKeys) > 0 and scr_random_chance(bonusChance);

		if (useBonusStat) {

			var key = scr_randomElementRemove(bonusKeys);
			scr_genGuns_applyBonusStat(gun, key, level);

		} else {

			if (array_length(standardKeys) <= 0) continue;

			var key = scr_randomElementRemove(standardKeys);
			scr_genGuns_applyStandardStat(gun, key, level, baseStats);

		}

	}

	return gun;

}

function scr_genGuns_applyStandardStat(gun, key, level, baseStats) {

	var amount = 0;

	var low = 1;
	var high = 2;
	var range = {
					low: 1,
					high: 2
				}

	switch (key) {

		case "dam":
			//IMPORTANT currently uses base damage AFTER applying leveled damage
			var baseDamage = baseStats.baseDamage;
			var bonusInt = baseDamage * 0.15;
			var bonusMax = baseDamage;
			
			amount = ceil(scr_stats_rollSteppedBonus(bonusInt, baseDamage * 2, level));
			
			scr_weapons_addDamageToExisting(gun, amount);

		break;

		case "clipSize":

			range = scr_stats_calculateBonusStatInteger(baseStats.clipSize, level);

			amount = irandom_range_biased(range.low, range.high, LOOT_BIAS);
			amount = clamp(amount, 1, baseStats.clipSize);

		break;

		case "range":

			range = scr_stats_calculateBonusStatInteger(baseStats.range, level);

			amount = irandom_range_biased(range.low, range.high, LOOT_BIAS);
			amount = clamp(amount, 1, baseStats.range);

		break;
		
		case "blastProjectiles" :
		
			range = scr_stats_calculateBonusStatInteger(baseStats.blastProjectiles, level);

			amount = irandom_range_biased(range.low, range.high, LOOT_BIAS);
			amount = clamp(amount, 1, baseStats.blastProjectiles);
		
		break;

		case "fireRate":

			range = scr_stats_calculateBonusStatFloat(baseStats.fireRate, level);

			amount = random_range_biased(range.low, range.high, LOOT_BIAS);
			amount = clamp(amount, 0.1, baseStats.fireRate);

		break;
		
		case "minAimOff":

			range = scr_stats_calculateBonusStatFloat(baseStats.minAimOff, level);

			amount = -random_range_biased(range.low, range.high, LOOT_BIAS);
			amount = clamp(amount, -baseStats.minAimOff * 0.5, -0.01);

		break;
		
		case "maxAimOff":

			range = scr_stats_calculateBonusStatFloat(baseStats.maxAimOff, level);

			amount = -random_range_biased(range.low, range.high, LOOT_BIAS);
			amount = clamp(amount, -baseStats.maxAimOff * 0.5, -0.01);

		break;
		
		case "blastSpread":

			//range = scr_stats_calculateBonusStatFloat(baseStats.blastSpread, level);
			
			low = baseStats.blastSpread * 0.01;
			high = baseStats.blastSpread * 0.125;
			
			amount = random_range_biased(low, high, LOOT_BIAS);

			if (scr_random_chance(50)) {
				amount = -amount;
			}

			amount = clamp(
				amount,
				-baseStats.blastSpread * 0.75,
				baseStats.blastSpread * 0.75
			);

		break;

		case "reloadTime":

			amount = -scr_stats_rollSteppedBonus(0.05, baseStats.reloadTime * 0.5, level);

		break;

		case "recoil":

			amount = -scr_stats_rollSteppedBonus(0.02, baseStats.recoil * 0.5, level);

		break;

	}

	if (key != "dam" and amount != 0) {
		gun[$ key] += amount;
	}
	
	//limit stats
	gun.reloadTime = max(gun.reloadTime, baseStats.reloadTime * 0.25);
	gun.range = min(gun.range, baseStats.range * 2);
	gun.minAimOff = max(gun.minAimOff, 0.1);
	gun.maxAimOff = max(gun.maxAimOff, 0.2);
	gun.recoil = max(gun.recoil, 0);
	gun.blastSpread = max(gun.blastSpread, 0.25);
	gun.fireRate = clamp(gun.fireRate, 0.1, 60);

}

function scr_genGuns_applyBonusStat(gun, key, level) {

	var amount = 0;
	var statKey = "";
	
	switch (key) {

		case "oa":

			amount = scr_stats_rollSteppedBonus(5, 50, level);
			scr_loot_addBonusStat(gun, "oa", amount);

		break;
		
		case "da":

			amount = scr_stats_rollSteppedBonus(5, 50, level);
			scr_loot_addBonusStat(gun, "da", amount);

		break;
		
		case "moveSpeed":

			amount = scr_stats_rollSteppedBonus(0.1, 2, level);
			scr_loot_addBonusStat(gun, "spd", amount);

		break;

		case "elemental":

			var result = scr_weapons_pickFromTop2DamageTypes(gun);

			if (is_undefined(result)) break;

			statKey = result.key + "DamPerc";
			amount = scr_stats_rollSteppedBonus(5, 50, level);

			scr_loot_addBonusStat(gun, statKey, amount);

		break;

	}

}
#endregion

#region //GENERIC
function scr_genGuns_blaster(level, rarity) {

	var gun = new gun_blaster(level, rarity);

	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);

	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "recoil", "range"],

		bonusStats: ["oa", "elemental"],
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_laser(level, rarity) {

	var gun = new gun_laser(level, rarity);
	
	//damage
	var damType = "rad";
	
	if (scr_random_chance(90)) {
		damType = choose("rad","fire","elec");
	}
	
	var damRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(damRange.low, damRange.high);
	
	gun.damage.rad = 0;
	gun.damage[$ damType] = gun.baseDamage + bonusDam;

	//extras
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "dam"],

		bonusStats: ["oa", "oa", "elemental"],
		
	};
	
	if (rarity > 3) array_push(config.standardStats, "reloadTime", "clipSize", "fireRate");
	
	//name
	if (damType == "rad") gun.name = "Ionizing Laser";
	if (damType == "fire") gun.name = "Photothermal Laser";
	if (damType == "elec") gun.name = "Photoelectric Laser";
	
	//return
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_pistol(level, rarity) {

	var gun = new gun_pistol(level, rarity);
	
	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "recoil", "range", "maxAimOff"],

		bonusStats: ["oa", "elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "maxAimOff");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_smg(level, rarity) {

	var gun = new gun_smg(level, rarity);
	
	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "fireRate", "fireRate", "maxAimOff"],

		bonusStats: ["elemental", "moveSpeed"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "recoil");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_pulseRifle(level, rarity) {

	var gun = new gun_pulseRifle(level, rarity);
	
	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "dam", "maxAimOff", "minAimOff", "recoil"],

		bonusStats: ["oa", "oa"]
		
	};
	
	if (scr_random_chance(50)) array_push(config.bonusStats, "elemental");
	
	if (rarity > 2) array_push(config.standardStats, "range");
	if (rarity > 3) array_push(config.standardStats, "maxAimOff");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config, 2);

}

function scr_genGuns_shotgun(level, rarity) {

	var gun = new gun_shotgun(level, rarity);

	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_autoShotgun(level, rarity) {

	var gun = new gun_autoShotgun(level, rarity);
	
	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}
	
function scr_genGuns_instrument(level, rarity) {

	var gun = new gun_instrument(level, rarity);
	
	var damTypes = ["fire","chem","elec","rad"];
	if (scr_random_chance(25)) array_push(damTypes, "kin");
	
	var damType = scr_randomElement(damTypes);
	
	var baseDam = gun.baseDamage;
	var range = scr_weapons_calculateBonusDamage(baseDam, level, 0.8);
	var bonusDam = irandom_range(range.low, range.high);
	
	gun.damage.kin = 0;
	gun.damage[$ damType] = baseDam + bonusDam;
	
	var damTypePerc = damType + "DamPerc";
	
	var low = level + rarity * 2;
	var high = low + 5 + rarity;
	
	var amount = irandom_range_biased(low, high, LOOT_BIAS);
	
	gun.bonusStats[$ damTypePerc] = amount;
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "reloadTime", "fireRate", "fireRate", "dam"],

		bonusStats: []
		
	};
	
	//name
	var adj = "";
	if (damType == "kin") adj = "Inertial";
	if (damType == "fire") adj = "Thermal";
	if (damType == "chem") adj = "Molecular";
	if (damType == "elec") adj = "Voltaic";
	if (damType == "rad") adj = "Isotopic";
	
	gun.name = adj + " Instrument";
	
	//sprite
	switch(damType) {
		
		case "kin":
			gun.spr = spr_instrument;
			break;
			
		case "fire":
			gun.spr = spr_instrumentFire;
			break;
			
		case "chem":
			gun.spr = spr_instrumentChem;
			break;
			
		case "elec":
			gun.spr = spr_instrumentElec;
			break;
			
		case "rad":
			gun.spr = spr_instrumentRad;
			break;
		
	}
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}
	
#endregion
	
#region//SPECIAL BLASTERS

function scr_genGuns_plasmaBlaster(level, rarity) {

	var gun = new gun_blaster(level, rarity);
	gun.name = "Plasma Blaster";
	gun.spr = spr_plasmaBlaster;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.fire = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "recoil", "range"],

		bonusStats: ["oa", "elemental"],
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_arcBlaster(level, rarity) {

	var gun = new gun_blaster(level, rarity);
	gun.name = "Arc Blaster";
	gun.spr = spr_arcBlaster;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.fire = halfBaseDamage;
	gun.damage.elec = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "recoil", "range"],

		bonusStats: ["oa", "elemental"],
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_ionBlaster(level, rarity) {

	var gun = new gun_blaster(level, rarity);
	gun.name = "Ion Blaster";
	gun.spr = spr_ionBlaster;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.elec = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	gun.spd = 24;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "recoil", "range"],

		bonusStats: ["oa", "elemental"],
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_flamegun(level, rarity) {

	var gun = new gun_blaster(level, rarity);
	gun.name = "Flamegun";
	gun.spr = spr_flameGun;
	
	gun.projSprite = spr_bulletLarge;
	gun.shootSounds = global.data.soundProfiles.sprayGun;
	
	gun.fireRate = 11;
	gun.clipSize = 28;
	gun.reloadTime = 2.2;
	gun.range = 950;
	
	gun.spd = 10;
	gun.minAimOff = 5.8;
	gun.maxAimOff = 9.6;
	gun.stability = 0.08;
	
	gun.baseDamage = 10;
	gun.damage.kin = 0;
	gun.damage.fire = gun.baseDamage;
	
	var bonusRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(bonusRange.low, bonusRange.high);
	
	gun.damage.fire += bonusDam;
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "recoil", "range"],

		bonusStats: ["elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam", "clipSize");
	if (rarity > 3) array_push(config.standardStats, "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_insecticide(level, rarity) {

	var gun = new gun_blaster(level, rarity);
	gun.name = "Insecticide Spray";
	gun.spr = spr_insecticideGun;
	
	gun.projSprite = spr_bulletLarge;
	gun.shootSounds = global.data.soundProfiles.sprayGun;
	
	gun.fireRate = 13;
	gun.clipSize = 14;
	gun.reloadTime = 1.25;
	gun.range = 950;
	
	gun.spd = 10;
	gun.minAimOff = 5.8;
	gun.maxAimOff = 9.6;
	gun.stability = 0.08;
	
	gun.baseDamage = 10;
	gun.damage.kin = 0;
	gun.damage.chem = gun.baseDamage;
	
	var bonusRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(bonusRange.low, bonusRange.high);
	
	gun.damage.chem += bonusDam;
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "maxAimOff", "range"],

		bonusStats: ["elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam", "clipSize");
	if (rarity > 3) array_push(config.standardStats, "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

#endregion

#region //SPECIAL PISTOLS

function scr_genGuns_plasmaPistol(level, rarity) {

	var gun = new gun_pistol(level, rarity);
	gun.name = "Plasma Pistol";
	gun.spr = spr_plasmaPistol;
	
	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.fire = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "recoil", "range", "maxAimOff"],

		bonusStats: ["oa", "elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "maxAimOff");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_poloniumPistol(level, rarity) {

	var gun = new gun_pistol(level, rarity);
	gun.name = "Polonium Pistol";
	gun.spr = spr_poloniumPistol;
	
	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.chem = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "recoil", "range", "maxAimOff"],

		bonusStats: ["oa", "elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "maxAimOff");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_autoPistol(level, rarity) {
	
	var gun = new gun_pistol(level, rarity);
	gun.name = "";
	gun.spr = spr_autoPistol;
	
	var dt = choose("normal", "oneType");
	
	if (dt == "normal") {
		var damTypes = ["fire","chem","elec","rad"];
		gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	}
	
	if (dt == "oneType") {
	
		var baseDamage = gun.baseDamage + 1;
		var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
		var bonusDamage = irandom_range(damageRange.low, damageRange.high);
		
		var damType = choose("kin","kin","fire","chem","elec","rad");

		gun.damage.kin = 0;
		gun.damage[$ damType] = baseDamage + bonusDamage;
		
		var prefix = "";
		
		switch(damType) {
		
			case "kin": prefix = "Strong "; break;
			case "fire": prefix = "Hot "; break;
			case "chem": prefix = "Caustic "; break;
			case "elec": prefix = "Charged "; break;
			case "rad": prefix = "Fissile "; break;
		
		}
		
		gun.name += prefix;
	
	}
	
	//
	gun.auto = true;
	gun.clipSize = 6;
	gun.fireRate = 14;
	
	gun.name += "Auto-Pistol";
	
	var extraDam = level div 4;
	repeat(extraDam) {
		
		var t = scr_weapons_pickFromTop2DamageTypes(gun);
		scr_weapons_addDamage(gun, t, 1);
		
	}
	
	//
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "recoil", "range", "maxAimOff"],

		bonusStats: ["elemental","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "maxAimOff", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_bigPistol(level, rarity) {
	
	var gun = new gun_pistol(level, rarity);
	var prefix = "";
	gun.name = "";
	gun.spr = spr_bigPistol;

	var dt = choose("normal", "oneType");
	
	if (dt == "normal") {
		var damTypes = ["fire","chem","elec","rad"];
		gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	}
	
	if (dt == "oneType") {
	
		var baseDamage = gun.baseDamage + 1;
		var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
		var bonusDamage = irandom_range(damageRange.low, damageRange.high);
		
		var damType = choose("kin","kin","fire","chem","elec","rad");

		gun.damage.kin = 0;
		gun.damage[$ damType] = baseDamage + bonusDamage;
		
		switch(damType) {
		
			case "kin": prefix = "Strong "; break;
			case "fire": prefix = "Hot "; break;
			case "chem": prefix = "Caustic "; break;
			case "elec": prefix = "Charged "; break;
			case "rad": prefix = "Fissile "; break;
		
		}
		
	}
	
	//
	gun.clipSize = 8;
	gun.fireRate = 3;
	gun.reloadTime += 0.4;
	gun.recoil += 1;
	gun.stability -= 0.02;
	gun.spd = 20;
	
	gun.name += "BIG " + prefix + "Pistol";
	
	var extraDam = level;
	repeat(extraDam) {
		
		var t = scr_weapons_pickFromTop2DamageTypes(gun);
		scr_weapons_addDamage(gun, t, 1);
		
	}
	
	//
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "recoil", "range", "maxAimOff"],

		bonusStats: ["elemental","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "maxAimOff", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

#endregion

#region //SPECIAL SMG

function scr_genGuns_slagSmg(level, rarity) {

	var gun = new gun_smg(level, rarity);
	gun.name = "Slag SMG";
	gun.spr = spr_slagSmg;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.fire = halfBaseDamage;
	gun.damage.chem = halfBaseDamage;
	gun.damage.kin = 0;
	gun.spd = 20;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "fireRate", "fireRate", "maxAimOff"],

		bonusStats: ["elemental", "moveSpeed"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_galvanicSmg(level, rarity) {

	var gun = new gun_smg(level, rarity);
	gun.name = "Galvanic SMG";
	gun.spr = spr_galvanicSmg;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.elec = halfBaseDamage;
	gun.damage.chem = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "fireRate", "fireRate", "maxAimOff"],

		bonusStats: ["elemental", "moveSpeed"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_ionSmg(level, rarity) {

	var gun = new gun_smg(level, rarity);
	gun.name = "Ion SMG";
	gun.spr = spr_ionSmg;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.elec = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "fireRate", "fireRate", "maxAimOff"],

		bonusStats: ["elemental", "moveSpeed"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "fireRate");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}
	
function scr_genGuns_notSoSubSmg(level, rarity) {

	var gun = new gun_smg(level, rarity);
	gun.name = "Not-So-Sub SMG";
	gun.spr = spr_bigSmg;
	
	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	//
	gun.clipSize = 42;
	gun.fireRate = 13;
	gun.reloadTime = 2.4;
	gun.bonusStats.spd = -0.8;
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "fireRate", "fireRate", "maxAimOff"],

		bonusStats: ["elemental", "da"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "recoil");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

#endregion

#region //SPECIAL PULSE RIFLES

function scr_genGuns_arcPulseRifle(level, rarity) {

	var gun = new gun_pulseRifle(level, rarity);
	gun.name = "Arc Pulse Rifle";
	gun.spr = spr_arcPulseRifle;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.fire = halfBaseDamage;
	gun.damage.elec = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "dam", "maxAimOff", "minAimOff", "recoil"],

		bonusStats: ["oa", "oa"]
		
	};
	
	if (scr_random_chance(50)) array_push(config.bonusStats, "elemental");
	
	if (rarity > 2) array_push(config.standardStats, "range");
	if (rarity > 3) array_push(config.standardStats, "maxAimOff");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config, 2);
	
}

function scr_genGuns_plasmaPulseRifle(level, rarity) {

	var gun = new gun_pulseRifle(level, rarity);
	gun.name = "Plasma Pulse Rifle";
	gun.spr = spr_plasmaPulseRifle;

	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.fire = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "dam", "maxAimOff", "minAimOff", "recoil"],

		bonusStats: ["oa", "oa"]
		
	};
	
	if (scr_random_chance(50)) array_push(config.bonusStats, "elemental");
	
	if (rarity > 2) array_push(config.standardStats, "range");
	if (rarity > 3) array_push(config.standardStats, "maxAimOff");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config, 2);
	
}

function scr_genGuns_sniperPulseRifle(level, rarity) {

	var gun = new gun_pulseRifle(level, rarity);
	gun.name = "Sniper Pulse Rifle";
	gun.spr = spr_sniperPulseRifle;

	var damTypes = ["kin","kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);

	//
	gun.clipSize = 1;
	gun.reloadTime = 1.8;
	gun.shootSounds = global.data.soundProfiles.sniper;
	
	if (level > 0) {
		
		var minOa = max(1, floor(level * 0.5));
		var maxOa = level;
		gun.bonusStats.oa += irandom_range(minOa, maxOa);
		
	}
	
	if (level > 0) {
		
		var minDam = max(1, ceil(level * 0.75)) + 3;
		var maxDam = level + 5;
		var bonusDam = irandom_range_biased(1, minDam, maxDam);
	
		repeat(bonusDam) {
	
			var t = scr_weapons_pickFromTop2DamageTypes(gun);
			scr_weapons_addDamage(gun, t, 1);
	
		}
	
	}
	
	//
	
	var config = {
		
		standardStats: ["reloadTime", "dam", "range", "minAimOff"],

		bonusStats: ["oa", "oa"]
		
	};
	
	if (scr_random_chance(50)) array_push(config.bonusStats, "elemental");
	
	if (rarity > 2) array_push(config.standardStats, "dam", "dam", "range", "reloadTime");
	if (rarity > 3) array_push(config.standardStats, "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config, 2);
	
}

#endregion

#region //SPECIAL SHOTGUNS

function scr_genGuns_sprayShotgun(level, rarity) {

	var gun = new gun_shotgun(level, rarity);
	gun.name = "";

	//damage
	gun.baseDamage -= 1;
	var baseDamage = gun.baseDamage;

	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	var damType = choose("fire", "chem");
	gun.damage.kin = 0;
	gun.damage[$ damType] = baseDamage + bonusDamage;
	
	if (damType == "fire") gun.spr = spr_fireSprayShotgun;
	if (damType == "chem") gun.spr = spr_chemSprayShotgun;
	
	//base stats
	gun.spd = 10;
	gun.blastSpread = 14;
	gun.blastProjectiles = 12;
	gun.projSprite = spr_bulletLarge;
	gun.range = 950;
	gun.shootSounds = global.data.soundProfiles.sprayGun;
	
	//name
	var prefix = "";
	
	switch(damType) {
		case "fire": prefix = "Flame "; break;
		case "chem": prefix = "Chemical "; break;
	}
	
	gun.name = prefix + "Spray Shotgun";

	//extra stats
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_doubleBarreledShotgun(level, rarity) {

	var gun = new gun_shotgun(level, rarity);
	gun.name = "Double-Barreled Shotgun";
	gun.spr = spr_DBshotgun;

	var damTypes = ["kin","kin","fire","chem","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	//base stats
	gun.auto = true;
	gun.fireRate = 20;
	gun.clipSize = 2;
	gun.reloadTime = 2.4;
	gun.blastSpread = 9;

	var extraDam = level div 3;
	repeat(extraDam) {
		
		var t = scr_weapons_pickFromTop2DamageTypes(gun);
		scr_weapons_addDamage(gun, t, 1);
		
	}

	//extra stats
	var config = {
		
		standardStats: ["reloadTime", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam", "blastProjectiles");
	if (rarity > 3) array_push(config.standardStats, "dam", "blastProjectiles");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

#endregion

#region //SPECIAL AUTO-SHOTGUNS

function scr_genGuns_poloniumAutoShotgun(level, rarity) {

	var gun = new gun_autoShotgun(level, rarity);
	gun.name = "Polonium Auto-Shotgun";
	gun.spr = spr_poloniumAutoShotgun;
	
	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.chem = halfBaseDamage;
	gun.damage.rad = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_galvanicAutoShotgun(level, rarity) {

	var gun = new gun_autoShotgun(level, rarity);
	gun.name = "Galvanic Auto-Shotgun";
	gun.spr = spr_galvanicAutoShotgun;
	
	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.chem = halfBaseDamage;
	gun.damage.elec = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_slagAutoShotgun(level, rarity) {

	var gun = new gun_autoShotgun(level, rarity);
	gun.name = "Slag Auto-Shotgun";
	gun.spr = spr_slagAutoShotgun;
	
	var baseDamage = gun.baseDamage;
	var halfBaseDamage = ceil(baseDamage * 0.5);
	
	gun.damage.chem = halfBaseDamage;
	gun.damage.fire = halfBaseDamage;
	gun.damage.kin = 0;
	
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	scr_weapons_addDamageToExistingSpread(gun, bonusDamage);
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "blastSpread", "range"],

		bonusStats: ["da","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

function scr_genGuns_assassinatorAutoShotgun(level, rarity) {

	var gun = new gun_autoShotgun(level, rarity);
	gun.name = "Assassinator Auto-Shotgun";
	gun.spr = spr_assAutoShotgun;

	var damTypes = ["kin","kin","fire","chem","elec","elec","rad"];
	gun = scr_genGuns_applyGenericDamage(gun, level, rarity, damTypes);
	
	var extraDam = level div 4;
	repeat(extraDam) {
		
		var t = scr_weapons_pickFromTop2DamageTypes(gun);
		scr_weapons_addDamage(gun, t, 1);
		
	}
	
	//
	gun.fireRate = 2.3;
	gun.clipSize = 6;
	gun.blastProjectiles = 4;
	gun.blastSpread = 3.5;
	gun.range = 850;
	gun.spd = 24;
	gun.recoil = 2.2;
	
	//
	
	var config = {
		
		standardStats: ["clipSize", "fireRate", "reloadTime", "blastProjectiles", "range", "range"],

		bonusStats: ["oa","elemental"]
		
	};
	
	if (rarity > 2) array_push(config.standardStats, "dam");
	if (rarity > 3) array_push(config.standardStats, "dam", "clipSize", "reloadTime");
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
}

#endregion

#region //SPECIAL LASERS

function scr_genGuns_railGun(level, rarity) {

	var gun = new gun_laser(level, rarity);
	gun.name = "Railgun";
	gun.spr = spr_railGun;

	var damRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(damRange.low, damRange.high);
	
	gun.damage.rad = 0;
	gun.damage.kin = gun.baseDamage + bonusDam + 1;
	gun.bonusStats.oa = 5;
	gun.clipSize += 1;
	gun.fireRate += 0.5;
	gun.range += 100;
	gun.reloadTime += 0.15;
	gun.minAimOff += 0.3;
	gun.maxAimOff += 1.1;

	//extras
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "dam"],

		bonusStats: ["oa"],
		
	};
	
	if (rarity > 3) array_push(config.standardStats, "reloadTime", "clipSize", "fireRate");

	
	//return
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

function scr_genGuns_zapGun(level, rarity) {

	var gun = new gun_laser(level, rarity);
	gun.name = "zapGun";
	gun.spr = spr_zapGun;

	var damRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(damRange.low, damRange.high);
	
	gun.damage.rad = 0;
	gun.damage.elec = gun.baseDamage + bonusDam + 2;
	gun.clipSize += 4;
	gun.fireRate -= 4;
	gun.reloadTime += 0.25;
	gun.minAimOff += 1.2;
	gun.maxAimOff += 1.6;

	//extras
	var config = {
		
		standardStats: ["clipSize", "reloadTime", "dam"],

		bonusStats: ["elemental"],
		
	};
	
	if (rarity > 3) array_push(config.standardStats, "clipSize", "fireRate");

	
	//return
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

#endregion

#region // SPECIAL INSTRUMENTS

function scr_genGuns_duoInstrument(level, rarity) {

	var gun = new gun_instrument(level, rarity);

	var damTypes = ["fire", "chem", "elec", "rad"];
	if (scr_random_chance(25)) array_push(damTypes, "kin");

	//select two damage types
	var damType1 = scr_randomElementRemove(damTypes);
	var damType2 = scr_randomElement(damTypes);

	//damage
	var baseDam = gun.baseDamage;
	var range = scr_weapons_calculateBonusDamage(baseDam, level, 0.8);
	var bonusDam = irandom_range(range.low, range.high);
	var totalDam = baseDam + bonusDam;

	gun.damage.kin = 0;

	//guarantee both damage types receive damage
	var guaranteed = max(2, floor(totalDam * 0.25));
	var remaining = totalDam - guaranteed * 2;
	
	gun.damage[$ damType1] = guaranteed;
	gun.damage[$ damType2] = guaranteed;
	
	scr_weapons_addDamageToTypesSpread(
		gun, remaining, [damType1, damType2]
	);

	//prcentage damage bonuses
	var low = level + rarity * 2;
	var high = low + 5 + rarity;

	var amount = irandom_range_biased(low, high, LOOT_BIAS);

	gun.bonusStats[$ damType1 + "DamPerc"] = ceil(amount * 0.5);
	gun.bonusStats[$ damType2 + "DamPerc"] = floor(amount * 0.5);
	
	if (amount >= 4) {
	
		var differ = irandom(amount >= 7 ? 2 : 1) * choose(-1, 1);
	
		gun.bonusStats[$ damType1 + "DamPerc"] += differ;
		gun.bonusStats[$ damType2 + "DamPerc"] -= differ;
	
	}

	var config = {

		standardStats: ["clipSize", "clipSize", "reloadTime", "reloadTime", "fireRate", "fireRate", "dam"],

		bonusStats: []

	};

	//name
	static adjectives = {
		kin: "Inertial",
		fire: "Thermal",
		chem: "Molecular",
		elec: "Voltaic",
		rad: "Isotopic"
	};

	gun.name = adjectives[$ damType1] + "-" 
		+ adjectives[$ damType2] + " Instrument";
		
	static instrumentSprites = {
		kin: spr_instrument,
		fire: spr_instrumentFire,
		chem: spr_instrumentChem,
		elec: spr_instrumentElec,
		rad: spr_instrumentRad
	};

	gun = scr_genGuns_applyGenericBonuses(gun, level, rarity, config);
	
	var perc1 = gun.bonusStats[$ damType1 + "DamPerc"];
	var perc2 = gun.bonusStats[$ damType2 + "DamPerc"];

	var highest = damType1;

	if (perc2 > perc1) {
		
		highest = damType2;
		
	} else if (perc1 == perc2) {
		
		if (gun.damage[$ damType2] > gun.damage[$ damType1]) {
			highest = damType2;
		}
		
	}

	gun.spr = instrumentSprites[$ highest];

	return gun;

}

function scr_genGuns_controlInstrument(level, rarity) {

	var gun = new gun_instrument(level, rarity);
	
	var damTypes = ["kin", "kin", "fire","chem","elec","rad"];
	
	var damType = scr_randomElement(damTypes);
	
	var baseDam = gun.baseDamage;
	var range = scr_weapons_calculateBonusDamage(baseDam, level, 0.8);
	var bonusDam = irandom_range(range.low, range.high);
	
	gun.damage.kin = 0;
	gun.damage[$ damType] = baseDam + bonusDam;
	
	var low = level + rarity * 2;
	var high = low + 5 + rarity;

	var amount = irandom_range_biased(low, high, LOOT_BIAS);

	if (amount >= 2 and choose(true, false)) {

		var uneven = choose(true, false);
		var favourHp = scr_random_chance(10);

		var damAmount = uneven ? ceil(amount * 2 / 3) : ceil(amount * 0.5);
		damAmount = min(amount - 1, damAmount);

		var hpAmount = amount - damAmount;

		if (amount >= 4) {

			var differ = irandom(amount >= 7 ? 2 : 1) * choose(-1, 1);
			differ = clamp(differ, 1 - damAmount, hpAmount - 1);

			damAmount += differ;
			hpAmount -= differ;

		}

		//ensure the intended stat is favoured
		if ((favourHp and damAmount > hpAmount) or (!favourHp and hpAmount > damAmount)) {

			var temp = damAmount;
			damAmount = hpAmount;
			hpAmount = temp;

		}

		gun.bonusStats.summonDamPerc = damAmount;
		gun.bonusStats.summonHpPerc = hpAmount;

	} else {

		if (scr_random_chance(90)) {
			gun.bonusStats.summonDamPerc = amount;
		} else {
			gun.bonusStats.summonHpPerc = amount;
		}
		
	}
	
	var config = {
		
		standardStats: ["clipSize", "clipSize", "reloadTime", "reloadTime", "fireRate", "fireRate", "dam"],

		bonusStats: []
		
	};
	
	//name

	gun.name = "Control Instrument";
	
	return scr_genGuns_applyGenericBonuses(gun, level, rarity, config);

}

#endregion