effScale  = min(scale, maxScale);
alpha -= fade;
fade += fadePlus;

draw_set_colour(c_white);
draw_set_alpha(alpha);
draw_circle(x, y, effScale, false);
draw_set_alpha(1);

if (alpha <= 0 or scale <= 0) instance_destroy();