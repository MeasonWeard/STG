if (tick <= 0 or !instance_exists(owner)) {
	
	instance_destroy(); 
	exit;
	
}


if (owner.hp < prevHp or owner.shield < prevShield) {
	
	var dam = owner.mostRecentDamage;
	
	var validDam = dam.type == damageTypes.melee or dam.type == damageTypes.projectile;

	if (!validDam and dam.kin > 0) validDam = true;
	
	if (validDam) {

		var playSound = false;

		if (maxShieldRegen > 0) {
			owner.shield ++;
			maxShieldRegen --;
			playSound = true;
		}
	
		if (kinDamPerc < maxKinDamPerc) {
	
			kinDamPerc = min(maxKinDamPerc, kinDamPerc + kinDamPerHit);
		
			var effKinDam = round(kinDamPerc);
		
			scr_char_addStatMod(owner, "kinDamPerc", effKinDam, tick, "kineticCaptureKinDamPerc");
		
			rings = max(1, ceil(effKinDam * 0.5));
			
			playSound = true;
		
		}
	
		scr_char_addStatMod(owner, "spd", moveSpd, 120, "kineticCaptureSpd");
		
		scr_audio_playSoundAt(snd_kineticCaptureHit, x, y);
		if (playSound) scr_audio_playSoundAt(snd_kineticCaptureHit, x, y);
		
	}
	
}

prevHp = owner.hp;
prevShield = owner.shield;

tick --;