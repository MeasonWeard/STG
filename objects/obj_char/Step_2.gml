event_inherited();

//equippedWeapon = weapons[weaponIndex].weapon;
//equippedWeaponStats = weapons[weaponIndex].stats;

//gun
if (is_instanceof(equippedWeapon, gunInst) and is_struct(equippedWeaponStats)) {

	var gun = equippedWeapon;
	
    gun.fireTick--;

    if (gun.fireTick < 0) gun.fireTick = 0;

    gun.aimOff = max(equippedWeaponStats.minAimOff, gun.aimOff - equippedWeaponStats.stability);

    //reload
    if (gun.reload > 0) {
		
        gun.reload -= reloadSpeed;

        if (gun.reload <= 0) {
			
			gun.reload = 0;
			gun.fireTick = 0;
			
            gun.ammo = equippedWeaponStats.clipSize;
			
			if (variable_instance_exists(self, "shootDelayMin") and variable_instance_exists(self, "shootDelayMax")) {
				shootDelayTick = irandom_range(shootDelayMin, shootDelayMax);
			}
			
        }
		
    }
	
}

//melee weapons
if (is_instanceof(equippedWeapon, meleeInst) and is_struct(equippedWeaponStats)) {

	var melee = equippedWeapon;

	melee.attackTick --;
	
	if (melee.attackTick < 0) melee.attackTick = 0;
	
	if (melee.recharge > 0) melee.recharge -= meleeRechargeSpeed;
	
	if (melee.recharge <= 0) {
		melee.recharge = 0;
		melee.charges = equippedWeaponStats.maxCharges;
	}
	
}

meleeCooldown = max(0, meleeCooldown - 1);

//skills
if (is_struct(skills.skill1)) skills.skill1.tick();
if (is_struct(skills.skill2)) skills.skill2.tick();
if (is_struct(skills.skill3)) skills.skill3.tick();
if (is_struct(skills.skill4)) skills.skill4.tick();

//hash cell
if (movedThisStep) {

	var cell = scr_hash_getCellAt(x, y);

	var newCellX = cell.xx;
	var newCellY = cell.yy;

	if (newCellX != hashCellX or newCellY != hashCellY) {
	
		scr_hash_remove(global.stageController.charHash, id, hashCellX, hashCellY);
	
		hashCellX = newCellX;
		hashCellY = newCellY;
	
		scr_hash_add(global.stageController.charHash, id, hashCellX, hashCellY);

		nearbyEnv = scr_hash_getNearbyCell(
			global.stageController.envHash,
			hashCellX,
			hashCellY
		);
		
		scr_hash_updateHashKeys(charHashKeys, hashCellX, hashCellY);
		
	}
	
}

//depopulate melee hit immunity
var len = array_length(meleeHitList) - 1;

for (var i = len; i >= 0; i--) {

    var entry = meleeHitList[i];

    if (!instance_exists(entry)) {
        array_delete(meleeHitList, i, 1);
        continue;
    }

}

//damage and death
if (hp < prevHp) {

	damageFlash = 2;
	
} else {

	damageFlash = max(0, damageFlash - 1);
	
}

if (shield < prevShield) {

	shieldFlash = 3;
	
} else {

	shieldFlash = max(0, shieldFlash - 1);
	
}

if (hp <= 0) {

	if(is_callable(deathFunc)) {
		
		deathFunc(self);
		
	} else {
		
		var gib = instance_create_layer(x, y, "Instances", obj_gib);
		gib.sprite_index = sprites.death;
		gib.disappear = gibDisappears;
		gib.image_xscale = image_xscale;
		gib.image_yscale = image_yscale;
		
	}
	
	var snd = scr_audio_randomSoundFromProfile(deathSounds);
	if (snd != undefined) audio_play_sound_at(snd, x, y, 0, MIN_FALLOFF, MAX_FALLOFF, FALLOFF_FACTOR, false, 0);
	
	if (instance_exists(global.player) and id == global.player.id) {
	
		if (instance_exists(global.runController)) global.runController.gameState = "fail";
	
	}
	
	instance_destroy();
	
}

//health, energy and shield regen

if (hp > 0) {

	var amount;

	if (finalStats.hpRegen > 0) {
		
		hpRegenCounter += finalStats.hpRegen / 60;
	

		amount = floor(hpRegenCounter);

		hp += amount;
		hpRegenCounter -= amount;
	
	}

	if (finalStats.energyRegen > 0) {

		energyRegenCounter += finalStats.energyRegen / 60;

		amount = floor(energyRegenCounter);

		energy += amount;
		energyRegenCounter -= amount;
	
	}
	
	if (finalStats.maxShield > 0 and finalStats.shieldRegen > 0 and shield < maxShield and hurtTick <= 0) {
	
		shieldRegenCounter += finalStats.shieldRegen / 60;
		
		var regens = floor(shieldRegenCounter);
		
		if (regens > 0) {
		
			var remainder = max(0, shieldRegenCounter - regens);
			shield = min(maxShield, shield + regens);
			
			shieldRegenCounter = shield >= maxShield ? 0 : remainder;
		
		}
		
	}
	
	if (hurtTick > 0) {
		
		shieldRegenCounter = 0;		
		hurtTick --;
		
	}

}

//packs regen
if (stats.maxStimPacks > 0 and stats.stimPackRegen > 0 and stimPacks < stats.maxStimPacks) {

	stimPackRecharge += stats.stimPackRegen;
	
	if (stimPackRecharge >= 3600) {
		stimPackRecharge = 0;
		stimPacks++;
	}
	
}

if (stimPacks == stats.maxStimPacks) stimPackRecharge = 0;

if (stats.maxEnergyPacks > 0 and stats.energyPackRegen > 0 and energyPacks < stats.maxEnergyPacks) {

	energyPackRecharge += stats.energyPackRegen;
	
	if (energyPackRecharge >= 3600) {
		energyPackRecharge = 0;
		energyPacks++;
	}
	
}

if (energyPacks == stats.maxEnergyPacks) energyPackRecharge = 0;

//cap health and energy
if (hp > maxHp) hp = maxHp;
if (energy > maxEnergy) energy = maxEnergy;

//pet
if (pet and is_real(life) and !spawning) {

	life -= FRAME_TIME;
	
	if (life <= 0) {
		hp = 0;	
	}
	
}

//constant funcs
var constLen = array_length(constantFuncs);

if (constLen > 0) {

	for(var i = 0; i < constLen; i++) {
	
		var func = constantFuncs[i];
		
		if (!is_callable(func)) continue;
		
		func(self);
	
	}
	
}

prevShield = shield;
prevHp = hp;
alternateUse = false;
