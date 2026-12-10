event_inherited();

depth = layers.ground;

owner = noone;
faction = undefined;

charHash = global.stageController.charHash;
charHashKeys = array_create(9);

var cell = scr_hash_getCellAt(x, y);
var hashCellX = cell.xx;
var hashCellY = cell.yy;
	
scr_hash_updateHashKeys(charHashKeys, hashCellX, hashCellY);
	
charCheck = (instance_number(obj_mine) - 1) mod 16;
charDist = 142;

delay = 120;
expDelay = 38;
triggered = false;

image_speed = 0;

detonate = function() {

	var ex = scr_effects_explosion(x, y, 30);
	ex.radius = charDist + 96;
	ex.faction = faction;
	ex.damage = damage;
	
	instance_destroy();
	
}

damage = undefined;