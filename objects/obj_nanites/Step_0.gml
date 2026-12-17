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

    owner.hp -= damage;

    scr_ui_damageNumbers(damage, owner);

}