function scr_zones_startZone(zoneConstructor, extraLevel, destroyPlayer = true) {

	if (destroyPlayer and instance_exists(global.player)) instance_destroy(global.player);
	
	global.runController = scr_obj_createExclusive(obj_runController, 0, 0);
	var rc = global.runController;
	
	rc.zoneConstructor = zoneConstructor;
	rc.extraLevel = extraLevel;
	
	//room_goto(room_startRun);
	
}

function zone() constructor {

	name = "none";
	portrait = spr_missing;
	textCol = c_black;

	baseLevel = 1;
	level = 1;
	
	preset = false;
	presetSeed = 123456789;
	
	restartOnDeath = false;

	mapW = 12;
	mapH = 12;
	
	map = undefined;
	startPos = {
		xx: 0,
		yy: 0
	}
	
	minorGroups = [];
	majorGroups = [];
	
	static setup = undefined;

	static generateMap = function() {
		

		map = scr_mapGen_createBlankMap(mapW, mapH);
		
		return map;
		
	}
	
	static winFunc = undefined;

}

function zone_intro() : zone() constructor {

	name = "Intro";
	portrait = spr_poster1;
	textCol = c_white;
	
	restartOnDeath = true;

	mapW = 8;
	mapH = 8;
	
	baseLevel = 1;
	
	preset = true;
	
	var groups = scr_spawns_introGroups();
	minorGroups = groups.minor;
	majorGroups = groups.major;
	
	static generateMap = function() {
	
		var tries = 0;
		var success = false;
		var map;
		
		map = scr_mapGen_createBlankMap(mapW, mapH);
			
		startPos = {
			xx: 4,
			yy: mapH - 1
		}
		
		var stages = [stage_intro1, stage_intro2, stage_intro3, stage_intro4];
		var path = [0, 0, 0, 3, 3];
		
		scr_mapGen_presetPath(map, startPos.xx, startPos.yy, stages, path);
			
		return map;
	
	}
	
	static winFunc = function() {
	
		var oldGun = global.gameData.playerData.weapons.weapon1;
	
		if (is_undefined(oldGun)) {
	
			global.gameData.playerData.weapons.weapon1 = new gun_blaster(0, 1);
		
		}
		
		scr_data_setProgress("completedTutorial", true);
	
	}
	
}

function zone_waste() : zone() constructor {

	name = "Waste Disposal A";
	portrait = spr_wasteDisposalPortrait;
	textCol = c_green;

	mapW = 12;
	mapH = 12;
	
	baseLevel = 3;
	
	var groups = scr_spawns_standardGroups("mutants", 3);
	minorGroups = groups.minor;
	majorGroups = groups.major;

	static generateMap = function() {
	
		var tries = 0;
		var success = false;
		var map;
	
		while (!success and tries < 92) {
			
			tries ++;
			
			map = scr_mapGen_createBlankMap(mapW, mapH);
			startPos = scr_mapGen_randomStartingLocation(mapW, mapH, 2, true);
		
			var halls = [stage_wasteHall1, stage_wasteHall2]; //[stage_wasteBoss2];// 
			var arenas = [stage_wasteArena1, stage_wasteArena2, stage_wasteArenaAcid1, stage_wasteArenaAcid2, stage_wasteArenaLava1];
			var sideRooms = [stage_wasteIncinerator1, stage_wasteIncinerator2, stage_wasteAcidRiver];
			var endStages = [stage_wasteBoss1, stage_wasteBoss2];

			var startX = startPos.xx;
			var startY = startPos.yy;

			var mainLength = irandom_range(8, 12);
			var sideHallAmount = irandom_range(3, 6);
			
			var result = scr_mapGen_generateHallways(map, halls, startX, startY, mainLength, sideHallAmount, 2, 5);
			var cellCount = result.cellCount;
			
			var arenasMin = ceil(cellCount * 0.1);
			var arenasMax = arenasMin + 2;
			
			var sideMin = ceil(cellCount * 0.3);
			var sideMax = arenasMin + 2;
			
			var arenasReplace = ceil(cellCount * 0.3);
			
			var sideRoomsAmount = irandom_range(sideMin, sideMax);
			var arenasAmount = irandom_range(arenasMin, arenasMax);
			
			result = scr_mapGen_addSideRooms(map, arenas, arenasAmount);
			cellCount += result.cellCount;
			
			result = scr_mapGen_addSideRooms(map, sideRooms, sideRoomsAmount);
			cellCount += result.cellCount;
			
			result = scr_mapGen_replaceRooms(map, arenas, arenasReplace, stageTypes.hall);

			success = cellCount > 20;
			if (!success) continue;

			scr_mapGen_makeFurthestEndCell(map, startX, startY, endStages);
		
		}

		return map;
	
	}
	
}

