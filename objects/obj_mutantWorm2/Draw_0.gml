if (instance_exists(target)) {

	if (target.x < x) {
		image_xscale = -1.5;
	} else {
		image_xscale = 1.5;
	}
	
}

draw_self();