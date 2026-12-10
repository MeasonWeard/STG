draw_self();

var col = delay > 0 ? c_white: c_red;

if (triggered) {

	if (col == c_white) {
		col = c_red;
	} else {
		col = c_white;
	}
	
}

draw_set_colour(col);
draw_circle(x, y, charDist, true);