if (room != prevRoom) {
	
	setup = true;
	charHash = global.stageController.charHash;
	
}

if (setup) {

	setup = false;
	
	var cell = scr_hash_getCellAt(x, y);
	
	hashCellX = cell.xx;
	hashCellY = cell.yy;

	scr_hash_updateHashKeys(charHashKeys, hashCellX, hashCellY);

}

if (moved) {
	
	var cell = scr_hash_getCellAt(x, y);
	
	hashCellX = cell.xx;
	hashCellY = cell.yy;

	scr_hash_updateHashKeys(charHashKeys, hashCellX, hashCellY);

}