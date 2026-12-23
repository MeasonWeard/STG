if (!instance_exists(owner) or life <= 0) {

	instance_destroy();
	exit;

}

x = owner.x;
y = owner.y;

xx = x;
yy = y - offY;

if (attackCool > 0) {

	attackCool --;

} else {

	var nearest = noone;
	var nearestDist = infinity;

	var second = noone;
	var secondDist = infinity;

	for (var k = 0; k < 9; k++) {

		var key = charHashKeys[k];

		if (!variable_struct_exists(charHash, key)) continue;

		var nearby = charHash[$ key];
		var len = array_length(nearby);

		for (var i = 0; i < len; i++) {

			var char = nearby[i];

			if (!instance_exists(char)) continue;
			if (char == owner) continue;
			if (char.faction == owner.faction) continue;
			if (char == nearest or char == second) continue;

			var dist = point_distance(xx, yy, char.x, char.y);

			if (dist > range) continue;

			if (dist < nearestDist) {

				second = nearest;
				secondDist = nearestDist;

				nearest = char;
				nearestDist = dist;

			} else if (dist < secondDist) {

				second = char;
				secondDist = dist;

			}

		}

	}

	if (nearest != noone) {

		var target = second != noone ? choose(nearest, second) : nearest;

		attack(target);

		attackCool = round(60 / attackRate);

	}

}

life --;