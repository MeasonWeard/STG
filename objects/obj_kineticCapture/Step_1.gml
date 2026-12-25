if (!instance_exists(owner)) exit;

if (setup) {

	setup = false;
	tick = duration * 60;
	
	prevHp = owner.hp;
	prevShield = owner.shield;
	
	scr_char_addStatMod(owner, "kinRes", kinRes, tick, "kineticCaptureKinRes");
	
	ringMinRad = max(owner.sprite_height, owner.sprite_width) * 0.55 + 12;
	
}