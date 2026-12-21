function scr_obj_createExclusive(obj, xx, yy){

	if (!object_exists(obj)) return noone;
	
	with (obj) {
		instance_destroy();	
	}
	
	var newObj = instance_create_layer(xx, yy, "Instances", obj);
	
	return newObj;

}

function scr_obj_collision(objA, objB, overlap) {

	if (!instance_exists(objA)) return false;
	if (!instance_exists(objB)) return false;
	
	if (overlap) {
	
		return (
			objA.colLeft   < objB.colRight and
			objA.colRight  > objB.colLeft and
			objA.colTop    < objB.colBottom and
			objA.colBottom > objB.colTop
		);
	
	}
		
	return (
		objA.colLeft   <= objB.colRight and
		objA.colRight  >= objB.colLeft and
		objA.colTop    <= objB.colBottom and
		objA.colBottom >= objB.colTop
	);
	
}

function scr_obj_movementCollision(objA, objB, overlap) {

	if (!instance_exists(objA)) return false;
	if (!instance_exists(objB)) return false;

	if (overlap) {

		return (
			objA.movRight > objB.colLeft and
			objA.movLeft < objB.colRight and
			objA.movBottom > objB.colTop and
			objA.movTop < objB.colBottom
		);

	} else {

		return (
			objA.movRight >= objB.colLeft and
			objA.movLeft <= objB.colRight and
			objA.movBottom >= objB.colTop and
			objA.movTop <= objB.colBottom
		);

	}

}

function scr_obj_movementCollisionAt(objA, objB, xx, yy, overlap) {

	if (!instance_exists(objA)) return false;
	if (!instance_exists(objB)) return false;

	var offsetX = xx - objA.x;
	var offsetY = yy - objA.y;

	var movLeft   = objA.movLeft   + offsetX;
	var movRight  = objA.movRight  + offsetX;
	var movTop    = objA.movTop    + offsetY;
	var movBottom = objA.movBottom + offsetY;

	if (overlap) {

		return (
			movRight > objB.colLeft
			and movLeft < objB.colRight
			and movBottom > objB.colTop
			and movTop < objB.colBottom
		);

	} else {

		return (
			movRight >= objB.colLeft
			and movLeft <= objB.colRight
			and movBottom >= objB.colTop
			and movTop <= objB.colBottom
		);

	}

}

function scr_obj_mouseHover() {
	
	var cursor = global.cursor;
	
	mouseHover = false;
	
	if (!instance_exists(cursor)) exit;
	
	if (cursor.x < bbox_left) exit;
	if (cursor.x > bbox_right) exit;
	if (cursor.y < bbox_top) exit;
	if (cursor.y > bbox_bottom) exit;
	
	mouseHover = true;
	
}

function scr_obj_clicked(button, hold) {

	if (!mouseHover) return false;

	var mb = mb_any;
	var clicked = false;
	
	if (button == 0) mb = mb_left;
	if (button == 1) mb = mb_right;

	if (hold) {
	
		if (mouse_check_button(mb)) clicked = true;
	
	} else {
		
		if (mouse_check_button_pressed(mb)) clicked = true;
	
	}
	
	return clicked;
	
}

function scr_obj_circleOverlaps(circleX, circleY, radius, obj) {

	if (!instance_exists(obj)) return false;

	var closestX = clamp(circleX, obj.colLeft, obj.colRight);
	var closestY = clamp(circleY, obj.colTop, obj.colBottom);

	var dx = circleX - closestX;
	var dy = circleY - closestY;

	return (dx * dx + dy * dy) <= (radius * radius);
	
}

function scr_obj_circleDistSq(circleX, circleY, radius, obj) {

	if (!instance_exists(obj)) return -1;

	var closestX = clamp(circleX, obj.colLeft, obj.colRight);
	var closestY = clamp(circleY, obj.colTop, obj.colBottom);

	var dx = circleX - closestX;
	var dy = circleY - closestY;

	var distSq = dx * dx + dy * dy;
	var radiusSq = radius * radius;

	if (distSq > radiusSq) return -1;

	return distSq;
	
}

