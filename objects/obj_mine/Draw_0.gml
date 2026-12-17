draw_self();

var col = delay > 0 ? c_white: c_red;

if (triggered) {

	col = (current_time div 30) mod 2 == 0 ? c_yellow : c_red;
	
}

draw_set_colour(col);
draw_circle(x, y, charDist, true);