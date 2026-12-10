// Inherit the parent event
event_inherited();

if (!instance_exists(owner)) {
	
	instance_destroy();
	
	exit;
	
}

x = owner.x;
y = owner.y - 280;

depth = owner.depth;

image_xscale += 0.0222;
image_yscale += 0.0222;

if (image_xscale > 2) {

	image_xscale = 1;
	image_yscale = 1;
	
}