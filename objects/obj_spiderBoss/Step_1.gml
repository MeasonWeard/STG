// Inherit the parent event
event_inherited();

if (mineSetup) {

	mineSetup = false;
	
	mineDamage = new damageProfile();
	
	mineDamage.kin = 16 + level * 1.4;
	mineDamage.rad = 16 + level * 1.4;
	mineDamage.elec = 16 + level * 1.4;
	
	mineDamage = scr_stats_calculateSkillDamage(self, mineDamage, ["kin", "rad", "elec"]);
	
	mines = 8 + level mod 4;
	maxMines = 18 + level mod 3;
	
}

//auro farming (regen shields but don't fight)
if (auraFarmingTick > 0) {

	auraFarmingTick--;

	alert = false;
	standardAI = false;
	
	xspd = 0;
    yspd = 0;

	if (auraShieldRegenTick > 0) {
		
		auraShieldRegenTick--;
		
	} else {
	
		auraShieldRegenTick = auraShieldRegenTime;
		shield = min(maxShield, shield + 2);
		
		var heal = max(1, floor(maxHp * 0.0001) + 1);
		
		scr_char_heal(self, heal);
	
	}
	
	//wake up
	if (hp < teleportedWithHp - 100) {
		
		auraFarmingTick = 0;
		
	}
	
} else {
	
	standardAI = true;
	
}