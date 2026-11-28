function scr_genUnique_funnyHammer(level){

	var hammer = scr_genMelee_hammer(level, -1);

	hammer.attackRate = 4;
	hammer.name = "Funny Hammer";
	
	return hammer;

}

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
	
	var regen = 1 + level * 0.1;
	extraChance = 2 + level * 0.4;
	
	if (scr_random_chance(extraChance)) regen += 0.2;
	if (scr_random_chance(extraChance * 0.25)) regen += 0.2;
	if (scr_random_chance(extraChance * 0.1)) regen += 0.2;
	
	stats.energyRegen = regen;
	
	//return
	
	return tie;
	
}	