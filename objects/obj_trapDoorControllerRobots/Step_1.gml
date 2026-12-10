if (getDoors) {

	getDoors = false;
	
	with (obj_trapDoor) {

		array_push(other.doors, self);
		
	}
	
}

if (replaceChars) {

	replaceChars = false;

	with (obj_trapDoor) {

		char1 = obj_spiderDrone;
		char2 = obj_spiderDroneKamikaze;
		char3 = obj_bigSpider;
	
	}

}