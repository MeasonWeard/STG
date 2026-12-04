event_inherited();

boss = true;

//charName = scr_names_alienBoss(level);

tags = ["bio", "boss"];
bloodCol = c_purple;

bulletHitFunc = scr_effects_bulletHitFlesh;
deathFunc = scr_char_fleshExplosion;

gun1 = new gun_bigAlienSpit(1, 1);
gun1.range += 460;
scr_weapons_collectWeapon(self, gun1, true);

mw = new melee_alienSlap(1, 1);
scr_weapons_collectWeapon(self, mw, false);

sprites = {

	up: spr_alienBoss,
	down: spr_alienBoss,
	left: spr_alienBoss,
	right: spr_alienBoss,
	death: spr_alienBoss,
	spawn: spr_alienBoss
	
}

//stats
baseStats.maxHp = 6000;

baseStats.kinRes = 1;
baseStats.chemRes = 1;
baseStats.fireRes = 1;
baseStats.elecRes = 1;
baseStats.radRes = 10;

baseStats.da += 15;
baseStats.oa += 10;

baseStats.hpRegen += 1.5;

baseStats.kinDam += 3;
baseStats.chemDam += 4;

baseStats.chemDamPerc += 20;
baseStats.kinDamPerc += 20;

baseStats.spd -= 0.5; 

levelUpFunc = function() {

	if (level >= 2) baseStats.maxHpPerc += 11;
	
	if (level mod 10 == 0) {
		
		baseStats.kinDam += 1;
		baseStats.chemDam += 2;
		
	}
	
	if (level mod 2 == 0) {
	
		baseStats.projRes += 1;
	
	}
	
	if (level mod 3 == 0) {
	
		baseStats.meleeRes ++;
	
	}
	
	if (level mod 4 == 0) {
	
		baseStats.oa ++;
		baseStats.da ++;
	
	}
	
	if (level mod 5 == 0) {
	
		baseStats.kinRes += 1;
		baseStats.chemRes += 1;
		baseStats.fireRes += 1;
		baseStats.elecRes += 1;
		baseStats.radRes += 1;
	
	}

	baseStats.chemDamPerc += 12;
	baseStats.kinDamPerc += 12;
	
	baseStats.radResPerc += 4;
	
	baseStats.oa ++;
	baseStats.da ++;
	
	baseStats.hpRegen += 0.1;
	
	newEggsTime = max(400, newEggsTime - 15);
	maxEnemies = min(32, maxEnemies + 1);
	extraEggChance = min(40, extraEggChance + 1);
	
}

eggs = 0;
eggTimer = 20;
eggTime = 24;
extraEggChance = 5;
eggsPerCycle = 3;
newEggsTimer = 300;
newEggsTime = 900;
maxEnemies = 12;

orbs = 0;

standardAI = false;

chooseDestTimer = 0;
destX = 0;
destY = 0;

createOrb = function() {

	orbs ++;
	
	var dam = new damageProfile();
	dam.rad = 12 + (level - 1) * 2;
	dam = scr_stats_calculateSkillDamage(self, dam, ["rad"]);
	
	var irr = new damageProfile();
	irr.rad = 3 + ceil(level * 0.75);
	irr = scr_stats_calculateSkillDamage(self, irr, ["rad"]);

	var orb = instance_create_layer(x, y, "Instances", obj_radOrb);
	orb.damage = dam;
	orb.irradiateDamage = irr;
	orb.owner = self;
	orb.faction = faction;
	
	orb.radius += level * 5;
	orb.freq += level * 0.025;
	orb.irradiateChance += level * 0.65;
	
	if (orb.radius > 520) orb.radius = 520;
	if (orb.freq > 2.25) orb.freq = 2.25;
	if (orb.irradiateChance > 36) orb.irradiateChance = 36;
	
}

minData = 1600;
maxData = 1760;

lootChance = 100;
lootAmount = 4;
lootMaxRarity = 6;
lootImproveChance = 50;