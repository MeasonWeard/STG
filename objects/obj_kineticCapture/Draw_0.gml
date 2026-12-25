var def = draw_get_circle_precision();
draw_set_circle_precision(28);

if (maxShieldRegen > 0) {

	var innerRings = irandom_range(1, 3);
	var extra = irandom_range(-2, 2);
	
	draw_set_alpha(0.2);
	
	draw_set_colour(c_white)
	
	draw_circle(x, y, ringMinRad - 10 + extra, false);
	
	var col = choose(c_blue, c_purple);
	draw_set_colour(col);
	
	for (var i = 0; i < innerRings; i++) {

		var rad = ringMinRad - 10 + ringRad * i + extra;
	
		var extraExtra = irandom_range(-1, 1);
	
		draw_set_alpha(0.62);
		draw_circle(x, y, rad, true);
		
		draw_set_alpha(0.26);
		draw_circle(x, y, rad + extraExtra, true);
	
	}
	
}

draw_set_colour(c_yellow);

extraRad += 0.2;
if (extraRad > 4) extraRad = 0;

colTick = (colTick + 0.1) mod (2 * pi);

var col = merge_colour(#FFFA00, #FFB200, (sin(colTick) + 1) * 0.5);
draw_set_colour(col);

for (var i = 0; i < rings; i++) {

	var rad = ringMinRad + ringRad * i + extraRad;
	
	draw_set_alpha(0.85);
	draw_circle(x, y, rad, true);
	
	draw_set_alpha(0.45);
	draw_circle(x, y, rad + 1, true);
	
}

draw_set_circle_precision(def);
draw_set_alpha(1);