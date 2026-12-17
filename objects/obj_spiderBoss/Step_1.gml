// Inherit the parent event
event_inherited();

if (extraSkillsSetup) {

	extraSkillsSetup = false;
	
	//mines
	
	mineDamage = new damageProfile();
	
	mineDamage.kin = 16 + level * 1.4;
	mineDamage.rad = 16 + level * 1.4;
	mineDamage.elec = 16 + level * 1.4;
	
	mineDamage = scr_stats_calculateSkillDamage(self, mineDamage, ["kin", "rad", "elec"]);
	
	mines = 8 + level mod 4;
	maxMines = 18 + level mod 3;
	
	//electric balls
	electricBallDamage = new damageProfile();
	electricBallDamage.elec = 30;
	electricBallRadius = 112 + min(level, 20) * 0.8 + max(0, level - 20) * 0.32;
	
	electricBallDamage = scr_stats_calculateSkillDamage(self, electricBallDamage, ["elec"]);
	
}

//auro farming (regen shields but don't fight)
if (phase == "farming") {
	
	if (auraFarmingTick > 0) {

		auraFarmingTick--;

		if (!instance_exists(auraEffect)) {
			auraEffect = instance_create_layer(x, y, "Instances", obj_robotBossCharge);
			auraEffect.owner = self;
		}

		if (auraShieldRegenTick > 0) {
		
			auraShieldRegenTick--;
		
		} else {
	
			auraShieldRegenTick = auraShieldRegenTime;
			shield = min(maxShield, shield + 2);
		
			var heal = max(1, floor(maxHp * 0.00005) + 1);
			var recharge = rechargeAmount;
		
			if (scr_random_chance(10)) {
				heal ++;
				recharge ++;
			}
		
			scr_char_heal(self, heal);
			scr_char_rechargeEnergy(self, recharge);
	
		}
	
		//wake up
		if (hp < startedFarmingWithHp - 100) {
		
			auraFarmingTick = 0;
		
		}
	
	} else {
	
		phase = "normal";
	
		if (instance_exists(auraEffect)) {
			instance_destroy(auraEffect);
		}
	
	}

}