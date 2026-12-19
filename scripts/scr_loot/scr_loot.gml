function scr_loot_rollLevel(maxLevel) {

    if (maxLevel <= 0) return 0;

    var minLevel = max(0, maxLevel - 7);
    var level = minLevel;

    var firstChance = 80;
    var finalChance = 35;

    var increases = maxLevel - minLevel;

    while (level < maxLevel) {

        var step = level - minLevel;

        var progress = (increases <= 1) ? 1 : step / (increases - 1);

        var chance = lerp(firstChance, finalChance, progress);

        if (!scr_random_chance(chance)) break;

        level++;

    }

    return level;

}

function scr_loot_rollRarity(maxRarity, improveChance) {

    if (maxRarity <= 1) return 1;

	if (maxRarity > 6) maxRarity = 6;

    var rarity = 1;

	var chance = improveChance;
	
	while(rarity < maxRarity and scr_random_chance(chance)) {

		rarity ++;
		chance *= 0.75;
		
		if (chance < 0.1) break;
	
	}
	
    return rarity;

}

function scr_loot_dropLoot(chance, maxRarity, improveChance, maxAmount) {
	
	var drops = 0;

	while (chance >= 1 and drops < maxAmount) {

	    if (chance >= 100) {
	        drops++;
	    }
	
	    else if (scr_random_chance(chance)) {
	        drops++;
	    }

	    chance *= 0.5;
	
	}

	repeat(drops) {

		var rarity = scr_loot_rollRarity(maxRarity, improveChance);
		var loot = scr_items_spawn(obj_lootOrb, x, y, 1, true);
		loot.rarity = rarity;
		
	}

}

function scr_loot_dropUnique(chance, func) {
	
	if (!scr_random_chance(chance)) return noone;
	
	if (!is_callable(func)) return noone;
	
	var loot = scr_items_spawn(obj_lootOrb, x, y, 1, true);
	
	loot.rarity = -1;
	
	loot.uniqueFunc = func;
	
	return loot;
	
}

function scr_loot_dropUniqueFromList(arr) {

	if (!is_array(arr)) return noone;

	var func = scr_randomElement(arr);
	
	var loot = scr_loot_dropUnique(100, func);
	
	return loot;
	
}

function scr_loot_getRarityInfo(rarity) {

	static rarities = global.data.rarities;
	static keys = variable_struct_get_names(rarities);
	static keysLen = array_length(keys);
	
	for (var i = 0; i < keysLen; i++) {
	
		var key = keys[i];
		var info = rarities[$ key];

		if (rarity == info.num) {
			
			var newInfo = {};
			scr_data_structCopyInto(newInfo, info);
			
			newInfo.key = key;
			
			return newInfo;
			
		}
			
	}
	
	return undefined;
	
}

function scr_loot_getRarityNum(rarityKey) {

	static rarities = global.data.rarities;
	static keys = variable_struct_get_names(rarities);
	static keysLen = array_length(keys);
	
	for (var i = 0; i < keysLen; i++) {
	
		var key = keys[i];
		var info = rarities[$ key];
		
		if (rarityKey == key) {
			
			return info.num;
			
		}
			
	}
	
	return 0;
	
}

function scr_loot_addStat(loot, stat, val) {

	if (!is_struct(loot)) exit;
	if (!variable_struct_exists(loot, "stats")) exit;
	
	var stats = loot.stats;
	
	var oldVal = 0;
	
	if (!is_undefined(stats[$ stat])) oldVal = stats[$ stat];
	
	var newVal = oldVal + val;
	
	stats[$ stat] = newVal;
	
}

function scr_loot_addBonusStat(loot, stat, val) {

	if (!is_struct(loot)) exit;
	if (!variable_struct_exists(loot, "bonusStats")) exit;
	
	var stats = loot.bonusStats;
	
	var oldVal = 0;
	
	if (!is_undefined(stats[$ stat])) oldVal = stats[$ stat];
	
	var newVal = oldVal + val;
	
	stats[$ stat] = newVal;
	
}

