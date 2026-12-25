if (tick <= 0 or !instance_exists(owner)) {
	
	instance_destroy(); 
	exit;
	
}

x = owner.x;
y = owner.y;

if (owner.hp < prevHp) {

	if (maxShieldRegen > 0) {
		owner.shield ++;
		maxShieldRegen --;
	}
	
	if (kinDamPerc < maxKinDamPerc) {
	
		kinDamPerc = min(maxKinDamPerc, kinDamPerc + kinDamPerHit);
		
		scr_char_addStatMod(owner, "kinDamPerc", kinDamPerc, tick, "kineticCaptureKinDamPerc");
		
	}
	
	scr_char_addStatMod(owner, "spd", moveSpd, 120, "kineticCaptureSpd");
	
}

prevHp = owner.hp;

tick --;