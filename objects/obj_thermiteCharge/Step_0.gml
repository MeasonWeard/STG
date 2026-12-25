event_inherited();

tick--;

if (instance_exists(owner)) {

	if (armed and owner.alternateUse) tick = 0;
	
}

if (tick <= 0) {

	var ex = scr_effects_explosion(x, y, 8);
	ex.damage = damage;
	ex.faction = faction;
	ex.irradiateChance = irradiateChance;
	ex.irradiateDamage = irradiateDamage;
	
	var burn = instance_create_layer(x, y, "Instances", obj_burningGround);
	burn.caster = owner;
	burn.source = owner;
	burn.damage = flameDamage;
	burn.life = life;
	burn.faction = faction;
	burn.radius = burnRadius;
	burn.image_xscale = 2.2;
	burn.image_yscale = 2.2;
	
	if (is_struct(overload)) {
		
		var ol = instance_create_layer(x, y, "Instances", obj_overload);
		
		ol.faction = overload.faction;
		ol.projectiles = overload.projectiles;
		ol.damage = overload.damage;
	
	}
	
	instance_destroy();

}

if (tick < 210) {
	sprite_index = spr_thermiteChargeArmed;
	armed = true;
}