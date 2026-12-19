if (!instance_exists(owner)) {

	instance_destroy();
	exit;
	
}

spr = owner.sprite_index;
subimage = owner.image_index;

if (regen > 0) {

	if (regenTick > 0) {
	
		regenTick --;
	
	} else {
	
		regenTick = regenTime;
		regen --;
		
		owner.shield = min(owner.maxShield, owner.shield + 1);

		regenFlash = 12;
	
	}
	
}

var hasVar = variable_instance_get(owner, "redoxElecDamPerc");

if (hasVar == undefined) instance_destroy();