function zone_commercial() : zone() constructor {

	name = "Commercial Zone";
	portrait = spr_commercialPortrait2;
	textCol = c_fuchsia;

	mapW = 12;
	mapH = 12;
	
	baseLevel = 1;
	
	var groups = scr_spawns_standardGroups("aliens", 3);
	minorGroups = groups.minor;
	majorGroups = groups.major;
	
	static generateMap = function() {
	
		var tries = 0;
		var success = false;
		var map;
		
		while (!success and tries < 92) {
			
			tries++;
			
			map = scr_mapGen_createBlankMap(mapW, mapH);
			
			var halls = [stage_commHall1, stage_commHall2];//[stage_commBoss1]; // // 
			var plazas = [stage_commPlaza1, stage_commPlaza2, stage_commPlaza3, stage_commPlaza4, stage_commPlaza5];
			var endStages = [stage_commBoss1];
			
			var cinemas = [
				stage_commCinema1,
				stage_commCinema2
			];
			
			var markets = [
				stage_commMarket1,
				stage_commMarket2
			];
			
			var clothing = [
				stage_commClothing1,
				stage_commClothing2
			];
			
			
			// -------------------------------------------------
			// Ring settings
			// -------------------------------------------------
			
			var ringW = 5;
			var ringH = 5;
			
			while (ringW == 5 and ringH == 5) {
				ringW = irandom_range(5, 7);
				ringH = irandom_range(5, 7);
			}
			
			var cells = ringW * 2 + (ringH - 2) * 2;

			var plazaAmount = round(cells * random_range(0.4, 0.6));
			var sideRoomAmount = max(3, round(cells * random_range(0.3, 0.5)));
			
			
			// -------------------------------------------------
			// Side room amounts
			// -------------------------------------------------
			
			// Roughly:
			// 50% markets
			// 40% clothing
			// 20% cinemas
			
			var marketAmount = max(1, round(sideRoomAmount * 0.5));
			var clothingAmount = max(1, round(sideRoomAmount * 0.4));
			var cinemaAmount = max(1, sideRoomAmount - marketAmount - clothingAmount);
			
			if (cinemaAmount == 1 and scr_random_chance(20)) cinemaAmount = 2; 
			
			// Correct for rounding if total went over
			while (
				marketAmount
				+ clothingAmount
				+ cinemaAmount
				> sideRoomAmount
			) {
				
				if (marketAmount > clothingAmount and marketAmount > 1) {
					
					marketAmount--;
					
				} else if (clothingAmount > cinemaAmount and clothingAmount > 1) {
					
					clothingAmount--;
					
				} else if (cinemaAmount > 1) {
					
					cinemaAmount--;
					
				}
				
			}
			
			
			// -------------------------------------------------
			// Build side room set
			// -------------------------------------------------
			
			var sideRooms = [];
			
			repeat (marketAmount) {
				
				array_push(
					sideRooms,
					markets[irandom(array_length(markets) - 1)]
				);
				
			}
			
			repeat (clothingAmount) {
				
				array_push(
					sideRooms,
					clothing[irandom(array_length(clothing) - 1)]
				);
				
			}
			
			repeat (cinemaAmount) {
				
				array_push(
					sideRooms,
					cinemas[irandom(array_length(cinemas) - 1)]
				);
				
			}
			
			sideRooms = array_shuffle(sideRooms);
			
			
			// -------------------------------------------------
			// Starting position
			// -------------------------------------------------
			
			// Need to start on an edge
			startPos = scr_mapGen_randomStartingLocation(
				mapW,
				mapH,
				3,
				true
			);
			
			
			// -------------------------------------------------
			// Generate ring
			// -------------------------------------------------
			
			var result = scr_mapGen_generateRing(
				map,
				halls,
				startPos,
				ringW,
				ringH
			);
			
			if (!result.success) continue;
			
			
			// -------------------------------------------------
			// Replace some ring halls with plazas
			// -------------------------------------------------
			
			scr_mapGen_replaceRooms(
				map,
				plazas,
				plazaAmount,
				stageTypes.hall
			);
			
			
			// -------------------------------------------------
			// Add shops/side rooms inside + outside ring
			// -------------------------------------------------
			
			var sideResult = scr_mapGen_addRingSideRoomsSet(
				map,
				sideRooms,
				result.ringCells
			);

			if (sideResult.cellCount < array_length(sideRooms)) continue;
			
			
			// -------------------------------------------------
			// End
			// -------------------------------------------------
			
			scr_mapGen_makeFurthestEndCellEmpty(
				map,
				startPos.xx,
				startPos.yy,
				endStages
			);
			
			success = true;
			
		}

		return map;
	
	}
	
}