function scr_obj_outlineCollisionMask(margin, col) {
	
	var left = bbox_left - margin;
	var right = bbox_right + margin;
	var top = bbox_top - margin;
	var bottom = bbox_bottom + margin;
	
	draw_set_colour(col);
	
	draw_rectangle(left, top, right, bottom, true);
	
}

function scr_obj_createPortal(xx, yy) {

	var portal = scr_obj_createExclusive(obj_portal, xx, yy);
		
	var arrow = instance_create_layer(xx, yy, "Instances", obj_arrow);
	arrow.target = portal;
	arrow.source = global.player;
	arrow.text = "END RUN";
	arrow.col = c_fuchsia;
	
}

function scr_obj_generateSeed(obj) {

	var rc = global.runController;
	var sc = global.stageController;

	var seed = 0;

	if (instance_exists(rc)) {
		seed = rc.currentCell.seed;
	} else if (instance_exists(sc)) {
		seed = sc.hubSeed;
	}

	seed += obj.x * 127;
	seed += obj.y * 211;

	return seed;
	
}

function scr_obj_randomSubimage(obj) {

	if (!instance_exists(obj)) exit;

	obj.image_speed = 0;

	var seed = scr_obj_generateSeed(obj);
	
	random_set_seed(seed);
	
	obj.image_index = irandom_range(0, obj.image_number - 1);
	
	randomise();
	
}

function scr_obj_randomSprite(obj, sprites) {

	if (!instance_exists(obj)) exit;
	if (!is_array(sprites) or array_length(sprites) < 1) exit;
	
	var seed = scr_obj_generateSeed(obj);
	
	random_set_seed(seed);
	
	var spr = scr_randomElement(sprites);
	
	obj.sprite_index = spr;
	
	randomise();
	
}

function scr_obj_cullByDirection(dir, inverse = false) {

	var valid = false;
	
	valid = scr_stages_isCellInDirValid(dir);
	
	if (inverse) valid = !valid;
	
	//also cull side player starts on if it's the starting room
	if (scr_stages_inStartingCell()) {
		
		var edge = scr_stages_getStartingEdge();
		
		if (dir == 0) dir = "up";
		if (dir == 1) dir = "right";
		if (dir == 2) dir = "down";
		if (dir == 3) dir = "left";
		
		if (edge == dir) valid = true;
		
	}
	
	if (valid) instance_destroy();
	
}

function scr_obj_cullBySeed(obj, chance, inverse = false) {
	
	if (!instance_exists(obj)) exit;

	var seed = scr_obj_generateSeed(obj);
	
	random_set_seed(seed);
	
	var cull = scr_random_chance(chance);
	
	randomise();
	
	if (inverse) cull = !cull;
	
	if (cull) instance_destroy();
	
}

function scr_obj_findValidPlace(inst, xx, yy) {

	if (!instance_exists(inst)) return undefined;

	//avoid spawning at envs
	var found = false;
	var inc = 0;
	
	while (!found and inc < 8) {

		var minDist = inc * 32 + 8;
		var maxDist = minDist + 40;

		for (var tries = 0; tries < 12; tries++) {

			var pt = scr_randomPointInCircleMinDist(
				xx,
				yy,
				maxDist,
				minDist
			);

			var blocked = false;

			var nearby = scr_hash_getNearby(
				global.stageController.envHash,
				pt.xx,
				pt.yy
			);

			var nearbyLen = array_length(nearby);

			for (var i = 0; i < nearbyLen; i++) {

				var env = nearby[i];

				if (!instance_exists(env)) continue;

				if (scr_obj_movementCollisionAt(
					inst,
					env,
					pt.xx,
					pt.yy,
					true
				)) {
					blocked = true;
					break;
				}

			}

			if (!blocked) {

				return {
					px: pt.xx,
					py: pt.yy
				}
				
			}

		}

		inc++;

	}
	
	return undefined;
	
}

