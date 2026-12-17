var alpha = 0.3 + sin(current_time * 0.005) * 0.05;

if (fade > -1) {

	alpha = clamp(fade / 120, 0, 0.4);
	
}

var t = 0.5 + sin(current_time * 0.003) * 0.5;
var col = merge_colour(#222309, #252825, t);

var pres = draw_get_circle_precision();

draw_set_circle_precision(72);
draw_set_colour(col);
draw_set_alpha(alpha);

draw_circle(x, y, radius, false);

draw_set_circle_precision(pres);

draw_set_alpha(1);