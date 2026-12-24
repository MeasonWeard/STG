function scr_genUnique_getAll() {

	static uniques = [
        scr_genUnique_botanistTie,
        scr_genUnique_botanistCoat,
        scr_genUnique_clippers,
        scr_genUnique_drKhaliliTie,
        scr_genUnique_drCurieTie,
        scr_genUnique_bigBulletMod,
        scr_genUnique_falloutGun,
        scr_genUnique_keyboard,
        scr_genUnique_mechanistCoat,
        scr_genUnique_mouse,
        scr_genUnique_drGreenCoat,
        scr_genUnique_styroLaser,
        scr_genUnique_shieldedShotgun,
        scr_genUnique_rainbowCoat,
        scr_genUnique_chungGun,
		scr_genUnique_chungTie,
		scr_genUnique_electronGun,
		scr_genUnique_securityShield,
		scr_genUnique_this,
		scr_genUnique_that,
		scr_genUnique_startrooperGun
	];
	
	return uniques;
	
}

function scr_genUnique_funnyHammer(level){

	var hammer = scr_genMelee_hammer(level, -1);

	hammer.attackRate = 4;
	hammer.name = "Funny Hammer";
	
	return hammer;

}

//ALIEN BOSS

function scr_genUnique_drKhaliliTie(level) {

	var tie = new tieInst(level, -1);
	
	var stats = tie.stats;
	
	tie.name = "Dr. Khalili's Tie";
	tie.spr = spr_tiePhysics;
	
	//hp and energy
	var low = 10 * max(0.5, level);
	var high = 12 * max(0.5, level);
	stats.maxHp = irandom_range_biased(low, high, LOOT_BIAS);
	
	low = 13 * max(0.5, level);
	high = 15 * max(0.5, level);
	stats.maxEnergy = irandom_range_biased(low, high, LOOT_BIAS);
	
	//da
	stats.da = 8 + floor(level * 0.42);
	
	var extraChance = 4 + level * 0.4;
	
	if (scr_random_chance(extraChance)) stats.da += 2;
	if (scr_random_chance(extraChance * 0.5)) stats.da += 3;
	
	//damage
	
	stats.radDamPerc = 6 + floor(level * 0.55);
	stats.fireDamPerc = 6 + floor(level * 0.55);
	
	if (scr_random_chance(extraChance)) stats.radDamPerc += 1;
	if (scr_random_chance(extraChance)) stats.fireDamPerc += 1;
	
	if (scr_random_chance(extraChance * 0.5)) stats.radDam = 3;
	if (scr_random_chance(extraChance * 0.5)) stats.fireDam = 3;
	
	//energy regen
	
	var regen = 1 + min(level, 15) * 0.1 + max(0, level - 15) * 0.05;
	extraChance = 2 + level * 0.4;
	
	if (scr_random_chance(extraChance)) regen += 0.1;
	if (scr_random_chance(extraChance * 0.25)) regen += 0.1;
	if (scr_random_chance(extraChance * 0.1)) regen += 0.1;
	
	stats.energyRegen = regen;
	
	//return
	
	return tie;
	
}

function scr_genUnique_drCurieTie(level) {

	var tie = new tieInst(level, -1);
	
	var stats = tie.stats;
	
	tie.name = "Dr. Curie's Tie";
	tie.spr = spr_tieRadio;
	
	//hp and energy
	var low = 9 * max(0.5, level);
	var high = 11 * max(0.5, level);
	stats.maxHp = irandom_range_biased(low, high, LOOT_BIAS);
	
	low = 13 * max(0.5, level);
	high = 15 * max(0.5, level);
	stats.maxEnergy = irandom_range_biased(low, high, LOOT_BIAS);
	stats.maxEnergy += 5;
	
	//negative rad res
	stats.radRes = -10;
	
	//damage
	stats.radDam = 4 + floor(level * 0.1);
	stats.chemDam = 2 + floor(level * 0.1);
	
	stats.radDamPerc = 6 + floor(level * 0.55);
	stats.chemDamPerc = 6 + floor(level * 0.55);
	
	var extraChance = 4 + level * 0.4;
	
	if (scr_random_chance(extraChance)) stats.radDam += 1;
	if (scr_random_chance(extraChance)) stats.radDamPerc += 1;
	if (scr_random_chance(extraChance)) stats.chemDamPerc += 1;
	
	if (scr_random_chance(extraChance * 0.5)) stats.chemDam += 1;
	if (scr_random_chance(extraChance * 0.5)) stats.radDam += 1;
	if (scr_random_chance(extraChance * 0.5)) stats.radDamPerc += 2;
	if (scr_random_chance(extraChance * 0.5)) stats.chemDamPerc += 2;
	
	//energy regen
	
	var regen = 1 + min(level, 15) * 0.1 + max(0, level - 15) * 0.05;
	extraChance = 2 + level * 0.4;
	
	if (scr_random_chance(extraChance)) regen += 0.1;
	if (scr_random_chance(extraChance * 0.25)) regen += 0.1;
	if (scr_random_chance(extraChance * 0.1)) regen += 0.1;
	
	stats.energyRegen = regen;
	
	//return
	
	return tie;
	
}

