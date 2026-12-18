if (!instance_exists(owner)) {
	instance_destroy();
	exit;
}

var hasVar = variable_instance_get(owner, "naniteFire");

if (hasVar == undefined) {
	instance_destroy();
	exit;
}

var h = owner.sprite_height;

x = owner.x;
y = owner.y - h * 0.5;

depth = owner.depth -1;

image_xscale = choose(-1, 1);
image_yscale = choose(-1, 1);
image_angle = irandom_range(0, 359);

var hpFactor = power(owner.maxHp / 100, 0.5);
var rate = max(1 / 210, hpFactor / 210);

damTick += rate;

while (damTick >= 1) {

    damTick -= 1;

	var boss = scr_char_hasTag(owner, "boss");
	var alert = false;

	if (boss) {

		owner.hp -= damage;
		scr_ui_damageNumbers(damage, owner);
		alert = true;

	} else {
		
		var half = ceil(owner.maxHp * 0.5);
		var actualDam = clamp(owner.hp - half, 0, damage);

		if (actualDam > 0) {

		    owner.hp -= actualDam;
		    scr_ui_damageNumbers(actualDam, owner);
			alert = true;

		}
		
	}
	
	if (!owner.alert) {
		
		if (variable_instance_exists(owner, "standardAI") and owner.standardAI == true) {
	
				owner.alert = true;
			
				if (variable_instance_exists(owner, "alertAllies") and owner.alertAllies == true) {
					scr_ai_alertAllies(owner, owner.detectionDist * 0.5);
				}
	
		}
	
	}

}