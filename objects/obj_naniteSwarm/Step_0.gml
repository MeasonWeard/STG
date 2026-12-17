if (checkTick == 0) {

	chars = [];

	with (obj_char) {

		if (faction == other.faction) continue;

		array_push(other.chars, self);

	}

	checkIndex = 0;
	checkAmount = ceil(array_length(chars) / checkInterval);

}

//process characters
var len = array_length(chars);
var endIndex = min(len, checkIndex + checkAmount);
var radiusSquared = radius * radius;

for (var i = checkIndex; i < endIndex; i++) {

	var char = chars[i];

	if (!instance_exists(char)) continue;

	//distance check
	var dx = char.x - x;
	var dy = char.y - y;

	if (dx * dx + dy * dy > radiusSquared) continue;

	//apply effect
	var hasVar = variable_instance_get(char, "naniteFire");
	
	if (hasVar == undefined) {
		var nan = instance_create_layer(char.x, char.y, "Instances", obj_nanites);
		nan.owner = char;
		nan.damage = damage;
	}

	//apply resistance debuff here
	scr_char_addStatMod(char, "fireRes", -reduction, 360, "naniteFire");
	scr_char_addStatMod(char, "chemRes", -reduction, 360, "naniteChem");
	scr_char_addStatMod(char, "radRes", -reduction, 360, "naniteRad");
	
}

checkIndex = endIndex;

checkTick++;

if (checkTick >= checkInterval) checkTick = 0;