function scr_genUnique_bigBulletMod(level) {
	
	var dev = new deviceInst(level, -1);
	dev.name = "Big Bullet Mod";
	dev.spr = spr_amplifier;
	var stats = dev.stats;
	
	//bad stuff
	stats.reloadSpeed = -10 - floor(min(level, 100) * 0.1);
	stats.gunFireRate = -20 - floor(min(level, 100) * 0.12);
	
	//good stuff
	stats.gunDamPerc = 18 + min(level, 25) + ceil(max(0, level - 25) * 0.5);
	stats.oa = 12 + min(level, 25) + floor(max(0, level - 25) * 0.5);
	
	stats.kinDam = 2 + floor(level * 0.18);
	stats.kinDamPerc = 5 + floor(level * 0.25);
	
	//extra
	var extraChance = 2 + level * 0.3;
	
	if (scr_random_chance(extraChance)) stats.gunDamPerc += 1;
	if (scr_random_chance(extraChance)) stats.oa += 1;
	
	if (scr_random_chance(extraChance * 0.5)) stats.gunDamPerc += 1;
	if (scr_random_chance(extraChance * 0.5)) stats.oa += 1;
	
	if (scr_random_chance(extraChance * 0.2)) stats.gunDamPerc += 1;
	if (scr_random_chance(extraChance * 0.2)) stats.oa += 1;
	
	return dev;
	
}

function scr_genUnique_falloutGun(level) {

	var gun = new gun_shotgun(level, -1);
	gun.name = "Fallout Gun";
	gun.spr = spr_falloutGun;

	//damage
	gun.baseDamage -= 1;
	var baseDamage = gun.baseDamage;

	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	var totalDamage = baseDamage + bonusDamage;
	var halfDamage = ceil(totalDamage * 0.5);
	
	gun.damage.kin = 0;
	gun.damage.rad = halfDamage;
	gun.damage.chem = halfDamage;
	
	//base stats
	gun.spd = 10;
	gun.blastSpread = 15;
	gun.blastProjectiles = 12;
	gun.projSprite = spr_bulletLarge;
	gun.range = 950;
	gun.shootSounds = global.data.soundProfiles.sprayGun;
	gun.clipSize += 1;
	gun.reloadTime += 0.12;
	gun.fireRate += 0.1;
	
	//extra stats
	
	if (level > 1) {
		
		gun.bonusStats.chemDamPerc = floor(level * 0.5);
		gun.bonusStats.radDamPerc = floor(level * 0.5);
	
	}
	
	var extraChance = 6 + level * 0.8;
	
	if (scr_random_chance(extraChance)) gun.clipSize += 1;
	if (scr_random_chance(extraChance * 0.5)) gun.clipSize += 1;
	
	if (scr_random_chance(extraChance)) gun.fireRate += 0.1;
	if (scr_random_chance(extraChance * 0.5)) gun.fireRate += 0.1;
	
	if (scr_random_chance(extraChance)) gun.blastProjectiles += 0.1;
	if (scr_random_chance(extraChance * 0.5)) gun.blastProjectiles += 0.1;
	
	//return
	
	return gun;
	
}

function scr_genUnique_keyboard(level) {
	
	var dev = new deviceInst(level, -1);
	var stats = dev.stats;
	
	dev.name = "Keyboard";
	dev.spr = spr_keyboard;
	
	var meleeDamPerc = 3 + level div 2;
	var meleeRechargeSpeed = 2 + min(level, 50) * 0.2 + max(0, level - 50) * 0.1;
	
	var maxHpPerc = 3 + level;
	var hpRegenPerc = 5 + level div 3 + level div 5;
	
	var projRes = 1 + level div 8;
	var meleeRes = 2 + level div 6;
	
	var extraChance = 5 + level * 0.4;
	
	if (scr_random_chance(extraChance)) meleeDamPerc ++;
	if (scr_random_chance(extraChance * 0.5)) meleeDamPerc ++;
	if (scr_random_chance(extraChance * 0.25)) meleeDamPerc ++;
	
	if (scr_random_chance(extraChance)) maxHpPerc += 1;
	if (scr_random_chance(extraChance * 0.5)) maxHpPerc += 2;
	
	extraChance = 10 + level * 0.5;
	
	if (scr_random_chance(extraChance)) projRes ++;
	if (scr_random_chance(extraChance * 0.5)) projRes ++;
	if (scr_random_chance(extraChance * 0.25)) projRes ++;
	
	if (scr_random_chance(extraChance)) meleeRes ++;
	if (scr_random_chance(extraChance * 0.5)) meleeRes ++;
	if (scr_random_chance(extraChance * 0.25)) meleeRes += 2;
	
	stats.meleeDamPerc = meleeDamPerc;
	stats.meleeRechargeSpeed = meleeRechargeSpeed;
	stats.maxHpPerc = maxHpPerc;
	stats.hpRegenPerc = hpRegenPerc;
	stats.projRes = projRes;
	stats.meleeRes = meleeRes;
	
	return dev;
	
}

