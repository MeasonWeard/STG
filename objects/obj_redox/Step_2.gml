x = owner.x;
y = owner.y;

depth = owner.depth - 1;

pulse += pulseSpd;

if (pulse >= 1) pulse -= 1;

if (fade > 0) fade--;

if (fade == 0) instance_destroy();