function scr_loot_generateGenericLoot(maxLevel, rarity) {

	var loot = noone;
	var type = choose("gun","melee","device","tie","headgear");
	if (scr_random_chance(7)) type = "coat";
	
	//only for testing
	//type = "device";
	
	var level = scr_loot_rollLevel(maxLevel);
	
	if (type == "gun") {
		
		//var func = choose(scr_genGuns_blaster, scr_genGuns_pistol, scr_genGuns_smg, scr_genGuns_pulseRifle,
		//scr_genGuns_shotgun, scr_genGuns_autoShotgun, scr_genGuns_laser);
		//loot = func(level, rarity);
		
		static guns = [
			scr_genGuns_blaster,
			scr_genGuns_pistol,
			scr_genGuns_smg,
			scr_genGuns_pulseRifle,
			scr_genGuns_shotgun,
			scr_genGuns_autoShotgun,
			scr_genGuns_laser
		];

		var len = array_length(guns);
		var roll = random(len + 0.5);

		var func = (roll >= len) ? scr_genGuns_instrument : guns[floor(roll)];

		loot = func(level, rarity);
		
	}
	
	if (type == "melee") {
		
		var func = choose(scr_genMelee_cleaver, scr_genMelee_hammer, scr_genMelee_prod, scr_genMelee_shieldAndBaton, scr_genMelee_chain);
		loot = func(level, rarity);

	}
	
	if (type == "device") {
		
		var func = choose(scr_genDevices_laserPointer, scr_genDevices_watch, scr_genDevices_powerBank,
		scr_genDevices_calculator, scr_genDevices_pen, scr_genDevices_thermos);
		loot = func(level, rarity);
		
	}
	
	if (type == "tie") {
		
		var func = choose(scr_genTies_physics, scr_genTies_chemistry, scr_genTies_biology, scr_genTies_engineering);
		
		loot = func(level, rarity);
		
	}
	
	if (type == "headgear") {
		
		var func = choose(scr_genHeadgear_hardHat, scr_genHeadgear_weldingMask, scr_genHeadgear_safetyMask,
		scr_genHeadgear_arcFlashHood, scr_genHeadgear_leadHood, scr_genHeadgear_respirator, scr_genHeadgear_safetyGoggles,
		scr_genHeadgear_blastHelmet, scr_genHeadgear_insulatedHood, scr_genHeadgear_radiationVisor, scr_genHeadgear_dielectricHelmet);
		
		loot = func(level, rarity);
		
	}
	
	if (type == "coat") {
	
		loot = scr_genCoats_generic(level, rarity);
		
	}
	
	return loot;
	
}

function scr_loot_generateSpecialLoot(maxLevel, rarity) {
	
	var loot = noone;
	var type = choose("gun","melee","device","tie","headgear");
	if (scr_random_chance(7)) type = "coat";
	
	//only for testing
	//type = "device";
	
	var level = scr_loot_rollLevel(maxLevel);
	
		if (type == "gun") {
		
		var func = choose(
		
		scr_genGuns_plasmaBlaster, scr_genGuns_ionBlaster, scr_genGuns_arcBlaster,//blasters
		scr_genGuns_flamegun, scr_genGuns_insecticide, //technically blasters
		scr_genGuns_autoPistol, scr_genGuns_bigPistol, scr_genGuns_plasmaPistol, scr_genGuns_poloniumPistol, //pistols
		scr_genGuns_slagSmg, scr_genGuns_galvanicSmg, scr_genGuns_notSoSubSmg, scr_genGuns_ionSmg, //smg
		scr_genGuns_arcPulseRifle, scr_genGuns_sniperPulseRifle, scr_genGuns_plasmaPulseRifle, //pulse rifles
		scr_genGuns_sprayShotgun, scr_genGuns_doubleBarreledShotgun, //shotguns
		scr_genGuns_poloniumAutoShotgun, scr_genGuns_assassinatorAutoShotgun, scr_genGuns_galvanicAutoShotgun, scr_genGuns_slagAutoShotgun, //auto-shotgun
		scr_genGuns_railGun, scr_genGuns_zapGun, //lasers
		scr_genGuns_duoInstrument, scr_genGuns_controlInstrument //instruments
		);
		
		loot = func(level, rarity);
		
	}
	
	if (type == "melee") {
		
		var func = choose(scr_genMelee_sanguivorousCleaver, scr_genMelee_bigCleaver, scr_genMelee_toxicCleaver,
		scr_genMelee_heavyHammer, scr_genMelee_littleHammer, scr_genMelee_flamingHammer, scr_genMelee_electricHammer,
		scr_genMelee_rapidProd, scr_genMelee_longProd, scr_genMelee_radioactiveProd,
		scr_genMelee_aspisAndBaton, scr_genMelee_towerShieldAndBaton, scr_genMelee_electrifiedBaton,
		scr_genMelee_twoChains, scr_genMelee_lightChain);
		loot = func(level, rarity);

	}
	
	if (type == "device") {
		
		var func = choose(scr_genDevices_magnetron, scr_genDevices_amplifier, scr_genDevices_catalystCartridge,
		scr_genDevices_accelerant, scr_genDevices_petRock, scr_genDevices_powerRegulator, scr_genDevices_regenerativeImplant,
		scr_genDevices_resistanceModule, scr_genDevices_firstAidKit, scr_genDevices_shieldGenerator, scr_genDevices_collar);
		loot = func(level, rarity);
		
	}
	
	if (type == "tie") {
		
		var func = choose(scr_genTies_defender, scr_genTies_warrior, scr_genTies_marksman, scr_genTies_doctor,
		scr_genTies_athlete, scr_genTies_inventor, scr_genTies_pyromaniac, scr_genTies_ballistician,
		scr_genTies_toxicologist, scr_genTies_electromaniac, scr_genTies_radiologist, scr_genTies_biomancer);
		
		loot = func(level, rarity);
		
	}
	
	if (type == "headgear") {
		
		var func = choose(scr_genHeadgear_tacticalVisor, scr_genHeadgear_traumaHelmet, scr_genHeadgear_neuralInterface,
		scr_genHeadgear_faradayCrown, scr_genHeadgear_emergencyResponseHelmet, scr_genHeadgear_hazmatHood);
		
		loot = func(level, rarity);
		
	}
	
	if (type == "coat") {
	
		var func = choose(scr_genCoats_exoskeleton, scr_genCoats_reflexCoat, scr_genCoats_barrierCoat,
		scr_genCoats_batteryCoat, scr_genCoats_doctorsCoat);
		
		loot = func(level, rarity);
		
	}
	
	return loot;
	
}