function scr_genUnique_mechanistCoat(level) {

	var coat = new coatInst(level, -1);
	var stats = coat.stats;
	coat.name = "Mechanist's Coat";
	
	coat.spr = spr_coatBattery;
	
	scr_genCoats_addBasicStats(coat, level, -1);
	
	var reduction = irandom_range(1, 2);

	stats.projRes = max(1, stats.projRes - reduction);
	stats.meleeRes = max(1, stats.meleeRes - (3 - reduction));
	
	var reload = 2 + floor(min(level, 22) * 0.42 + max(0, level - 22) * 0.32);
	var dam = 9 + floor(level * 0.4);
	
	var spd = min(1, 0.1 + (level div 5) * 0.06);
	var energy = 50 + level * 2;
	var regen = 0.08 + min(level, 30) * 0.005 + max(0, level - 30) * 0.0025;
	
	var extraChance = 5 + level * 0.15;
	
	if (scr_random_chance(extraChance)) dam ++;
	if (scr_random_chance(extraChance * 0.5)) dam ++;
	if (scr_random_chance(extraChance * 0.25)) dam ++;
	
	if (scr_random_chance(extraChance)) reload ++;
	if (scr_random_chance(extraChance * 0.5)) reload ++;
	
	if (scr_random_chance(extraChance * 0.8)) regen += 0.025;
	if (scr_random_chance(extraChance * 0.4)) regen += 0.025;
	
	stats.reloadSpeed = reload;
	stats.summonDamPerc = dam;
	stats.spd = spd;
	stats.maxEnergy = energy;
	stats.energyPackRegen = regen;
	
	return coat;
	
}

//MUTANT BOSS

function scr_genUnique_mouse(level) {
	
	var dev = new deviceInst(level, -1);
	var stats = dev.stats;
	
	dev.name = "Mouse";
	dev.spr = spr_mouse;
	
	var meleeDamPerc = 2 + level;
	var meleeAttackSpeed = 2 + min(level, 50) * 0.2 + max(0, level - 50) * 0.1;
	
	var maxHealth = 10 + level * 4;
	
	var da = 15 + ceil(level * 1.4);
	var oa = 10 + ceil(level * 1.2);
	
	var extraChance = 5 + level * 0.4;
	
	if (scr_random_chance(extraChance)) meleeDamPerc ++;
	if (scr_random_chance(extraChance * 0.5)) meleeDamPerc ++;
	if (scr_random_chance(extraChance * 0.25)) meleeDamPerc ++;
	
	if (scr_random_chance(extraChance)) maxHealth += 2;
	if (scr_random_chance(extraChance * 0.5)) maxHealth += 3;
	
	extraChance = 10 + level * 0.5;
	
	if (scr_random_chance(extraChance)) da += 1;
	if (scr_random_chance(extraChance * 0.5)) da += 2;
	if (scr_random_chance(extraChance * 0.25)) da += 3;
	
	if (scr_random_chance(extraChance)) oa += 1;
	if (scr_random_chance(extraChance * 0.5)) oa += 2;
	if (scr_random_chance(extraChance * 0.25)) oa += 3;
	
	stats.meleeDamPerc = meleeDamPerc;
	stats.meleeAttackSpeed = meleeAttackSpeed;
	stats.maxHp = maxHealth;
	stats.da = da;
	stats.oa = oa;
	
	return dev;
	
}

function scr_genUnique_drGreenCoat(level) {

	var coat = new coatInst(level, -1);
	var stats = coat.stats;
	coat.name = "Dr. Green's Coat";
	
	coat.spr = spr_coatReflex;
	
	scr_genCoats_addBasicStats(coat, level, -1);
	
	stats.projRes = max(1, stats.projRes - 1);
	stats.meleeRes = max(1, stats.meleeRes - 1);
	
	var hp = 8 + level;
	var dam = 8 + floor(level * 0.4);
	
	var spd = min(1, 0.1 + (level div 5) * 0.06);
	var energy = 40 + level * 2;
	var regen = 1 + min(level, 50) * 0.04 + max(0, level - 50) * 0.02;
	
	var extraChance = 5 + level * 0.15;
	
	if (scr_random_chance(extraChance)) dam ++;
	if (scr_random_chance(extraChance * 0.5)) dam ++;
	
	if (scr_random_chance(extraChance)) hp ++;
	if (scr_random_chance(extraChance * 0.5)) hp ++;
	if (scr_random_chance(extraChance * 0.25)) hp ++;
	
	if (scr_random_chance(extraChance * 0.8)) regen += 0.1;
	if (scr_random_chance(extraChance * 0.4)) regen += 0.1;
	
	stats.summonHpPerc = hp;
	stats.summonDamPerc = dam;
	stats.spd = spd;
	stats.maxEnergy = energy;
	stats.energyRegen = regen;
	
	return coat;
	
}

