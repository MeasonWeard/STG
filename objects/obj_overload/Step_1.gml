equippedWeapon.damage = damage;

if (projectiles > 0) {

	var angle = 360 / projectiles;
	var startDir = random(360);

	for (var i = 0; i < projectiles; i++) {

		var dir = startDir + angle * i;
		var proj = scr_projectiles_shootNeutral(x, y, dir, spd, range);

		if (instance_exists(proj)) {

			proj.damage = damage;
			proj.faction = faction;
			proj.sprite_index = spr_spiderBullet;
			proj.image_speed = 0;

		}

	}

}

instance_destroy();