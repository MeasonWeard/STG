if (tick <= 0 or !instance_exists(owner)) {
	
	instance_destroy(); 
	exit;
	
}


if (owner.hp < prevHp) {

	if (maxShieldRegen > 0) {
		owner.shield ++;
		maxShieldRegen --;
	}
	
	if (kinDamPerc < maxKinDamPerc) {
	
		kinDamPerc = min(maxKinDamPerc, kinDamPerc + kinDamPerHit);
		
		scr_char_addStatMod(owner, "kinDamPerc", kinDamPerc, tick, "kineticCaptureKinDamPerc");
		
		rings = max(1, ceil(kinDamPerc * 0.5));
		
	}
	
	scr_char_addStatMod(owner, "spd", moveSpd, 120, "kineticCaptureSpd");
	
}

prevHp = owner.hp;

tick --;