function scr_genUnique_styroLaser(level) {

	var gun = new gun_blaster(level, -1);
	gun.name = "Styro Laser";
	gun.spr = spr_styroLaser;
	
	gun.projSprite = spr_bulletLaser;
	gun.shootSounds = [snd_laser1];
	
	gun.range = 1300;
	
	gun.clipSize = 8;
	gun.fireRate = 24;
	gun.reloadTime = 1.2;
	
	gun.minAimOff = 0.2;
	gun.maxAimOff = 0.2;
	
	gun.baseDamage = 12;
	
	gun.damage.kin = 0;
	gun.damage.fire = 6;
	gun.damage.rad = 4;
	gun.damage.elec = 2;
	
	var baseDamage = gun.baseDamage;

	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	repeat(bonusDamage) {
	
		var rand = irandom_range(1, 12);
		
		if (rand <= 2) {
			gun.damage.elec ++;
		} else if (rand <= 6) {
			gun.damage.rad ++;	
		} else {
			gun.damage.fire ++;	
		}
	
	}
	
	var oa = 5 + floor(level * 0.3);
	var maxEnergy = 8 + floor(min(level, 15) * 0.75 + max(0, level - 15) * 0.5);
	var energyRegenPerc = 2 + floor(level * 0.25);
	
	//woah
	var extraChance = min(70, 6 + level * 0.7);
	
	if (scr_random_chance(extraChance)) gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.75)) gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.5)) gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.25)) gun.clipSize ++;
	
	if (scr_random_chance(extraChance)) gun.reloadTime -= 0.075;
	if (scr_random_chance(extraChance * 0.75)) gun.reloadTime -= 0.07;
	if (scr_random_chance(extraChance * 0.5)) gun.reloadTime -= 0.065;
	if (scr_random_chance(extraChance * 0.25)) gun.reloadTime -= 0.06;
	
	//yeah
	
	extraChance = min(70, 6 + level * 0.4);
	
	if (scr_random_chance(extraChance)) oa ++;
	if (scr_random_chance(extraChance * 0.6)) oa ++;
	if (scr_random_chance(extraChance * 0.4)) oa ++;
	if (scr_random_chance(extraChance * 0.1)) oa ++;
	
	if (scr_random_chance(extraChance)) maxEnergy += 5;
	if (scr_random_chance(extraChance * 0.5)) maxEnergy += 4;
	if (scr_random_chance(extraChance * 0.25)) maxEnergy += 3;
	if (scr_random_chance(extraChance * 0.1)) maxEnergy += 2;
	
	if (scr_random_chance(extraChance)) energyRegenPerc ++;
	if (scr_random_chance(extraChance * 0.5)) energyRegenPerc ++;
	if (scr_random_chance(extraChance * 0.2)) energyRegenPerc ++;
	if (scr_random_chance(extraChance * 0.1)) energyRegenPerc ++;
	
	gun.bonusStats.oa = oa;
	gun.bonusStats.maxEnergy = maxEnergy;
	gun.bonusStats.energyRegenPerc = energyRegenPerc;
	
	return gun;
	
}

function scr_genUnique_shieldedShotgun(level) {
	
	var gun = new gun_autoShotgun(level, -1);
	gun.name = "Shielded Shotgun";
	gun.spr = spr_shieldedShotgun;
	gun.projSprite = spr_bulletNormal;
	gun.spd = 16;
	
	gun.fireRate = 1.2;
	gun.reloadTime = 2.8;
	gun.blastProjectiles = 7;
	gun.blastSpread = 6.5;
	gun.range = 780;

	gun.minAimOff = 4;
	gun.maxAimOff = 10;
	gun.recoil = 4;

	gun.bonusStats.spd = -1;

	//damage
	gun.damage.kin = 11;
	gun.baseDamage = 11;
	
	var range = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(range.low, range.high);
	
	gun.damage.kin += bonusDam;
	
	//projRes
	
	gun.bonusStats.projRes = 2 + floor(min(level, 40) * 0.2 + max(0, level - 40) * 0.15);
	
	var extraChance = 3 + level * 0.25;
	
	if (scr_random_chance(extraChance)) gun.bonusStats.projRes ++;
	if (scr_random_chance(extraChance * 0.5)) gun.bonusStats.projRes ++;
	if (scr_random_chance(extraChance * 0.25)) gun.bonusStats.projRes ++;
	
	extraChance = 6 + level * 0.38;
	
	//clip
	
	if (scr_random_chance(extraChance)) gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.5)) gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.25)) gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.1)) gun.clipSize ++;
	
	//projectiles
	
	if (scr_random_chance(extraChance * 0.8)) gun.blastProjectiles ++;
	if (scr_random_chance(extraChance * 0.4)) gun.blastProjectiles ++;
	if (scr_random_chance(extraChance * 0.2)) gun.blastProjectiles ++;

	return gun;
	
}

function scr_genUnique_rainbowCoat(level) {
	
	var coat = new coatInst(level, -1);
	var stats = coat.stats;
	coat.name = "Rainbow Coat";
	coat.spr = spr_coatRainbow;
	
	var effLevel = max(1, ceil(level * 0.55));
	
	scr_genCoats_addBasicStats(coat, effLevel, -1);
	
	//base res
	
	var baseRes = 1 + floor(min(level, 20) * 0.25 + max(0, level - 20) * 0.15);
	
	stats.kinRes = baseRes;
	stats.chemRes = baseRes;
	stats.fireRes = baseRes;
	stats.elecRes = baseRes;
	stats.radRes = baseRes;
	
	//extra res
	var extraRes = floor(min(level, 25) * 0.53 + max(0, level - 25) * 0.43);
	if (scr_random_chance(10)) extraRes ++;
	if (scr_random_chance(2)) extraRes ++;
	
	repeat(extraRes) {
	
		var key = choose("kinRes", "chemRes", "fireRes", "elecRes", "radRes");
		
		stats[$ key] ++;
	
	}
	
	//perc
	var maxPercBonuses = min(5, 1 + floor(level * 0.08));
	var chance = min(80, 6 + level * 0.45);
	var minAmount = 1 + floor(level * 0.33);
	var maxAmount = 2 + floor(level * 0.45);
	
	var percKeys = [
	    "kinResPerc",
	    "chemResPerc",
	    "fireResPerc",
	    "elecResPerc",
	    "radResPerc"
	];

	repeat(maxPercBonuses) {

	    if (!scr_random_chance(chance)) continue;

	    var key = scr_randomElementRemove(percKeys);
		
		var amount = irandom_range(minAmount, maxAmount);
		
	    stats[$ key] = amount;

	}
	
	return coat;
	
}