function scr_loot_saveToStash(loot) {

	if (!is_array(loot)) return false;

	if (!variable_global_exists("gameData")) return false;
	
	if (!variable_struct_exists(global.gameData, "inventory")) {
		
		global.gameData.inventory = {
			devices: [],
			ties: [],
			headgear: [],
			coats: [],
			guns: [],
			melee: []
		}
		
	}
	
	var inventory = global.gameData.inventory;
	
	var len = array_length(loot);
	
	for (var i = 0; i < len; i++) {
	
		var item = loot[i];
		
		if (!is_struct(item)) continue;
		
		if (is_instanceof(item, gunInst)) array_push(inventory.guns, item);
		if (is_instanceof(item, meleeInst)) array_push(inventory.melee, item);
		if (is_instanceof(item, deviceInst)) array_push(inventory.devices, item);
		if (is_instanceof(item, tieInst)) array_push(inventory.ties, item);
		if (is_instanceof(item, headgearInst)) array_push(inventory.headgear, item);
		if (is_instanceof(item, coatInst)) array_push(inventory.coats, item);
		
	}
	
	return true;
	
}

function scr_loot_getScrap(item) {
	
	if (!is_struct(item)) return {};

	if (!variable_struct_exists(item, "lvl")) return {};
	if (!variable_struct_exists(item, "rar")) return {};
	
	var level = item.lvl;
	var rarity = item.rar;

	var rarPow = power(rarity, 2.2);
	var effLevel = 1 + level * 0.25;
	var value = effLevel + effLevel * rarPow;

	var minPoly = max(1, round(value * 0.25));
	var maxPoly = max(2, round(value * 0.5));

	var otherRes = ["metals", "bio", "fissiles", "chip"];
	var res = scr_randomElementProgressive(otherRes, 25, 5);

	var minAmount = 1;
	var maxAmount = 2;

	switch (res) {

		case "metals":
		case "bio":
			minAmount = max(1, round(value * 0.075));
			maxAmount = max(2, round(value * 0.125));
		break;

		case "fissiles":
		case "chip":
			minAmount = max(1, round(value * 0.02));
			maxAmount = max(2, round(value * 0.04));
		break;
		
	}

	var scrap = {
		polymers: irandom_range(minPoly, maxPoly)
	};

	scrap[$ res] = irandom_range(minAmount, maxAmount);

	return scrap;
	
}

function scr_loot_getScrapGeneric(level, rarity) {
	
	var rarPow = power(rarity, 2.2);
	var effLevel = 1 + level * 0.25;
	var value = effLevel + effLevel * rarPow;

	var minPoly = max(1, round(value * 0.25));
	var maxPoly = max(2, round(value * 0.5));

	var otherRes = ["metals", "bio", "fissiles", "chip"];
	var res = scr_randomElementProgressive(otherRes, 25, 5);

	var minAmount = 1;
	var maxAmount = 2;

	switch (res) {

		case "metals":
		case "bio":
			minAmount = max(1, round(value * 0.075));
			maxAmount = max(2, round(value * 0.125));
		break;

		case "fissiles":
		case "chip":
			minAmount = max(1, round(value * 0.02));
			maxAmount = max(2, round(value * 0.04));
		break;
		
	}

	var scrap = {
		polymers: irandom_range(minPoly, maxPoly)
	};

	scrap[$ res] = irandom_range(minAmount, maxAmount);

	return scrap;
	
}

function scr_loot_formatScrap(scrap) {
	
	var txt = "";
	
	var keys = variable_struct_get_names(scrap);
	var len = array_length(keys);
	
	for (var i = 0; i < len; i ++) {
		
		var key = keys[i];
		var val = scrap[$ key];
	
		var info = global.data.resources[$ key];
		var resName = "???";
		
		if (!is_undefined(info)) {
		
			resName = info.name;
		
		}
		
		if (i > 0) txt += "\n";
		txt += resName + ": " + string(val);
		
	}
	
	return txt;
	
}