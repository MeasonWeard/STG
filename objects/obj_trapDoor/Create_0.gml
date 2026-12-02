event_inherited();

image_speed = 0;

spawnMin = 2;
spawnMax = 4;
spawnAmount = 0;

state = "closed";

celiaChance = 15;
fourGunsChance = 5;

spawn = function() {

	spawnAmount = irandom_range(spawnMin, spawnMax);
	state = "opening";
	
}

if (instance_number(obj_trapDoorController) == 0) instance_create_layer(x, y, "Instances", obj_trapDoorController);

with (obj_trapDoorController) {

	array_push(doors, other);
	
}