function scr_genUnique_chungGun(level) {

	var gun = new gun_pistol(level, -1);
	gun.spr = spr_bigPistol;
	gun.name = "Chung-Gun";

	gun.auto = true;
	gun.clipSize = 5;
	
	gun.fireRate = 15;
	gun.reloadTime = 1;
	gun.maxAimOff -= 1;
	gun.recoil -= 0.6;
	
	gun.baseDamage = 16;
	gun.damage.kin = 0;
	gun.damage.rad = 8;
	gun.damage.fire = 8;
	
	var bonusRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDam = irandom_range(bonusRange.low, bonusRange.high);
	
	repeat(bonusDam) {
	
		var key = "fire";
		
		if (scr_random_chance(45)) key = "rad";
		
		gun.damage[$ key] ++;
	
	}
	
	gun.damage.fire ++;
	
	//extra ammo
	
	var extraChance = 3 + level * 0.2;
	
	if (scr_random_chance(extraChance))  gun.clipSize ++;
	if (scr_random_chance(extraChance * 0.25))  gun.clipSize ++;
	
	//extra rad dam
	
	extraChance = 5 + level * 0.3;
	
	if (scr_random_chance(extraChance)) gun.damage.rad ++;
	if (scr_random_chance(extraChance * 0.5)) gun.damage.rad ++;
	if (scr_random_chance(extraChance * 0.25)) gun.damage.rad ++;
	
	//extra fire dam
	
	extraChance = 6 + level * 0.35;
	
	if (scr_random_chance(extraChance)) gun.damage.fire ++;
	if (scr_random_chance(extraChance * 0.5)) gun.damage.fire ++;
	if (scr_random_chance(extraChance * 0.25)) gun.damage.fire ++;
	
	//reload
	
	extraChance = 4 + level * 0.3;
	
	if (scr_random_chance(extraChance)) gun.reloadTime -= 0.05;
	if (scr_random_chance(extraChance * 0.5)) gun.reloadTime -= 0.1;
	
	return gun;
	
}

//PLANT BOSS

function scr_genUnique_botanistTie(level) {

	var tie = new tieInst(level, -1);
	
	var stats = tie.stats;
	
	tie.name = "Botanist's Tie";
	tie.spr = spr_tieChemistry;
	
	//hp and energy
	var low = 11 * max(0.5, level);
	var high = 15 * max(0.5, level);
	stats.maxHp = irandom_range_biased(low, high, LOOT_BIAS);
	
	low = 6 * max(0.5, level);
	high = 10 * max(0.5, level);
	stats.maxEnergy = irandom_range_biased(low, high, LOOT_BIAS);
	
	//melee damage
	
	var meleeDam = 1 + level div 2;
	
	var extraChance = 4 + level * 0.4;
	
	if (scr_random_chance(extraChance)) meleeDam += 1;
	if (scr_random_chance(extraChance * 0.25)) meleeDam += 1;
	if (scr_random_chance(extraChance * 0.1)) meleeDam += 1;
	
	stats.meleeDamPerc = meleeDam;
	
	//lifesteal
	
	var lifeSteal = 1 + level div 4;
	extraChance = 3 + level * 0.4;
	
	if (scr_random_chance(extraChance)) lifeSteal += 1;
	if (scr_random_chance(extraChance * 0.25)) lifeSteal += 1;
	if (scr_random_chance(extraChance * 0.1)) lifeSteal += 1;
	
	stats.meleeLifeSteal = lifeSteal;
	
	//energy regen
	
	var regen = 1 + min(level, 15) * 0.1 + max(0, level - 15) * 0.05;
	extraChance = 2 + level * 0.4;
	
	if (scr_random_chance(extraChance)) regen += 0.2;
	if (scr_random_chance(extraChance * 0.25)) regen += 0.2;
	if (scr_random_chance(extraChance * 0.1)) regen += 0.2;
	
	stats.energyRegen = regen;
	
	//return
	
	return tie;
	
}