function scr_obj_offScreen(inst, margin = 0) {

	if (!instance_exists(inst)) return true;

	var xscale = inst.image_xscale;
	var yscale = inst.image_yscale;

	var xoff = inst.sprite_xoffset;
	var yoff = inst.sprite_yoffset;

	var x1 = inst.x - xoff * xscale;
	var x2 = inst.x + (inst.sprite_width - xoff) * xscale;

	var y1 = inst.y - yoff * yscale;
	var y2 = inst.y + (inst.sprite_height - yoff) * yscale;

	// min/max handles flipped sprites too
	var left   = min(x1, x2);
	var right  = max(x1, x2);
	var top    = min(y1, y2);
	var bottom = max(y1, y2);

	var cam = view_camera[0];

	var camX = camera_get_view_x(cam);
	var camY = camera_get_view_y(cam);
	var camW = camera_get_view_width(cam);
	var camH = camera_get_view_height(cam);

	return (
		right < camX - margin
		or left > camX + camW + margin
		or bottom < camY - margin
		or top > camY + camH + margin
	);

}

function scr_obj_createEnemyArrows() {

	with(obj_enemy) {
	
		var arrow = instance_create_layer(0, 0, "Instances", obj_arrow);
		arrow.target = self;
		arrow.source = global.player;
		arrow.col = c_red;
	
	}

}

function scr_obj_moveTowardsPoint(targetX, targetY, moveSpd) {

	if (!is_real(targetX)) return false;
	if (!is_real(targetY)) return false;

	var dist = point_distance(x, y, targetX, targetY);

	if (dist <= moveSpd) {
		xspd = 0;
		yspd = 0;
		return true;
	}

	var dir = point_direction(x, y, targetX, targetY);

	var mx = lengthdir_x(moveSpd, dir);
	var my = lengthdir_y(moveSpd, dir);

	var finalSpd = point_distance(0, 0, mx, my);

	if (finalSpd > moveSpd) {
		var finalDir = point_direction(0, 0, mx, my);
		mx = lengthdir_x(moveSpd, finalDir);
		my = lengthdir_y(moveSpd, finalDir);
	}

	xspd = mx;
	yspd = my;

	return false;

}

function scr_obj_moveTowardsPointAvoid(targetX, targetY, moveSpd, avoidDist) {

	if (!is_real(targetX)) return false;
	if (!is_real(targetY)) return false;

	var dist = point_distance(x, y, targetX, targetY);

	if (dist <= moveSpd) {
		xspd = 0;
		yspd = 0;
		return true;
	}

	var dir = point_direction(x, y, targetX, targetY);

	var mx = lengthdir_x(moveSpd, dir);
	var my = lengthdir_y(moveSpd, dir);

	if (scr_timeSlicing_isMyTurn("avoid", avoidIndex)) {

		avoidX = 0;
		avoidY = 0;

		// avoid environment
		var nearby = nearbyEnv;//scr_hash_getNearby(global.stageController.envHash, x, y);
		var len = array_length(nearby);

		for (var i = 0; i < len; i++) {

			var env = nearby[i];

			if (!instance_exists(env)) continue;

			// closest point on the env hitbox
			var closestX = clamp(x, env.colLeft, env.colRight);
			var closestY = clamp(y, env.colTop, env.colBottom);

			var d = point_distance(x, y, closestX, closestY);

			if (d < avoidDist) {

				var away = point_direction(closestX, closestY, x, y);

				var strength = (avoidDist - d) / avoidDist;

				avoidX += lengthdir_x(strength, away);
				avoidY += lengthdir_y(strength, away);

			}
		}
		
	}

	mx += avoidX * moveSpd;
	my += avoidY * moveSpd;

	var finalSpd = point_distance(0, 0, mx, my);

	if (finalSpd > moveSpd) {
		var finalDir = point_direction(0, 0, mx, my);
		mx = lengthdir_x(moveSpd, finalDir);
		my = lengthdir_y(moveSpd, finalDir);
	}

	xspd = mx;
	yspd = my;

	return false;

}