function zone_hydro() : zone() constructor {

	name = "Phytotron";
	portrait = spr_phytoPortrait;
	textCol = c_aqua;

	mapW = 12;
	mapH = 12;
	
	baseLevel = 6;
	
	var groups = scr_spawns_standardGroups("plants", 3);
	minorGroups = groups.minor;
	majorGroups = groups.major;

	static generateMap = function() {
	
		var tries = 0;
		var success = false;
		var map;

		while (!success and tries < 92) {

			tries++;

			map = scr_mapGen_createBlankMap(mapW, mapH);

			//var halls = [stage_hydroBoss2];

			var halls = [
				stage_hydroHall1,
				stage_hydroHall2,
				stage_hydroHall3
			];

			var arenas = [
				stage_hydroLabs1,
				stage_hydroLabs2
			];

			var sideRooms = [
				stage_hydroGarden1,
				stage_hydroOffice1
			];

			var endStages = [
				stage_hydroBoss1, stage_hydroBoss2
			];

			// build the two rings and arena junction
			var result = scr_mapGen_generateFacility(
				map,
				halls,
				arenas
			);

			if (!result.success) continue;

			startPos = result.startPos;

			var startX = startPos.xx;
			var startY = startPos.yy;

			var cellCount = result.cellCount;

			// ----------------------------
			// SMALL HALLS
			// ----------------------------

			var smallHallAmount = irandom_range(2, 4);

			result = scr_mapGen_addSmallHalls(
				map,
				halls,
				smallHallAmount,
				2,
				3
			);

			cellCount += result.cellCount;

			// ----------------------------
			// EXTRA ARENAS
			// ----------------------------

			var arenasMin = max(8, floor(cellCount * 0.35));
			var arenasMax = max(12, ceil(cellCount * 0.5));

			var arenasAmount = irandom_range(
				arenasMin,
				arenasMax
			);

			var arrs = 0;
			var arenaTries = 0;

			while (arrs < arenasAmount and arenaTries < 200) {

				arenaTries++;

				result = scr_mapGen_replaceRooms(
					map,
					arenas,
					1,
					stageTypes.hall
				);

				if (result.roomCount > 0) {
					arrs++;
				}

			}
			
			// ----------------------------
			// SIDE ROOMS
			// ----------------------------

			var sideMin = ceil(cellCount * 0.2);
			var sideMax = sideMin + 2;

			var sideAmount = irandom_range(
				sideMin,
				sideMax
			);

			result = scr_mapGen_addSideRooms(
				map,
				sideRooms,
				sideAmount
			);

			cellCount += result.cellCount;

			// ----------------------------
			// END
			// ----------------------------

			scr_mapGen_makeFurthestEndCell(
				map,
				startX,
				startY,
				endStages
			);

			success = true;

		}

		return map;
	
	}
	
}

function zone_engineering() : zone() constructor {

	name = "Engineering";
	portrait = spr_engPortrait;
	textCol = #070799;

	mapW = 12;
	mapH = 12;
	
	baseLevel = 8;
	
	var groups = scr_spawns_standardGroups("spiders", 3);
	minorGroups = groups.minor;
	majorGroups = groups.major;

	static generateMap = function() {
	
		var tries = 0;
		var success = false;
		var map;

		while (!success and tries < 92) {

			tries++;

			map = scr_mapGen_createBlankMap(mapW, mapH);

			var halls = [stage_engBoss1];

			//var halls = [
			//	stage_engHall1,
			//	stage_engHall2,
			//	stage_engHall3
			//];

			var arenas = [
				stage_engMachines1,
				stage_engMachines2
			];

			var sideRooms = [
				stage_engReactor1,
				stage_engReactor2,
				stage_engServers
			];

			var endStages = [
				stage_engBoss1
			];

			// build the two rings and arena junction
			var result = scr_mapGen_generateFacility(
				map,
				halls,
				arenas
			);

			if (!result.success) continue;

			startPos = result.startPos;

			var startX = startPos.xx;
			var startY = startPos.yy;

			var cellCount = result.cellCount;

			// ----------------------------
			// SMALL HALLS
			// ----------------------------

			var smallHallAmount = irandom_range(2, 4);

			result = scr_mapGen_addSmallHalls(
				map,
				halls,
				smallHallAmount,
				2,
				3
			);

			cellCount += result.cellCount;

			// ----------------------------
			// EXTRA ARENAS
			// ----------------------------

			var arenasMin = max(8, floor(cellCount * 0.35));
			var arenasMax = max(12, ceil(cellCount * 0.5));

			var arenasAmount = irandom_range(
				arenasMin,
				arenasMax
			);

			var arrs = 0;
			var arenaTries = 0;

			while (arrs < arenasAmount and arenaTries < 200) {

				arenaTries++;

				result = scr_mapGen_replaceRooms(
					map,
					arenas,
					1,
					stageTypes.hall
				);

				if (result.roomCount > 0) {
					arrs++;
				}

			}
			
			// ----------------------------
			// SIDE ROOMS
			// ----------------------------

			var sideMin = ceil(cellCount * 0.2);
			var sideMax = sideMin + 2;

			var sideAmount = irandom_range(
				sideMin,
				sideMax
			);

			result = scr_mapGen_addSideRooms(
				map,
				sideRooms,
				sideAmount
			);

			cellCount += result.cellCount;

			// ----------------------------
			// END
			// ----------------------------

			scr_mapGen_makeFurthestEndCell(
				map,
				startX,
				startY,
				endStages
			);

			success = true;

		}

		return map;
	
	}
	
}