function scr_genUnique_botanistCoat(level) {

	var coat = new coatInst(level, -1);
	coat.name = "Botanist's Coat";
	coat.spr = spr_coatChem;
	
	var stats = coat.stats;
	
	scr_genCoats_addBasicStats(coat, level, -1);
	
	//hp
	stats.maxHp = 10 + floor(level * 0.5);
	
	//resistances
	stats.meleeRes += 2 + level div 8;
	
	stats.kinRes = 5 + level div 5;
	stats.chemRes = 5 + level div 5;
	
	var extraChance = 4 + level * 0.8;
	
	if (scr_random_chance(extraChance)) stats.kinRes += 1;
	if (scr_random_chance(extraChance * 0.5)) stats.kinRes += 1;
	
	if (scr_random_chance(extraChance)) stats.chemRes += 1;
	if (scr_random_chance(extraChance * 0.5)) stats.chemRes += 1;
	
	//melee lifesteal
	
	stats.meleeLifeSteal = 1;
	
	extraChance = 2 + level * 0.7;
	
	if (scr_random_chance(extraChance)) stats.meleeLifeSteal += 1;
	if (scr_random_chance(extraChance * 0.5)) stats.meleeLifeSteal += 1;
	
	//energy regen
	stats.energyRegen = 0.5;
	
	if (scr_random_chance(extraChance)) stats.energyRegen += 0.1;
	if (scr_random_chance(extraChance * 0.5)) stats.energyRegen += 0.1;
	
	return coat;
	
}

