depth = layers.effects;

var rr = range * 0.5;

var p = draw_get_circle_precision();
draw_set_circle_precision(42);

draw_set_alpha(0.8);
draw_set_colour(#99274E);
draw_circle(xx -1, yy - 1, rr, true);
draw_set_colour(#522D99);
draw_circle(xx, yy, rr, true);
draw_set_colour(#CE356A);
draw_set_alpha(0.08);
draw_circle(xx, yy, rr, false);

draw_set_alpha(1);
draw_set_circle_precision(p);