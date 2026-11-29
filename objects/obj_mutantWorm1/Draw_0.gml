if (instance_exists(target)) {

	if (target.x < x) {
		image_xscale = -1;
	} else {
		image_xscale = 1;
	}
	
}

draw_self();