event_inherited();

if (prevX != x or prevY != y) movedThisStep = true;

if (movedThisStep) {

	var cell = scr_hash_getCellAt(x, y);

	var newCellX = cell.xx;
	var newCellY = cell.yy;

	if (newCellX != hashCellX or newCellY != hashCellY) {
	
		hashCellX = newCellX;
		hashCellY = newCellY;
	
		nearbyEnv = scr_hash_getNearbyCell(
			global.stageController.envHash,
			hashCellX,
			hashCellY
		);

	}
	
}

prevX = x;
prevY = y;