function scr_genUnique_clippers(level) {

	var melee = new melee_cleaver(level, -1);
	melee.name = "Clippers";
	melee.spr = spr_clippers;
	
	melee.hitSounds = global.data.soundProfiles.cut;
	
	var extraChance = 5 + level * 0.8;
	
	//charges
	
	melee.maxCharges += 1;
	if (scr_random_chance(extraChance * 0.5)) melee.maxCharges += 1;
	
	//lifesteal
	
	var lifeSteal = 3 + floor(level * 0.36);
	
	if (scr_random_chance(extraChance)) lifeSteal += 1;
	if (scr_random_chance(extraChance * 0.5)) lifeSteal += 1;
	if (scr_random_chance(extraChance * 0.2)) lifeSteal += 1;
	
	melee.bonusStats.meleeLifeSteal = lifeSteal;

	//attack rate

	melee.attackRate = 2.5;

	if (scr_random_chance(extraChance * 0.8)) melee.attackRate += 0.1;
	if (scr_random_chance(extraChance * 0.5)) melee.attackRate += 0.2;
	if (scr_random_chance(extraChance * 0.2)) melee.attackRate += 0.2;
	
	//recharge
	
	if (scr_random_chance(extraChance * 0.8)) melee.rechargeTime -= 0.1;
	if (scr_random_chance(extraChance * 0.5)) melee.rechargeTime -= 0.05;
	if (scr_random_chance(extraChance * 0.2)) melee.rechargeTime -= 0.05;
	
	//kill threshold
	
	melee.killThreshold += 2;
	
	if (scr_random_chance(extraChance * 1.2)) melee.killThreshold += 1;
	if (scr_random_chance(extraChance * 0.6)) melee.killThreshold += 1;
	
	
	//damage
	
	var dam = 16 + floor(level * 0.1);
	
	scr_weapons_setBaseDamage(melee, dam, "kin");
	
	var baseDamage = melee.baseDamage;
	var damageRange = scr_weapons_calculateBonusDamage(baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	melee.damage.kin += bonusDamage;
	
	return melee;
	
}

function scr_genUnique_chungTie(level) {

	var tie = new tieInst(level, -1);
	var stats = tie.stats;
	
	tie.spr = spr_tiePyro;
	tie.name = "Chung-Tie";
	
	var low = 5 * max(0.5, level);
	var high = 9 * max(0.5, level);
	stats.maxHp = irandom_range_biased(low, high, LOOT_BIAS);
	
	low = 11 * max(0.5, level);
	high = 15 * max(0.5, level);
	stats.maxEnergy = irandom_range_biased(low, high, LOOT_BIAS);
	
	var dam = 2 + level div 7;
	var damPerc = level * 3;
	var res = 3 + level div 6;
	var resPerc = 2 + level;
	
	var guaranteed = min(dam div 2, max(1, dam div 3));
	
	scr_loot_addStat(tie, "fireDam", guaranteed);
	scr_loot_addStat(tie, "radDam", guaranteed);

	repeat(dam - guaranteed * 2) {

	    if (scr_random_chance(55)) {
	        scr_loot_addStat(tie, "fireDam", 1);
	    } else {
	        scr_loot_addStat(tie, "radDam", 1);
	    }

	}
	
	guaranteed = min(res div 2, max(1, res div 3));
	
	scr_loot_addStat(tie, "fireRes", guaranteed);
	scr_loot_addStat(tie, "radRes", guaranteed);
	
	repeat(res - guaranteed * 2) {
	
		if (scr_random_chance(55)) {
			scr_loot_addStat(tie, "fireRes", 1);	
		} else {
			scr_loot_addStat(tie, "radRes", 1);	
		}
	
	}
	
	var half = floor(damPerc * 0.5);
	var extra = 0;
	if (damPerc mod 2 != 0) extra = 1;
	
	stats.fireDamPerc = half + extra;
	stats.radDamPerc = half;
		
	half = floor(resPerc * 0.5);
	extra = 0;
	if (resPerc mod 0.5 != 0) extra = 1;
	
	stats.fireResPerc = half + extra;
	stats.radResPerc = half;
	
	var extraChance = 4 + level * 0.3;
	
	if (scr_random_chance(extraChance)) stats.fireDamPerc += 2;
	if (scr_random_chance(extraChance * 0.5)) stats.fireDamPerc += 2;
	if (scr_random_chance(extraChance * 0.25)) stats.fireDamPerc += 1;
	
	if (scr_random_chance(extraChance *  0.8)) stats.fireDam ++;
	if (scr_random_chance(extraChance *  0.2)) stats.fireDam ++;
	
	extraChance = 3 + level * 0.25;
	
	if (scr_random_chance(extraChance)) stats.radDamPerc += 2;
	if (scr_random_chance(extraChance * 0.5)) stats.radDamPerc += 2;
	if (scr_random_chance(extraChance * 0.25)) stats.radDamPerc += 1;
	
	if (scr_random_chance(extraChance *  0.8)) stats.radDam ++;
	if (scr_random_chance(extraChance *  0.2)) stats.radDam ++;
	
	return tie;
	
}

//ROBOT BOSS

function scr_genUnique_electronGun(level) {
	
	var gun = new gun_shotgun(level, -1);
	
	gun.name = "Electron Gun";
	gun.shootSounds = global.data.soundProfiles.emp;
	
	gun.blastSpread -= 3;
	gun.blastProjectiles += 6;
	gun.clipSize = 1;
	gun.reloadTime = 1.9;
	gun.range += 120;
	gun.fireRate = 99;
	
	gun.baseDamage = 9;
	gun.damage.kin = 0;
	gun.damage.elec = gun.baseDamage;
	
	var damageRange = scr_weapons_calculateBonusDamage(gun.baseDamage, level);
	var bonusDamage = irandom_range(damageRange.low, damageRange.high);
	
	gun.damage.elec += bonusDamage;
	
	if (level >= 4) {
	
		bonusDamage = 1 + level div 6;
		
		gun.damage.rad = bonusDamage;
	
	}
	
	//extras
	
	var extraChance = 4 + level * 0.4;
	
	if (scr_random_chance(extraChance)) gun.damage.elec ++;
	if (scr_random_chance(extraChance * 0.25)) gun.damage.elec ++;
	if (scr_random_chance(extraChance * 0.1)) gun.damage.elec ++;
	
	if (scr_random_chance(extraChance * 0.2)) gun.damage.rad ++;
	if (scr_random_chance(extraChance * 0.1)) gun.damage.rad ++;
	
	if (scr_random_chance(extraChance)) gun.reloadTime -= 0.05;
	if (scr_random_chance(extraChance * 0.5)) gun.reloadTime -= 0.05;
	if (scr_random_chance(extraChance * 0.25)) gun.reloadTime -= 0.05;
	if (scr_random_chance(extraChance * 0.1)) gun.reloadTime -= 0.025;
	
	if (scr_random_chance(extraChance * 0.25)) gun.blastProjectiles ++;
	if (scr_random_chance(extraChance * 0.05)) gun.blastProjectiles ++;
	
	return gun;
	
}

function scr_genUnique_securityShield(level) {

	var melee = new melee_shieldAndBaton(level, -1);
	melee.spr = spr_towerShield;
	melee.name = "Security Shield";
	
	var stats = melee.bonusStats;
	var damage = melee.damage;

	//defense and resistance
	var da = 22 + floor(level * 0.5);
	
	stats.da = da;
	
	var kinRes = 7 + max(0, level - 5);
	stats.kinRes = kinRes;

	var resPool = ["fireRes","chemRes","elecRes","radRes"];
	var resTypes = [];
	var typeAmount = 2;
		
	repeat(typeAmount) {
		
		var type = scr_randomElementRemove(resPool);
		array_push(resTypes, type);
	
		var resMin = 2 + floor(level * 0.4);
		var resMax = resMin + 2;
		var res = irandom_range(resMin, resMax);
		
		stats[$ type] = res;
	
	}
		
	//damage
	var damTypes = ["kin"];
	
	if (level > 3) {

		damTypes = [];

		repeat(4) { array_push(damTypes, "kin"); }
		repeat(1) { array_push(damTypes, "fire"); }
		repeat(1) { array_push(damTypes, "chem"); }
		repeat(2) { array_push(damTypes, "elec"); }
		repeat(1) { array_push(damTypes, "rad"); }
		
	}
	
	var damType = scr_randomElement(damTypes);
	
	var range = scr_weapons_calculateBonusDamage(melee.baseDamage, level, 1.1);
	var bonusDam = irandom_range(range.low, range.high);
	
	damage[$ damType] += bonusDam;
	
	//shields
	var shields = 2 + level div 12;
	
	stats.maxShield = shields;
	
	//extra
	var extraChance = 2 + level * 0.3;
	
	if (scr_random_chance(extraChance)) stats.maxShield ++;
	if (scr_random_chance(extraChance * 0.4)) stats.maxShield ++;
	
	extraChance = 4 + level * 0.4;
	
	if (scr_random_chance(extraChance)) stats.da += 2;
	if (scr_random_chance(extraChance * 0.5)) stats.da += 2;
	if (scr_random_chance(extraChance * 0.25)) stats.da += 2;
	
	if (scr_random_chance(extraChance)) damage.kin += 1;
	if (scr_random_chance(extraChance * 0.5)) damage.kin += 2;
	if (scr_random_chance(extraChance * 0.25)) damage.kin += 3;
	
	return melee;
	
}

function scr_genUnique_this(level) {

	var device = new deviceInst(level, -1);
	var stats = device.stats;
	
	device.name = "This";
	device.spr = spr_shieldGenerator;
	
	stats.maxShield = 2 + level div 30;
	
	stats.shieldRegenDelay = -0.1 - ((min(level, 30) div 6) + (max(0, level - 30) div 9)) * 0.01;
	
	var dam = 2 + level;
	var guar = 0;
	
	if (dam >= 4) guar = max(2, floor(dam * 0.3));

	var remaining = max(0, dam - guar * 2);
	
	stats.radDamPerc = guar;
	stats.elecDamPerc = guar;
	
	repeat(remaining) {
		
		if (scr_random_chance(50)) {
			
			stats.radDamPerc ++;
			
		} else {
			
			stats.elecDamPerc ++;
			
		}
		
	}
	
	//extras
	var extraChance = 4 + level * 0.3;
	
	if (scr_random_chance(extraChance)) stats.maxShield ++;
	if (scr_random_chance(extraChance * 0.25)) stats.maxShield ++;
	
	if (scr_random_chance(extraChance)) stats.shieldRegenDelay -= 0.04;
	if (scr_random_chance(extraChance * 0.5)) stats.shieldRegenDelay -= 0.04;
	if (scr_random_chance(extraChance * 0.25)) stats.shieldRegenDelay -= 0.04;
	
	return device;
	
}

function scr_genUnique_that(level) {

	var device = new deviceInst(level, -1);
	var stats = device.stats;
	
	device.name = "That";
	device.spr = spr_shieldGenerator;
	
	stats.maxShield = 2 + level div 30;
	
	stats.shieldRegenDelay = -0.1 - ((min(level, 30) div 6) + (max(0, level - 30) div 9)) * 0.01;
	
	stats.meleeDamPerc = 2 + level div 2;
	stats.da = 10 + level div 3;
	
	var extras = level div 4;
	
	repeat(extras) {
		
		if (scr_random_chance(50)) {
			
			stats.meleeDamPerc ++;
			
		} else {
			
			stats.da ++;
			
		}
		
	}
	
	//extras
	var extraChance = 4 + level * 0.3;
	
	if (scr_random_chance(extraChance)) stats.maxShield ++;
	if (scr_random_chance(extraChance * 0.25)) stats.maxShield ++;
	
	if (scr_random_chance(extraChance)) stats.shieldRegenDelay -= 0.04;
	if (scr_random_chance(extraChance * 0.5)) stats.shieldRegenDelay -= 0.04;
	if (scr_random_chance(extraChance * 0.25)) stats.shieldRegenDelay -= 0.04;
	
	return device;
	
}

function scr_genUnique_startrooperGun(level) {

	var gun = new gun_laser(level, -1);
	
	var stats = gun.bonusStats;
	var damage = gun.damage;
	
	gun.name = "Startrooper Gun";
	gun.spr = spr_startrooperGun;
	gun.auto = false;
	gun.projSprite = spr_startrooperLaser;
	gun.projImageSpeed = 0;
	gun.range = 1400;
	
	gun.minAimOff = 5.4;
	gun.maxAimOff = 13.8;
	gun.recoil = 3.22;
	gun.stability = 0.08;
	
	gun.clipSize = 100;
	gun.reloadTime = 4.2;
	gun.fireRate = 7;
	
	stats.oa = -20;
	
	damage.kin = 5;
	damage.rad = 4;
	damage.fire = 4;
	
	var baseDamage = gun.baseDamage;
	var range = scr_weapons_calculateBonusDamage(baseDamage, level, 1.2);
	var bonusDamage = irandom_range(range.low, range.high);
	
	repeat (bonusDamage) {

		var types = ["kin"];

		if (damage.fire < damage.kin - 1) array_push(types, "fire");
		if (damage.rad < damage.kin - 1) array_push(types, "rad");

		var type = scr_randomElement(types);
		damage[$ type] += 1;

	}
	
	var extraChance = 4 + level * 0.3;
	
	if (scr_random_chance(extraChance)) damage.kin ++;
	if (scr_random_chance(extraChance * 0.5)) damage.kin ++;
	if (scr_random_chance(extraChance * 0.25)) damage.kin ++;
	
	if (scr_random_chance(extraChance)) stats.oa += 2;
	if (scr_random_chance(extraChance * 0.5)) stats.oa += 2;
	if (scr_random_chance(extraChance * 0.25)) stats.oa += 2;
	
	if (scr_random_chance(extraChance * 0.5)) gun.fireRate += 0.2;
	if (scr_random_chance(extraChance * 0.2)) gun.fireRate += 0.2;
	
	if (scr_random_chance(extraChance * 0.6)) gun.reloadTime -= 0.1;
	if (scr_random_chance(extraChance * 0.3)) gun.reloadTime -= 0.1;
	if (scr_random_chance(extraChance * 0.1)) gun.reloadTime -= 0.1;
	
	return gun;

}