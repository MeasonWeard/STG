#region FUNCTIONS

//base class
function skill() constructor {
	
	name = "None";
	key = undefined;
	icon = spr_icon_blank;
	level = 1;
	description = "";
	statsDescription = "";
	
	maxLevel = 12;
	levelReq = 1;
	
	passives = undefined;
	
	cooldown = 0;
	cooldownTime = 2;

	castCooldown = 0;
	castCooldownTime = 0.5;

	charges = 1;
	maxCharges = 1;
	
	energyCost = 0;
	
	txtCol = c_white;

	static castFunc = undefined;
	
	static setupFunc = undefined;
	
	static formatStatsDescription = undefined;
	
	static extraEffects = undefined;

	static cast = function(source) {

		if (!canCast(source)) return false;
		
		if (!is_callable(castFunc)) return false;
		
		var success = castFunc(source);

		if (success) {

			if (maxCharges > 1) {
				
				charges--;
				
				if (cooldown == 0) cooldown = cooldownTime * 60;
				
			}
			
			else {
				cooldown = cooldownTime * 60;
			}
			
			if (maxCharges > 1) {
			
				castCooldown = castCooldownTime * 60;
			
			}
			
			source.energy -= energyCost;

			return true;
			
		}

		return false;

	}

	static tick = function() {

		if (maxCharges > 1) {

			if (charges < maxCharges) {

				cooldown = max(0, cooldown - 1);

				if (cooldown <= 0) {

					charges++;

					if (charges < maxCharges) {
						cooldown = cooldownTime * 60;
					}
				}
			}
			
			castCooldown = max(0, castCooldown - 1);

		}
		
		else {

			cooldown = max(0, cooldown - 1);

		}

	}

	static ready = function() {

		if (maxCharges > 1) {
			if (maxCharges > 1) return charges > 0 and castCooldown <= 0;
			else return charges > 0;
		}

		return cooldown <= 0;

	}
	
	static canCast = function(source) {
	
		return ready() and source.energy >= energyCost;
		
	}

	
}

function scr_skills_setLevel(char, sk, level) {

	if (!instance_exists(char)) exit;
	
	sk = scr_char_getSkill(char, sk);
	
	if (is_undefined(sk)) exit;
	
	var prevLvl = sk.level;
	
	var effLevel = min(level, sk.maxLevel);
	
	sk.level = effLevel;
	
	//if (effLevel > prevLvl) sk.setupFunc(char);

}

function scr_skills_increaseLevel(char, sk) {

	if (!instance_exists(char)) exit;

	sk = scr_char_getSkill(char, sk);
	
	if (is_undefined(sk)) exit;
	
	if (sk.level < sk.maxLevel) {
	
		sk.level ++;
		//sk.setupFunc(char);
		
	}
	
}

function scr_skills_isActive(skillInst) {

	if (!is_instanceof(skillInst, skill)) return false;
	
	return is_callable(skillInst.castFunc);
	
}

function scr_skills_load(savedSkill) {

    var const = variable_struct_get(
        global.data.skillConstructors,
        savedSkill.key
    );
	
	if (is_undefined(const)) return undefined;
	
	if (is_instanceof(savedSkill, const)) return savedSkill;

    var loadedSkill = new const();
	
	variable_struct_remove(savedSkill, "setupFunc");
	variable_struct_remove(savedSkill, "castFunc");
	variable_struct_remove(savedSkill, "cast");
	variable_struct_remove(savedSkill, "tick");
	variable_struct_remove(savedSkill, "ready");
	
	//for now we only need the skill level
	loadedSkill.level = savedSkill.level;

    //scr_data_structCopyInto(loadedSkill, savedSkill);

    return loadedSkill;
	
}

function scr_skills_loadArray(savedSkills) {

    var len = array_length(savedSkills);
    var loadedSkills = array_create(len);

    for (var i = 0; i < len; i++) {

        loadedSkills[i] = scr_skills_load(savedSkills[i]);

    }

    return loadedSkills;

}

function scr_skills_findPlayerSkill(key, mustBeActive = false) {
	
	if (key == undefined) return undefined;
	
	var playerData = global.gameData.playerData;
	
    var pClasses = [playerData.class1, playerData.class2];

    for (var i = 0; i < array_length(pClasses); i++) {

        var classData = pClasses[i];

        if (!is_struct(classData)) continue;
        if (!is_array(classData.unlockedSkills)) continue;

        var skills = classData.unlockedSkills;

        for (var j = 0; j < array_length(skills); j++) {

            var thisSkill = skills[j];

            if (!is_struct(thisSkill)) continue;
            if (mustBeActive and !scr_skills_isActive(thisSkill)) continue;
            if (thisSkill.key == key) return thisSkill;

        }

    }

    return undefined;
	
}

function scr_skills_findCharSkill(key, char, mustBeActive = false) {
	
	if (key == undefined) return undefined;
	if (!instance_exists(char)) return undefined;
	
	if (char.pet) {
		if (instance_exists(char.owner)) {
			char = char.owner;	
		}
	}
	
	if (!is_struct(char.charData)) return undefined; 
	
	var charData = char.charData;
	
	if (!variable_struct_exists(charData, "class1") or !variable_instance_exists(charData, "class2")) return undefined;
	

    var cClasses = [charData.class1, charData.class2];

    for (var i = 0; i < array_length(cClasses); i++) {

        var classData = cClasses[i];

        if (!is_struct(classData)) continue;
        if (!is_array(classData.unlockedSkills)) continue;

        var skills = classData.unlockedSkills;

        for (var j = 0; j < array_length(skills); j++) {
			
            var thisSkill = skills[j];
			
            if (!is_struct(thisSkill)) continue;
			
            if (mustBeActive and !scr_skills_isActive(thisSkill)) continue;
            if (thisSkill.key == key) return thisSkill;

        }

    }

    return undefined;
	
}

function scr_skills_formatDescription(skillInst) {
	
	if (!is_instanceof(skillInst, skill)) return "";
	
	var passive = !scr_skills_isActive(skillInst);
	
	var txt = skillInst.name;
	
	if (passive) txt += "   (Passive)";
	
	txt += "    Level " + string(skillInst.level) + " / " + string(skillInst.maxLevel);
	
	if (skillInst.energyCost > 0) txt += "\n\nEnergy cost: " + string(skillInst.energyCost);
	
	if (!passive) {
		
		txt += "\nRecharge time: " + string(skillInst.cooldownTime) + " second";
		if (skillInst.cooldownTime > 1) txt += "s";
		
		if (skillInst.maxCharges > 1) {
			txt += "\nCharges: " + string(skillInst.maxCharges);	
		}
		
	}
	
	txt += "\n\n" + skillInst.description;
	
	if (skillInst.statsDescription != "") txt += "\n\n" + skillInst.statsDescription;
	
	var passives = skillInst.passives;
	var passivesTxt = "";
	
	if (is_struct(passives)) {
	
		var keys = variable_struct_get_names(passives);
		keys = scr_stats_orderStatKeys(keys);
		
		var keysLen = array_length(keys);
		
		for (var i = 0; i < keysLen; i ++) {
			
			var key = keys[i];
			var val = passives[$ key];
			
			var statTxt = scr_stats_getName(key);
			
			passivesTxt += "\n";
			passivesTxt += statTxt + ": " + string(val);
			
		}
	
	}
	
	if (passivesTxt != "") txt += "\n" + passivesTxt;
	
	return txt;
	
}
	
function scr_skills_applyBioBomb(inst, source, pools) {

	var sk = scr_skills_findCharSkill("bioBomb", source);
			
	if (is_struct(sk)) {
		
		//check for bio
		if (!scr_char_hasTag(inst, "bio")) {
		
			if (sk.level >= sk.maxLevel) {
				
				array_push(inst.tags, "bio");
				
			} else {
			
				exit;
			
			}
		
		}
		
		var damPerc = sk.damPerc;
		var poolDam = sk.poolDam;
		var poolLife = sk.poolLife;
		var poolRadius = sk.poolRadius;
		var caster = source;
				
		inst.bioBombData = {
			caster: caster,
			damPerc: damPerc,
			poolDam: poolDam,
			poolLife: poolLife,
			poolRadius: poolRadius,
			pools: pools,
			irradiateChance: 0,
			irradiateDamage: undefined
		}
		
		var dc = scr_skills_findCharSkill("decay", source);
			
		if (is_struct(dc)) {
			
			var radDamPerc = dc.damPerc;
			inst.bioBombData.radDamPerc = radDamPerc;
			
			var rs = scr_skills_getRadiationSicknessData(source, true);
			inst.bioBombData.irradiateChance = rs.chance;
			inst.bioBombData.irradiateDamage = rs.damage;
			
		}
				
		inst.deathFunc = scr_effects_bioBomb;
			
	}
	
}

function scr_skills_applyCyberneticAugmentation(inst, source, baseDam) {

	if (!instance_exists(inst)) exit;

	var sk = scr_skills_findCharSkill("cyberneticAugmentation", source);
			
	if (is_struct(sk)) {
		
		//check for bio
		if (scr_char_hasTag(inst, "bio") and !scr_char_hasTag(inst, "mech")) {
			
			array_push(inst.tags, "mech");
			
		}
		
		var flatDam = sk.flatDam;
		var damPerc = sk.damPerc;
				
		var dec = damPerc * 0.01;
		var bonusDam = ceil(dec * baseDam);
		
		var totalDam = flatDam + bonusDam;
		
		inst.baseStats.elecDam += totalDam;
		
	}
	
}
	
function scr_skills_applyIonizingField(inst, source) {

	var sk = scr_skills_findCharSkill("ionizingField", source);
	
	if (is_struct(sk)) {
	
		var damage = sk.damage;
		var freq = sk.freq;
		var radius = sk.radius;
	
		var ir = instance_create_layer(source.x, source.y, "Instances", obj_ionizingField);
		
		ir.owner = inst;
		ir.caster = source;
		ir.damage = damage;
		ir.freq = freq;
		ir.radius = radius;
	
	}
	
}

function scr_skills_applyVolatile(inst, source) {

	var sk = scr_skills_findCharSkill("volatile", source);
	
	if (is_struct(sk)) {
	
		var chance = sk.chance;
		var expDam = sk.expDam;
		var expRadius = sk.expRadius;
		var bgDam = sk.bgDam;
		var bgLife = sk.bgLife;
		var bgRadius = sk.bgRadius;

		var vt = instance_create_layer(source.x, source.y, "Instances", obj_volatile);
		
		vt.chance = chance;
		vt.caster = source;
		vt.owner = inst;
		vt.expDam = expDam;
		vt.expRadius = expRadius;
		vt.bgDam = bgDam;
		vt.bgLife = bgLife;
		vt.bgRadius = bgRadius;
	
	}
	
}
	
function scr_skills_getRadiationSicknessData(source, needsDecay) {
	
	var dat = {
		chance: 0,
		damage: undefined,
	}
	
	if (!instance_exists(source)) return dat;
	
	var sk = scr_skills_findCharSkill("radiationSickness", source);
	
	
	if (!is_struct(sk)) return dat;
	
	if (needsDecay) {
		var dc = scr_skills_findCharSkill("decay", source);
		if (!is_struct(dc)) return dat;
	}
	
	dat.chance = sk.chance;
	dat.damage = sk.damage;
	
	return dat;
	
}
	
function scr_skills_castOverloadChar(source, xx, yy) {
	
	var sk = scr_skills_findCharSkill("overload", source);
	
	if (!is_struct(sk)) return false;
	
	var ol = instance_create_layer(xx, yy, "Instances", obj_overload);
		
	ol.faction = sk.faction;
	ol.projectiles = sk.projectiles;
	ol.damage = sk.damage;

}

	
function scr_skills_castOverload(sk, xx, yy) {

	if (!is_struct(sk)) return false;
	
	var ol = instance_create_layer(xx, yy, "Instances", obj_overload);
		
	ol.faction = sk.faction;
	ol.projectiles = sk.projectiles;
	ol.damage = sk.damage;

}
	
#endregion

#region ACTIVES

	#region physics
	
	function skill_kineticCapture() : skill() constructor {
	
		name = "Kinetic Capture";
		key = "kineticCapture";
		icon = spr_icon_forceField;
	
		maxLevel = 9;
		levelReq = 10;
	
		energyCost = 120;

		cooldownTime = 22;
		
		maxShieldRegen = 2;
		maxKinDamPerc = 10;
		kinDamPerHit = 1;
		kinRes = 1;
		moveSpd = 0.5;
		
		duration = 9;
		
		description = "Temporarily gain kinetic resistance";
		description += "\nWhen you take damage you regenerate shields, gain movement speed\nfor 2 seconds,";
		description += " and build up kinetic damage % for the duration of the ability.";
		
		static formatStatsDescription = function() {
			
			statsDescription = "Duration: " + string(duration) + " seconds";
			statsDescription += "\nKinetic resistance: " + string(kinRes);
			statsDescription += "\nMax shield points regenerated: " + string(maxShieldRegen);
			statsDescription += "\nMax kinetic damage %: " + string(maxKinDamPerc);
			statsDescription += "\n\n---On Hit---";
			statsDescription += "\nRegenerate 1 shield point";
			statsDescription += "\nGain " + string(kinDamPerHit) + "% kinetic damage";
			statsDescription += "\nGain " + string(moveSpd) + " move speed for 2 seconds";
		
		}
	
		static setupFunc = function() {
			
			maxShieldRegen = 1 + level;
			maxKinDamPerc = 5 + level * 3;
			kinDamPerHit = maxKinDamPerc * 0.1;
			kinRes = 2 + level + level div 2;
			moveSpd = 0.5 + (level - 1) * 0.1;
			
		}
		
		static castFunc = function(source) {
			
			var kc = instance_create_layer(source.x, source.y, "Instances", obj_kineticCapture);
			
			kc.owner = source;
			kc.duration = duration;
			kc.maxShieldRegen = maxShieldRegen;
			kc.maxKinDamPerc = maxKinDamPerc;
			kc.kinDamPerHit = kinDamPerHit;
			kc.kinRes = kinRes;
			kc.moveSpd = moveSpd;
			
			scr_audio_playSoundAt(snd_kineticCapturePowerup, source.x, source.y);
			
			return true;
			
		}
	
	}

	function skill_antimatterBlast() : skill() constructor {
	
		name = "Antimatter Blast";
		key = "antimatterBlast";
		icon = spr_icon_antimatter;
		levelReq = 10;
		
		maxCharges = 1;
		charges = 1;
		energyCost = 75;
		projectiles = 8;
		cooldownTime = 11;
		explosionRadius = 50;
		irradiateChance = 0;
		irradiateDamage = undefined;
		
		levelReq = 5;
	
		damage = undefined;
		expDamage = undefined;
	
		description = "Unleash a barrage of magnetically suspended antimatter capsules."
		description += "\nCapsules damage enemies on impact and then shatter,";
		description += "\ncausing the antimatter to annihilate in a devastating explosion.";
	
		static formatStatsDescription = function() {
	
			statsDescription = "Projectiles: " + string(projectiles);
			statsDescription += "\nExplosion Radius: " + string(explosionRadius);
			statsDescription += "\n\nCapsule Damage: " + string(damage.kin) + " kinetic, " + string(damage.rad) + " radiation";
			statsDescription += "\nExplosion Damage: " + string(expDamage.kin) + " kinetic, " + string(expDamage.rad) + " radiation";

		}
	
		static setupFunc = function(source) {
		
			energyCost = 70 + level * 5;
		
			projectiles = 6 + 2 * level;
			explosionRadius = 50 + level * 5;
		
			damage = new damageProfile();
			expDamage = new damageProfile();
		
			damage.kin = 4 + (level - 1) div 2;
			damage.rad = 4 + (level - 1) div 2;
			
			expDamage.kin = 8 + (level - 1);
			expDamage.rad = 8 + (level - 1);
			
			damage = scr_stats_calculateSkillDamage(source, damage, ["kin", "rad"]);
			
			var ir = scr_skills_getRadiationSicknessData(source, false);
			irradiateChance = ir.chance;
			irradiateDamage = ir.damage;
		
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var launcher = instance_create_layer(gunX, gunY, "Instances", obj_antimatterBlast);
		
			if (instance_exists(launcher)) {
			
				launcher.damage = damage;
				launcher.expDamage = expDamage;
				launcher.dir = dir;
				launcher.owner = source;
				launcher.projectiles = projectiles;
				launcher.explosionRadius = explosionRadius;
				launcher.irradiateChance = irradiateChance;
				launcher.irradiateDamage = irradiateDamage;
			
				return true;
			
			}
		
		}
	
	}
	
	function skill_teleport() : skill() constructor {
	
		name = "Flash Teleport";
		key = "teleport";
		icon = spr_icon_wormhole;
		maxCharges = 1;
		energyCost = 25;
		cooldownTime = 8.5;
		maxLevel = 6;
		range = 940;
		txtCol = c_black;
		damage = undefined;
		hpPerc = 0.1;

		description = "Instantly teleport to where you aim."
		description += "\nWhen activated, irradiated enemies take kinetic damage.\nIgnores shields."
	
		static formatStatsDescription = function() {
		
			statsDescription = "Damage: " + string(damage.kin) + " + " + string(hpPerc) + "% of max health, kinetic";
		
		}
	
		static setupFunc = function(source) {
		
			cooldownTime = 8.5 - (level - 1);
			
			hpPerc = 0.2 + (level -1) * 0.1;
			if (level >= maxLevel) hpPerc += 0.05;
		
			var kinDam = 4 + level * 4;
			
			damage = new damageProfile();
			damage.kin = kinDam;
			
			damage = scr_stats_calculateSkillDamage(source, damage, ["kin"]);
		
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(range, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
			
			var pt = scr_obj_findValidPlace(source, xx, yy);
			
			if (pt == undefined) return false;
			
			scr_audio_playSoundAt(snd_teleport, pt.px, pt.py);
			
			var m = instance_create_layer(source.x, source.y, "Instances", obj_teleportMirage);
			m.sprite_index = source.sprite_index;
			m.image_index = source.image_index;
			
			source.x = pt.px;
			source.y = pt.py;
			
			var m2 = instance_create_layer(source.x, source.y + 8, "Instances", obj_teleportMirage);
			m2.sprite_index = source.sprite_index;
			m2.image_index = source.image_index;
			m2.alpha -= 0.1;
			
			//damage irradiated
			var faction = source.faction;
			var perc = hpPerc;

			var dam = variable_clone(damage);
			
			with (obj_dot) {
			
				if (name != "irradiated") continue;
				if (!instance_exists(owner)) continue;
				if (owner.faction == faction) continue;
				
				var dec = perc * 0.01;
				var extraDam = floor(owner.maxHp * dec);
				
				if (extraDam > 0) {
				
					dec = source.finalStats.kinDamPerc * 0.01;
					extraDam += round(extraDam * dec);
					
					dam.kin += extraDam;
					
				}
				
				var effect = instance_create_layer(owner.x, owner.y, "Instances", obj_teleportDamage);
				effect.owner = owner;
				scr_char_damage(owner, dam, damageTypes.ability, true);

			}
			
			return true;
			
		}
	
	}
	
	function skill_singularity() : skill() constructor {
	
		name = "Singularity";
		key = "singularity";
		icon = spr_icon_singularity;
		maxCharges = 1;
		energyCost = 80;
		cooldownTime = 12;
		maxLevel = 9;
		range = 380;
		pullRange = 600;
		txtCol = c_white;
		irradiateChance = 0;
		irradiateDamage = 0;
		
		levelReq = 5;

		description = "Create a miniature black hole which pulls in enemies and then";
		description += "\nexplodes, dealing kinetic damage in an area.";
	
		static formatStatsDescription = function() {
			
			statsDescription = "Pull Range: " + string(pullRange);
			statsDescription += "\nDamage: " + string(damage.kin) + " kinetic";
			
		}
	
		static setupFunc = function(source) {
		
			energyCost = 75 + level * 5;
		
			pullRange = 630 + (level - 1) * 15;
			
			damage = new damageProfile();

			damage.kin = 40 + (level - 1) * 18;
			
			var damKeys = ["kin"];
			
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.kin * dec);
				
				array_push(damKeys, "rad");
				
				var rs = scr_skills_getRadiationSicknessData(source, true);
				irradiateChance = rs.chance;
				irradiateDamage = rs.damage;
			
			}
			
			damage = scr_stats_calculateSkillDamage(source, damage, ["kin"]);
		
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(range, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
			
			var los = scr_physics_hasLineOfSight(source.x, source.y, xx, yy);
			
			if (!los) return false;
			
			var s = instance_create_layer(xx, yy, "Instances", obj_singularity);
			
			var pt = scr_obj_findValidPlace(s, xx, yy);
			
			if (pt != undefined) {
				s.x = pt.px;
				s.y = pt.py;
			}
			
			s.pullRange = pullRange;
			s.damage = damage;
			s.faction = source.faction;
			s.irradiateChance = irradiateChance;
			s.irradiateDamage = irradiateDamage;
			
			s.overload = scr_skills_findCharSkill("overload", source);

			scr_skills_castOverloadChar(source, pt.px, pt.py);

			return true;
			
		}
	
	}
	
	function skill_particleShower() : skill() constructor {
	
		name = "Particle Shower";
		key = "particleShower";
		icon = spr_icon_particleShower;
		maxCharges = 1;
		energyCost = 50;
		cooldownTime = 8;
		maxLevel = 9;
		
		levelReq = 1;
		
		range = 600;
		radius = 180;
		duration = 6;
		txtCol = c_white;
		flashpointDam = undefined;
		areaDamage = undefined;
		irradiateChance = 0;
		irradiateDamage = undefined;

		description = "Create a shower of subatomic particles that rains down from above.";
		description += "\nEnemies within the area take radiation damage and have their\ndefensive ability reduced.";
	
		static formatStatsDescription = function() {
			
			statsDescription = "Enemy Defensive Ability: " + string(daReduction);
			statsDescription += "\nParticles: " + string(particles) + " p/s ";
			statsDescription += "\nDuration: " + string(duration) + " seconds";
			statsDescription += "\n\nParticle Damage: " + string(damage.rad) + " radiation";
			statsDescription += "\nArea Damage: " + string(areaDamage.rad) + " radiation p/s";
			
		}
	
		static setupFunc = function(source) {
		
			energyCost = 50 + (level - 1) * 5;
		
			particles = 8 + (level - 1) * 2;
			daReduction = -(10 + (level - 1) * 5);
			
			damage = new damageProfile();
			damage.rad = 10 + (level - 1) * 2;
			damage = scr_stats_calculateSkillDamage(source, damage, ["rad"]);
			
			areaDamage = new damageProfile();
			areaDamage.rad = 6 + (level - 1) * 1;
			areaDamage = scr_stats_calculateSkillDamage(source, areaDamage, ["rad"]);
			
			var sk = scr_skills_findCharSkill("flashpoint", source);
			if (sk != undefined) flashpointDam = sk.damage;
			
			var ir = scr_skills_getRadiationSicknessData(source, false);
			irradiateChance = ir.chance;
			irradiateDamage = ir.damage;
		
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(range, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
			
			var ps = instance_create_layer(xx, yy, "Instances", obj_particleShower);
			
			ps.damage = damage;
			ps.areaDamage = areaDamage;
			ps.faction = source.faction;
			ps.daReduction = daReduction;
			ps.particles = particles;
			ps.duration = duration;
			ps.radius = radius;
			ps.irradiateChance = irradiateChance;
			ps.irradiateDamage = irradiateDamage;
			
			//flashpoint
			if (is_struct(flashpointDam)) {

				var bg = instance_create_layer(xx, yy, "Instances", obj_burningGround);
				bg.source = source;
				bg.damage = flashpointDam;
				bg.radius = radius;
				bg.faction = source.faction;
				bg.life = 4;
			
			}
			
			//overload
			scr_skills_castOverloadChar(source, xx, yy);

			return true;
			
		}
	
	}
	
	function skill_forceField() : skill() constructor {
	
		name = "Force Field";
		key = "forceField";
		icon = spr_icon_forceField;
		maxCharges = 1;
		energyCost = 80;
		cooldownTime = 14;
		maxLevel = 6;
		levelReq = 5;
		duration = 5;
		
		txtCol = c_white;
		
		da = 10;
		projRes = 5;
		meleeRes = 5;

		description = "Create a temporary barrier that deflects attacks.";
	
		static formatStatsDescription = function() {
			
			statsDescription = "Duration: " + string(duration) + " seconds";
			statsDescription += "\nDefensive Ability: " + string(da);
			statsDescription += "\nProjectile Resistance: " + string(projRes);
			statsDescription += "\nMelee Resistance: " + string(meleeRes);
			
		}
	
		static setupFunc = function(source) {
			
			duration = 5 + (level - 1) * 0.4;
			
			da = 12 + level * 6;
			projRes = 8 + level * 4;
			meleeRes = 8 + level * 4;
		
		}
	
		static castFunc = function(source) {
		
			var ff = instance_create_layer(source.x, source.y, "Instances", obj_forceField);
			
			ff.owner = source;
			ff.life = duration * 60;
			ff.da = da;
			ff.projRes = projRes;
			ff.meleeRes = meleeRes;
			
			scr_skills_castOverloadChar(source, source.x, source.y - 32);

			return true;
			
		}
	
	}

	#endregion

	#region chemistry
	
	function skill_redoxReaction() : skill() constructor {
	
		name = "Redox Reaction";
		key = "redoxReaction";
		icon = spr_icon_shieldBattery;
		
		maxLevel = 10;
		energyCost = 70;
		
		cooldownTime = 10;
		
		levelReq = 10;
		
		regen = 1;
		elecDamPerc = 2;
		radDamPerc = 2;
		
		time = 8;
		
		description = "Harnesses energy released by a redox reaction\nto rapidly recharge shields\nand increase electric and radiation damage.";
	
		static formatStatsDescription = function() {
		
			statsDescription = "Shield points restored: " + string(regen);
			statsDescription += "\nElectric damage %: " + string(elecDamPerc) + " for " + string(time) + " seconds";
			statsDescription += "\nRadiation damage %: " + string(radDamPerc) + " for " + string(time) + " seconds";
		}
	
		static setupFunc = function() {
		
			energyCost = 70 + (level - 1) * 5;
		
			regen = 1 + level div 2;
			elecDamPerc = 2 + level * 2;
			radDamPerc = 2 + level * 2;
		
		}
		
		static castFunc = function(source) {
		
			with (obj_redox) {
			
				if (owner == source) instance_destroy();
			
			}
		
			var redox = instance_create_layer(source.x, source.y, "Instances", obj_redox);
			
			redox.owner = source;
			redox.regen = regen;
			
			var ticks = round(time * 60);
			
			scr_char_addStatMod(source, "elecDamPerc", elecDamPerc, ticks, "redoxElecDamPerc");
			scr_char_addStatMod(source, "radDamPerc", radDamPerc, ticks, "redoxRadDamPerc");
			
			scr_audio_playSoundAt(snd_redox, source.x, source.y);
			
			return true;
		
		}
	
	}

	function skill_flamethrower() : skill() constructor {
	
		name = "Flamethrower";
		key = "flamethrower";
		icon = spr_icon_flamethrower;
		maxLevel = 12;
		maxCharges = 1;
		charges = 1;
		energyCost = 100;
		jetCount = 4;
		cooldownTime = 15;
		life = 8;
		damTime = 0.5;
	
		damage = undefined;
	
		description = "Multiple jets of fire spin around you,\ndealing fire damage to nearby enemies.";
	
		static formatStatsDescription = function() {
	
			statsDescription = "Jets: " + string(jetCount);
			statsDescription += "\n\nDuration: " + string(life) +" seconds";
			statsDescription += "\n\nJet Damage: " + string(damage.fire / damTime) +" fire p/s";
			
		}
	
		static setupFunc = function(source) {
		
			jetCount = 4 + (level - 1) div 4;
			life = 7.5 + 0.5 * level;
		
			damage = new damageProfile();
		
			damage.fire = 10 + 3 * level;
			
			var damKeys = ["fire"];
			
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
				
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.fire * dec);
				array_push(damKeys, "rad");
			
			}	
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
		}
	
		static castFunc = function(source) {
		
			var ff = instance_create_layer(source.x, source.y, "Instances", obj_flamethrower);
	
			ff.owner = source;
			ff.damage = damage;
			ff.jetCount = jetCount;
			ff.faction = source.faction;
			ff.life = life;
			ff.damTime = damTime;
			
			return true;
			
		}
	
	}

	function skill_acidFlasks() : skill() constructor {
	
		name = "Acid Flasks";
		key = "acidFlasks";
		icon = spr_icon_acidFlasks;
		maxLevel = 12;
		maxCharges = 1;
		charges = 1;
		energyCost = 55;
		projectiles = 6;
		cooldownTime = 8;
		radius = 50;
		life = 4;
		spr = spr_acidFlask;
	
		damage = undefined;
	
		description = "Throw glass acid flasks that shatter on impact, creating pools of acid\n";
		description += "that deal chemical damage to enemies standing in them.";
	
		static formatStatsDescription = function() {
	
			statsDescription = "Projectiles: " + string(projectiles);
			statsDescription += "\nPool Radius: " + string(radius);
			statsDescription += "\nPool Duration: " + string(life) + " seconds";
			statsDescription += "\n\nDamage: " + string(damage.chem) + " chemical p/s";
			
		}
	
		static setupFunc = function(source) {
		
			energyCost = 40 + level * 5;
		
			projectiles = 5 + level div 2;
			radius = 40 + level * 2;
			life = 4.5 + level * 0.5;
		
			damage = new damageProfile();
		
			damage.chem = 8 + 2 * level;

			var damKeys = ["chem"];
			
			var napalm = scr_skills_findCharSkill("napalm", source);
			
			if (napalm != undefined) {
				
				damage.fire = napalm.fireDam;
				array_push(damKeys, "fire");
				
			}
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
		
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var launcher = instance_create_layer(gunX, gunY, "Instances", obj_acidFlaskLauncher);
		
			if (instance_exists(launcher)) {
			
				launcher.owner = source;
				launcher.damage = damage;
				launcher.dir = dir;
				launcher.totalProjectiles = projectiles;
				launcher.radius = radius;
				launcher.faction = source.faction;
				launcher.poolLife = life;
				launcher.spr = spr;
			
				return true;
			
			}
		
		}
	
	}
	
	function skill_gas() : skill() constructor {
	
		name = "Noxious Gas";
		key = "gas";
		icon = spr_icon_gas;
		maxLevel = 9;
		maxCharges = 4;
		energyCost = 20;
		maxProjectiles = 6;
		cooldownTime = 2;
		castCooldownTime = 0.75;
		bioBonus = 10;
		life = 420;
		
		levelReq = 5;
	
		damage = undefined;
	
		description = "Spray clouds of corrosive gas ahead of you. Gas clouds do";
		description += "\nextra damage to biological enemies and ignore shields.";
	
		//TO DO: use extraEffects to give source a gas object pool
	
		static formatStatsDescription = function() {
	
			statsDescription = "Projectiles: " + string(maxProjectiles);
			statsDescription += "\nBonus against bio: " + string(bioBonus) + "%";
			statsDescription += "\n\nDamage: " + string(damage.chem * 2) + " chemical p/s";
			
		}
	
		static setupFunc = function(source) {
		
			cooldownTime = 3 - (level - 1) * 0.08;
			energyCost = 18 + (level - 1) * 2;
			maxProjectiles = 6 + (level - 1);

			damage = new damageProfile();
			
			bioBonus = 8 + (level - 1) * 2;
		
			damage.chem = 4 + (level - 1) * 2;
			
			var damKeys = ["chem"];
			
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.chem * dec);
				array_push(damKeys, "rad");
			
			}	
		
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
		
		}
	
		static castFunc = function(source) {
		
			var gunX = source.gunX;
			var gunY = source.gunY;

			var launcher = instance_create_layer(gunX, gunY, "Instances", obj_gasLauncher);
		
			if (instance_exists(launcher)) {
			
				launcher.owner = source;
				launcher.faction = source.faction;
				launcher.damage = damage;
				launcher.maxProjectiles = maxProjectiles;
				launcher.life = life;
				launcher.bioBonus = bioBonus;
			
				return true;
			
			}
		
		}
	
	}

	function skill_thermiteCharge() : skill() constructor {
		
		name = "Thermite Charge";
		key = "thermiteCharge";
		icon = spr_icon_thermite;
		maxLevel = 12;
		maxCharges = 4;
		energyCost = 35;
		cooldownTime = 3;
		castCooldownTime = 0.5;
		flameLife = 4;
		burnRadius = 120;
		irradiateChance = 0;
		irradiateDamage = undefined;
		
		levelReq = 5;

		damage = undefined;
		flameDamage = undefined;
	
		description = "Deploy thermite charges that detonate and set the ground on fire.";
		description += "\nCharges detonate after a 5 second countdown. Press V to detonate charges early.";
		
		static formatStatsDescription = function() {
			
			statsDescription = "Burning Ground Duration: 4 seconds"
			statsDescription += "\n\nExplosion Damage: " + string(damage.kin) + " kinetic, " + string(damage.fire) + " fire";
			statsDescription += "\nBurning Ground Damage: " + string(flameDamage.fire * 2) + " fire p/s";

		}
	
		static setupFunc = function(source) {
		
			maxCharges = 2 + level div 3;
			
			damage = new damageProfile();
			flameDamage = new damageProfile();
			
			damage.kin = 20 + (level - 1) * 5;
			damage.fire = 20 + (level - 1) * 5;
			
			var damKeys = ["kin","fire"];
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.kin * dec) * 2;
				array_push(damKeys, "rad");
				
				var ir = scr_skills_getRadiationSicknessData(source, true);
				irradiateChance = ir.chance;
				irradiateDamage = ir.damage;
			
			}	
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			flameDamage.fire = 8 + (level - 1) * 4;

			damKeys = ["fire"];
			
			var napalm = scr_skills_findCharSkill("napalm", source);
			
			if (napalm != undefined) {

				flameDamage.chem = napalm.chemDam;
				array_push(damKeys, "chem");
				
			}
			
			flameDamage = scr_stats_calculateSkillDamage(source, flameDamage, damKeys);
			
		}
	
		static castFunc = function(source) {
		
			var tc = instance_create_layer(source.x, source.y, "Instances", obj_thermiteCharge);

			tc.owner = source;
			tc.damage = damage;
			tc.flameDamage = flameDamage;
			tc.faction = source.faction;
			tc.life = flameLife;
			tc.burnRadius = burnRadius;
			tc.irradiateChance = irradiateChance;
			tc.irradiateDamage = irradiateDamage;
			
			tc.overload = scr_skills_findCharSkill("overload", source);
			
			return true;
			
		}
		
	}
	
	function skill_combatStimulant() : skill() constructor {
		
		name = "Combat stimulant";
		key = "combatStimulant";
		icon = spr_icon_medicalSynthesis;
		maxLevel = 9;
		levelReq = 10;
		energyCost = 50;
		cooldownTime = 12;
		spd = 0.1;
		da = 10;
		meleeDamPerc = 5;
		heal = 30;
		life = 360;

		levelReq = 10;

		description = "Instantly heal.\nIncrease your speed, defensive ability,\nand melee damage for 6 seconds.";
		//description += "\nCharges detonate after a 5 second countdown. Press C to detonate charges early.";
		
		static formatStatsDescription = function() {
			
			statsDescription = "Instant Heal: " + string(heal) + " + "  + string(healPerc) + "% of max health";
			statsDescription += "\nMelee Damage %: " + string(meleeDamPerc);
			statsDescription += "\nDefensive Ability: " + string(da);
			statsDescription += "\nMovement Speed: " + string(spd);
			//statsDescription += "\nBurning Ground Damage: " + string(flameDamage.fire * 2) + " fire p/s";

		}
	
		static setupFunc = function(source) {
		
			healPerc = 6 + (level - 1) * 3;
			heal = 10 + (level - 1) * 5;
			meleeDamPerc = 8 + (level - 1) * 3
			spd = 0.5 + (level - 1) * 0.125;
			da = 8 + (level - 1) * 4;
			
		}
	
		static castFunc = function(source) {
		
			var dec = healPerc * 0.01;
			var amount = source.maxHp * dec + heal;
			scr_char_heal(source, amount);
			
			scr_char_addStatMod(source, "spd", spd, life, "combatStimSpd");
			scr_char_addStatMod(source, "meleeDamPerc", meleeDamPerc, life, "combatStimMeleeDamPerc");
			scr_char_addStatMod(source, "da", da, life, "combatStimDa");

			var eff = instance_create_layer(source.x, source.y, "Instances", obj_combatStimulant);
			eff.owner = source;
			
			return true;
			
		}
		
	}

	#endregion

	#region biology

	function skill_vestigialOrgan() : skill() constructor {
	
		name = "Vestigial Organ";
		key = "vestigialOrgan";
	
		icon = spr_icon_vestigialOrgan;
		
		maxLevel = 10;
		levelReq = 10;
		
		energyCost = 100;
		cooldownTime = 20;
		
		damage = undefined;
		
		life = 840;
		attackRate = 2;
		
		irradiateChance = 0;
		irradiateDamage = 0;
		
		description = "Your tail develops into an autonomous appendage that\nindependently strikes nearby enemies with melee attacks.";
		description += "\nBenefits from summon damage % and any damage\nbonuses that would apply to summons.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Duration: " + string(life / 60) + " seconds";
			statsDescription += "\nAttack Rate: " + string(attackRate) + " p/s";
			statsDescription += "\nDamage: " + string(damage.kin) + " kinetic";
		
		}
		
		static setupFunc = function(source) {
		
			damage = new damageProfile();
			damage.kin = 16 + (level - 1) * 8;
			
			attackRate = 1.8 + (level - 1) * 0.1;

			var damKeys = ["kin"];
			
			//decay and radiation sickness
			
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.kin * dec);
				
				array_push(damKeys, "rad");
			
			}
			
			sk = scr_skills_getRadiationSicknessData(source, true);
			irradiateChance = sk.chance;
			irradiateDamage = sk.damage;
			
			//cyberntic augmentation
			sk = scr_char_getSkill(source, "cyberneticAugmentation");
			
			if (is_struct(sk)) {
			
				var baseDam = damage.kin;
				
				var flatDam = sk.flatDam;
				var damPerc = sk.damPerc;
			
				var dec = damPerc * 0.01;
			
				damage.elec = ceil(baseDam * dec) + flatDam;
				
				array_push(damKeys, "elec");
				
			}
			
			//melee dam perc
			
			var summonDamPerc = source.finalStats.summonDamPerc;
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			if (summonDamPerc > 0) {
				var dec = 1 + summonDamPerc * 0.01;
				damage = scr_stats_multiplyDamageProfile(damage, dec);
			}

		}
		
		static castFunc = function(source) {
		
			var vest = instance_create_layer(source.x, source.y, "Instances", obj_vestigialOrgan);
			
			vest.owner = source;
			vest.life = life;
			vest.attackRate = attackRate;
			
			vest.damage = damage;
			vest.irradiateChance = irradiateChance;
			vest.irradiateDamage = irradiateDamage;
			
			return true;
		
		}
		
	
	}

	function skill_tendrils() : skill() constructor {
	
		//summon
	
		name = "Tendrils";
		key = "tendrils";
		icon = spr_icon_tendrils;
	
		maxLevel = 9;
		levelReq = 5;
		
		maxCharges = 4;
		energyCost = 12;
		cooldownTime = 1.6;
		castCooldownTime = 0.4;

		spikes = 3;
		range = 1320;
		damage = undefined;
		lifeSteal = 5;
		
		irradiateChance = 0;
		irradiateDamage = undefined;

		description = "Unleash tendrils beneath the ground that erupt from the earth to strike enemies,\ndealing damage and stealing health."
		description += " Benefits from melee damage % and can crit.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Targets: " + string(spikes);
			statsDescription += "\nDamage: " + string(damage.kin) + " kinetic";
			statsDescription += "\nLife Steal: " + string(lifeSteal) + "%";
		
		}

		static setupFunc = function(source) {
		
			energyCost = 6 + (level - 1);
			
			spikes = 3 + ((level - 1) div 2);
			cooldownTime = 1.6 - (level - 1) * 0.1;
			lifeSteal = 1 + (level - 1) * 0.25;
		
			damage = new damageProfile();
			damage.kin = 18 + (level - 1) * 5;
			
			var damKeys = ["kin"];
			
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.kin * dec);
				
				array_push(damKeys, "rad");
			
			}
			
			var meleeDamPerc = source.finalStats.meleeDamPerc;
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			if (meleeDamPerc > 0) {
				var dec = 1 + meleeDamPerc * 0.01;
				damage = scr_stats_multiplyDamageProfile(damage, dec);
			}
			
			sk = scr_skills_getRadiationSicknessData(source, true);
			irradiateChance = sk.chance;
			irradiateDamage = sk.damage;
			
		}
	
		static castFunc = function(source) {

			var dir = point_direction(source.x, source.y, source.aimX, source.aimY);
			var dist = min(175, point_distance(source.x, source.y, source.aimX, source.aimY));

			var xx = source.x + lengthdir_x(dist, dir);
			var yy = source.y + lengthdir_y(dist, dir);

			var targets = [];

			var nearby = scr_hash_getNearbyRange(global.stageController.charHash, xx, yy, 2);

			var len = array_length(nearby);
			
			var dam = damage;
		
			//find valid targets
			for (var i = 0; i < len; i++) {

				var char = nearby[i];

				if (!instance_exists(char)) continue;
				if (char == source) continue;
				if (char.faction == source.faction) continue;

				dist = point_distance(xx, yy, char.x, char.y);

				if (dist > range) continue;

				if (!scr_physics_hasLineOfSight(source.x, source.y, char.x, char.y)) continue;

				array_push(targets, char);

			}

			//randomise target order
			targets = array_shuffle(targets);

			var targetCount = array_length(targets);
			var hitCount = min(spikes, targetCount);
			var totalDam = 0;

			//first pass - hit as many different enemies as possible
			for (var i = 0; i < hitCount; i++) {

				var target = targets[i];

				if (!instance_exists(target)) continue;

				var hitOutcome = scr_stats_hitOutcome(source.finalStats.oa, target.finalStats.da);

				totalDam += scr_char_damage(target, dam, damageTypes.ability, false, hitOutcome);
				
				if (scr_random_chance(irradiateChance)) scr_effects_applyIrradiated(target, irradiateDamage);
				
				var randX = irandom_range(-8, 8);
				var randY = irandom_range(-10, 14);

				var fx = instance_create_layer(target.x + randX, target.y + randY, "Instances", obj_tendril);

				fx.owner = source;
				fx.target = target;
				fx.delay = i + 4;

			}

			//second pass - use leftover spikes for repeat hits
			var remaining = spikes - hitCount;

			if (remaining > 0) {

				targets = array_shuffle(targets);

				var extraHits = min(remaining, targetCount);

				for (var i = 0; i < extraHits; i++) {

					var target = targets[i];

					if (!instance_exists(target)) continue;

					var hitOutcome = scr_stats_hitOutcome(source.finalStats.oa, target.finalStats.da);

					totalDam += scr_char_damage(target, dam, damageTypes.ability, false, hitOutcome);

					var randX = irandom_range(-12, 12);
					var randY = irandom_range(-14, 18);

					var fx = instance_create_layer(target.x + randX, target.y + randY, "Instances", obj_tendril);

					
					fx.owner = source;
					fx.target = target;
					fx.delay = hitCount + i + 4;

					fx.offX = randX;
					fx.offY = randY;

				}

				hitCount += extraHits;
			}
			
			var dec = lifeSteal * 0.01;
			var heal = totalDam * dec;
			
			scr_char_heal(source, heal);
			
			return hitCount > 0;

		}
	
	}

	function skill_blob() : skill() constructor {
	
		//summon
	
		name = "Blob";
		key = "blob";
		icon = spr_icon_blob;
	
		maxLevel = 9;
		maxCharges = 2;
		energyCost = 20;
		cooldownTime = 1;
		castCooldownTime = 0.25;
		maxSpawns = 2;
		life = 5;
		maxHp = 50;
		shields = 0;
		kinDam = 5;
		chemDam = 5;
	
		description = "Spawn blobular organisms that fight by your side.\nThough it appears to be a single creature, it is actually\na coordinated mass of microscopic lifeforms."

		static formatStatsDescription = function() {
		
			statsDescription = "Max Spawns: " + string(maxSpawns);
			statsDescription += "\nLife: " + string(life) + " seconds";
			statsDescription += "\nHP: " + string(maxHp);
			statsDescription += "\n\nDamage: " + string(kinDam) +" kinetic, " + string(chemDam) + " chemical";
		
		}

		static setupFunc = function(source) {
		
			kinDam = 5 + (level - 1);
			chemDam = 5 + (level - 1);
		
			life = 6 + (level - 1) * 0.5;
			maxSpawns = 2 + (level - 1);
			maxCharges = maxSpawns;
			maxHp = 40 + (level - 1) * 5;
		
			var ga = scr_skills_findCharSkill("guardianArray", source, false);
		
			if (is_struct(ga)) {
				shields = ga.petShields;
			}
	
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(200, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
		
			var inst = scr_char_spawnPet(obj_blob, source, life, xx, yy, maxSpawns, true);
			
			if (!instance_exists(inst)) return false;
			
			inst.life = life;
			inst.level = level;
			inst.kinDam = kinDam;
			inst.chemDam = chemDam;
			inst.baseStats.maxHp = maxHp;
			inst.baseStats.maxShield = shields;

			scr_audio_playSoundAt(snd_alienShoot2, xx, yy);
			
			//bio bomb
			scr_skills_applyBioBomb(inst, source, 2);
			
			//irradiated
			scr_skills_applyIonizingField(inst, source);
			scr_skills_applyVolatile(inst, source);
			
			//cyb aug
			var baseDam = kinDam + chemDam;
			scr_skills_applyCyberneticAugmentation(inst, source, baseDam);

			if (instance_exists(inst)) return true;

		}
	
	}
	
	function skill_fungalTurret() : skill() constructor {
	
		//summon
	
		name = "Fungal Turret";
		key = "fungalTurret";
		icon = spr_icon_fungalTurret;
		
		levelReq = 5;
	
		maxLevel = 9;
		maxCharges = 1;
		charges = 1;
		energyCost = 20;
		cooldownTime = 4;
		castCooldownTime = 0.25;
		maxSpawns = 1;
		life = 6;
		maxHp = 100;
		kinDam = 3;
		chemDam = 4;
		shields = 0;
		flashpointDam = undefined;
	
		description = "Spawn giant mushrooms that spew acid at your enemies";
	
		static formatStatsDescription = function() {
	
			statsDescription = "Max Spawns: " + string(maxSpawns);
			statsDescription += "\nLife: " + string(life) + " seconds";
			statsDescription += "\nHP: " + string(maxHp);
			statsDescription += "\nProjectiles: 12";
			statsDescription += "\n\nDamage: " + string(kinDam) + " kinetic, " + string(chemDam) + " chemical";
		
		}

		static setupFunc = function(source) {
		
			kinDam = 3 + (level - 1);
			chemDam = 4 + (level - 1) * 2;
		
			energyCost = 30 + (level - 1) * 2;
			life = 6 + (level - 1) * 0.75;
			maxSpawns = 1 + level div 3;
			maxCharges = maxSpawns;
			maxHp = 100 + (level - 1) * 15;
			gunDamMult = 1 + (level - 1) * 0.2;
		
			var ga = scr_skills_findCharSkill("guardianArray", source, false);
		
			if (is_struct(ga)) {
				shields = ga.petShields;
			}
			
			var sk = scr_skills_findCharSkill("flashpoint", source);
			if (sk != undefined) flashpointDam = sk.damage;
	
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(200, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
		
			var existing = 0;
		
			var inst = scr_char_spawnPet(obj_fungalTurret, source, life, xx, yy, maxSpawns);
			
			if (!instance_exists(inst)) return false;
			
			inst.life = life;
			inst.level = level;
			inst.baseStats.maxHp = maxHp;
			inst.kinDam = kinDam;
			inst.chemDam = chemDam;
			inst.baseStats.maxShield = shields;
			
			//flashpoint
			if (is_struct(flashpointDam)) {

				var bg = instance_create_layer(inst.x, inst.y, "Instances", obj_burningGround);
				
				bg.source = source;
				bg.damage = flashpointDam;
				bg.radius = 120;
				bg.faction = source.faction;
				bg.life = 4;
				
			
			}
			
			//bioBomb - applies bio
			scr_skills_applyBioBomb(inst, source, 3);
			
			//irradiated
			scr_skills_applyIonizingField(inst, source);
			scr_skills_applyVolatile(inst, source);
			
			//cyb aug
			var baseDam = kinDam + chemDam;
			scr_skills_applyCyberneticAugmentation(inst, source, baseDam);
			
			//overload
			scr_skills_castOverloadChar(source, xx, yy);

			scr_audio_playSoundAt(snd_alienShoot2, xx, yy);

			if (instance_exists(inst)) return true;

		}
	
	}
	
	function skill_symbiont() : skill() constructor {
	
		//summon
	
		name = "Symbiont";
		key = "symbiont";
		icon = spr_icon_symbiont;
		
		levelReq = 10;
	
		maxLevel = 12;
		maxCharges = 1;
		charges = 1;
		energyCost = 20;
		cooldownTime = 4;
		castCooldownTime = 0.25;
		maxSpawns = 1;
		maxHp = 150;
		shields = 0;
		lifeSteal = 5;
		kinDam = 10;
	
		description = "Spawn a genetically modified human-lamprey hybrid\nthat heals you when it attacks enemies.";
		description += "\nSymbiont fights until it dies.";
		
		static formatStatsDescription = function() {
	
			statsDescription = "HP: " + string(maxHp);
			statsDescription += "\nLife Steal: " + string(lifeSteal) + "%";
			statsDescription += "\n\nDamage: " + string(kinDam) + " kinetic";
		
		}

		static setupFunc = function(source) {
		
			kinDam = 10 + (level - 1) * 2;
			energyCost = 60 + (level - 1) * 2;
			maxHp = 125 + (level - 1) * 15;
			lifeSteal = 7 + (level - 1) * 3;
		
			var ga = scr_skills_findCharSkill("guardianArray", source, false);
		
			if (is_struct(ga)) {
				shields = ga.petShields;
			}
	
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(200, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);

			var inst = scr_char_spawnPet(obj_symbiont, source, undefined, xx, yy, maxSpawns, true);
			
			if (!instance_exists(inst)) return false;
			
			inst.level = level;
			inst.baseStats.maxHp = maxHp;
			inst.baseStats.maxShield = shields;
			inst.baseStats.meleeLifeSteal = lifeSteal;
			inst.kinDam = kinDam;
			
			//bioBomb - applies bio
			scr_skills_applyBioBomb(inst, source, 4);
			
			//irradiated
			scr_skills_applyIonizingField(inst, source);
			scr_skills_applyVolatile(inst, source);
			
			//cyb aug
			scr_skills_applyCyberneticAugmentation(inst, source, kinDam);

			if (instance_exists(inst)) return true;

		}
	
	}
	
	function skill_medicalExosomes() : skill() constructor {
	
		name = "Medical Exosomes";
		key = "medicalExosomes";
		icon = spr_icon_exosomes;
		txtCol = c_black;
	
		maxLevel = 9;
		maxCharges = 1;
		energyCost = 60;
		
		cooldownTime = 24;
		castCooldownTime = 0.25;
		
		heal = 4;
		allyHeal = 4;
		ticks = 10;
		range = 100;

		description = "Release engineered vesicles that restore health over time\nfor you and nearby biological allies."

		static formatStatsDescription = function() {
		
			var totalHeal = heal * ticks;
			statsDescription = "Heals: " + string(totalHeal) + "HP over 10 seconds";
			statsDescription += "\nRange: " + string(range);
			
		}

		static setupFunc = function(source) {
		
			energyCost = 55 + level * 5;
			heal = 4 + 2 * (level - 1);
			
			var dec = 1 + source.stats.healingPerc * 0.01;

			allyHeal = ceil(heal * dec);
			
			range = 250 + (level - 1) * 25;
			
		}
	
		static castFunc = function(source) {
		
			var inst = instance_create_layer(source.x, source.y, "Instances", obj_exosomes);
			inst.owner = source;
			inst.heal = heal;
			inst.ticks = ticks;
			inst.range = range;
			inst.faction = source.faction;
			inst.allyHeal = allyHeal;
		
			if (instance_exists(inst)) return true;

		}
	
	}
	

	#endregion

	#region engineering

	function skill_miniSpiders() : skill() constructor {
	
		//summon
	
		name = "miniSpiders";
		key = "miniSpiders";
		icon = spr_icon_miniSpiders;
	
		maxLevel = 9;
		levelReq = 5;
		
		maxCharges = 2;
		energyCost = 20;
		cooldownTime = 1.6;
		castCooldownTime = 0.25;
		maxSpawns = 2;
		life = 6;
		shields = 0;
		kinDam = 5;
		chemDam = 5;
	
		description = "Spawn 2 miniature spider drones that explode on impact with their enemies."
		description += "\nSpiders get additional elemental damage according to your highest"
		description += " elemental damage %";

		static sounds = global.data.soundProfiles.miniSpiders;

		static formatStatsDescription = function() {
		
			statsDescription = "Max Spawns: " + string(maxSpawns);
			statsDescription += "\nExplosion power: " + string(explosionPower);
		
		}

		static setupFunc = function(source) {
		
			life = 6;
			maxSpawns = 4 + (level - 1) * 2;
			maxCharges = maxSpawns * 0.5;
			cooldownTime = 1.6 - (level - 1) * 0.1;
			explosionPower = 2.4 + (level - 1) * 0.15;
		
			var ga = scr_skills_findCharSkill("guardianArray", source, false);
		
			if (is_struct(ga)) {
				shields = ga.petShields;
			}
	
		}
	
		static castFunc = function(source) {
		
			var el = scr_stats_getHighestDamPerc(source);
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(200, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
		
			repeat(2) {
				
				var xOff = irandom_range(-8, 8);
				var yOff = irandom_range(-8, 8);
				
				var inst = scr_char_spawnPet(obj_miniSpider, source, life, xx + xOff, yy + yOff, maxSpawns, true);
			
				if (!instance_exists(inst)) return false;
			
				inst.life = life;
				inst.level = level;
				inst.baseStats.maxShield = shields;
				inst.expEl = el;
				inst.explosionPower = explosionPower;
			
				//bio bomb
				scr_skills_applyBioBomb(inst, source, 1);
			
				//irradiated
				scr_skills_applyIonizingField(inst, source);
				scr_skills_applyVolatile(inst, source);
			
			}
			
			var snd = scr_audio_randomSoundFromProfile(sounds);
			
			scr_audio_playSoundAt(snd, xx, yy);

			return true;

		}
	
	}
		
	function skill_naniteSwarm() : skill() constructor {
	
		name = "Nanite Swarm";
		key = "naniteSwarm";
		icon = spr_icon_naniteSwarm;
		
		levelReq = 10;
		
		maxLevel = 10;
	
		cooldownTime = 27;
		energyCost = 82;
		
		reduction = 5;
		damage = 1;
		radius = 1000;
		range = 160;
		
		description = "A swarm of nanobots degrades enemy protective layers,\nreducing their resistance to fire, chemicals and radiation.";
		description += "\nDeals non-elemental damage that ignores all resistances.\nThe frequency of damage"
		description += "is faster for enemies with more\nmaximum health. Exclusing bosses, cannot reduce";
		description += "\nenemies below 50% of their maximum health.";
		
		static formatStatsDescription = function() {
			
			statsDescription = "Damage: " + string(damage);
			statsDescription += "\n\nFire Resistance: -" + string(reduction);
			statsDescription += "\nChemical Resistance: -" + string(reduction);
			statsDescription += "\nRadiation Resistance: -" + string(reduction);
			
		}
		
		static setupFunc = function() {
		
			reduction = 4 + (level - 1) * 2;
			
			damage = level;
			
			energyCost = 72 + (level - 1) * 4;
		
		}
		
		static castFunc = function(source) {
		
			if (!instance_exists(source)) return false;
			
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(range, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
			
			var swarm = instance_create_layer(xx, yy, "Instances", obj_naniteSwarm);
			
			swarm.owner = source;
			swarm.faction = source.faction;
			swarm.reduction = reduction;
			swarm.finalRadius = radius;
			swarm.damage = damage;
			
			scr_audio_playSoundAt(snd_nanites, source.x, source.y);
			
			return true;
		
		}
	
	}

	function skill_chainLightning() : skill() constructor {

		name = "Chain Lightning";
		key = "chainLightning";
		icon = spr_icon_chainLightning;
		maxCharges = 2;
		charges = 2;
		cooldownTime = 5.5;
		energyCost = 30;
		range = 900;
		chains = 1;
		irradiateChance = 0;
		irradiateDamage = undefined;
	
		damage = undefined;
	
		description = "Electricity bounces from target to target\ndealing decreased damage with every jump.";
	
		static formatStatsDescription = function() {
		
			statsDescription = "Targets: " + string(chains + 1);
			statsDescription += "\n\nDamage: " + string(damage.elec) + " electric";
		
		}
	
		static setupFunc = function(source) {
		
			energyCost = 30 + level * 5;
		
			chains = 1 + floor(level / 2);
		
			damage = new damageProfile();
			damage.elec = 25 + 10 * level;
			
			var damKeys = ["elec"];
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.elec * dec);
				array_push(damKeys, "rad");
				
				var ir = scr_skills_getRadiationSicknessData(source, true);
				irradiateChance = ir.chance;
				irradiateDamage = ir.damage;
			
			}	
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
		
		}
	
		static castFunc = function(source) {

			if (!instance_exists(source)) return false;

			var xx = source.aimX;
			var yy = source.aimY;
		
			var nearest = scr_char_targetNearest(source, xx, yy, 2, true);
		
			if (!instance_exists(nearest)) return false;
			if (nearest.id == source.id) return false;
		
			var dist = point_distance(source.x, source.y, nearest.x, nearest.y);
			if (dist > range) return false;
		
			var cx = nearest.x;
			var cy = nearest.y;
		
			var cl = instance_create_layer(cx, cy, "Instances", obj_chainLightning);

			cl.owner = source;
			cl.chainList = [nearest];
			cl.chains = chains;
			cl.damage = damage;
			cl.faction = source.faction;
			cl.irradiateChance = irradiateChance;
			cl.irradiateDamage = irradiateDamage;
			
			//overload
			
			scr_skills_castOverloadChar(source, cx, cy);
		
			return true;
		
		}
	
	}
	
	function skill_EMP() : skill() constructor {

		name = "EMP";
		key = "emp";
		icon = spr_icon_EMP;
		maxLevel = 12;
		
		levelReq = 5;
		
		maxCharges = 1;
		cooldownTime = 4.2;
		energyCost = 60;
		radius = 400;
		muchBonus = 10;
		flashpointDam = undefined;
		irradiateChance = 0;
		irradiateDamage = undefined;

		damage = undefined;
	
		description = "Trigger an electromagnetic pulse which deals electric damage in a circle";
		description += "\naround you. Deals increased damage to mechanical enemies.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Radius: " + string(radius);
			statsDescription += "\nBonus against mech: " + string(mechBonus) + "%";
			statsDescription += "\n\nDamage: " + string(damage.elec) + " electric";
		
		}
	
		static setupFunc = function(source) {
		
			energyCost = 40 + (level - 1) * 4;
			radius = 166 + (level - 1) * 6;
			mechBonus = 3 + (level - 1) * 2;
			
			damage = new damageProfile();
			damage.elec = 31 + (level - 1) * 9;
			
			var damKeys = ["elec"];
			var sk = scr_skills_findCharSkill("decay", source);
			
			if (is_struct(sk)) {
			
				var damPerc = sk.damPerc;
				var dec = damPerc * 0.01;
				damage.rad = ceil(damage.elec * dec);
				array_push(damKeys, "rad");
				
				var ir = scr_skills_getRadiationSicknessData(source, true);
				irradiateChance = ir.chance;
				irradiateDamage = ir.damage;
			
			}	
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			sk = scr_skills_findCharSkill("flashpoint", source);
			if (sk != undefined) flashpointDam = sk.damage;
		
		}
	
		static castFunc = function(source) {

			if (!instance_exists(source)) return false;

			var emp = instance_create_layer(source.x, source.y, "Instances", obj_EMP);
			emp.owner = source;
			emp.damage = damage;
			emp.radius = radius;
			emp.mechBonus = mechBonus;
			emp.irradiateChance = irradiateChance;
			emp.irradiateDamage = irradiateDamage;
			
			//flashpoint
			if (is_struct(flashpointDam)) {

				var bg = instance_create_layer(source.x, source.y, "Instances", obj_burningGround);
				bg.source = source;
				bg.damage = flashpointDam;
				bg.radius = radius;
				bg.faction = source.faction;
				bg.life = 4;
				
			}
			
			//overload
			scr_skills_castOverloadChar(source, source.x, source.y);
		
			return true;
		
		}
	
	}

	function skill_turret() : skill() constructor {
	
		//summon
	
		name = "Auto-Turret";
		key = "turret";
		icon = spr_icon_turret;
		maxLevel = 10;
		maxCharges = 1;
		charges = 1;
		energyCost = 50;
		cooldownTime = 18;
		castCooldownTime = 0.2;
		maxSpawns = 2;
		clips = 2;
		ammoPerClip = 18;
		maxHp = 150;
		shields = 0;
		kinDam = 8;
		flashpointDam = undefined;
	
		description = "Deploy an automated stationary gun that fires until its ammo runs out.\n"
		description += "Flat damage bonuses and effects that apply to your weapons also apply\nto the turret's bullets.";
	
		static formatStatsDescription = function() {
	
			var ammo = clips * ammoPerClip;
		
			statsDescription = "HP: " + string(maxHp);
			statsDescription += "\nAmmo: " + string(ammo) + " (" + string(clips) + " clips X " + string(ammoPerClip) + " ammo per clip)";
			statsDescription += "\nDamage: " + string(kinDam) + " kinetic";
	
		}

		static setupFunc = function(source) {
		
			energyCost = 50 + (level - 1) * 5;
			maxHp = 200 + (level - 1) * 20;
			kinDam = 8 + (level - 1) + level div 5;
			shields = 0;
		
			clips = 2;
			ammoPerClip = 18;

			for (var i = 1; i <= level; i++) {

			    if (i mod 3 == 0) {
			        clips++;
			    } else {
			        ammoPerClip += 2;
			    }

			}
	
			var ga = scr_skills_findCharSkill("guardianArray", source, false);
		
			if (is_struct(ga)) {
				shields = ga.petShields;
			}
			
			var sk = scr_skills_findCharSkill("flashpoint", source);
			if (sk != undefined) flashpointDam = sk.damage;
	
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(200, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
		
			var existing = 0;
		
			var inst = scr_char_spawnPet(obj_turret, source, undefined, xx, yy, maxSpawns);
			inst.clips = clips;
			inst.ammoPerClip = ammoPerClip;
			inst.level = level;
			inst.baseStats.maxHp = maxHp;
			inst.kinDam = kinDam;
			inst.baseStats.maxShield = shields;
			
			//flashpoint
			if (is_struct(flashpointDam)) {

				var bg = instance_create_layer(inst.x, inst.y, "Instances", obj_burningGround);
				bg.source = source;
				bg.damage = flashpointDam;
				bg.radius = 120;
				bg.faction = source.faction;
				bg.life = 4;
			
			}
			
			//bioBomb - applies bio
			scr_skills_applyBioBomb(inst, source, 3);
			
			//irradiated
			scr_skills_applyIonizingField(inst, source);
			scr_skills_applyVolatile(inst, source);
			
			//cyb aug
			scr_skills_applyCyberneticAugmentation(inst, source, kinDam);

			if (instance_exists(inst)) return true;

		}
	
	}
	
	function skill_mech() : skill() constructor {
	
		name = "M.E.K";
		key = "mech";
		icon = spr_icon_mech;
		maxLevel = 12;
		levelReq = 10;
		
		
		maxCharges = 1;
		energyCost = 90;
		cooldownTime = 30;
		castCooldownTime = 0.2;
		maxSpawns = 1;
		maxHp = 300;
		kinDam = 22;
		shields = 0;
		txtCol = c_white;
	
		description = "Deploy a Mobile Electronic Killer to fight by your side."
		description += " Flat damage bonuses\nand effects that apply to your weapons also apply to the M.E.K's bullets.";
		description += "\nM.E.K fights until it dies and then explodes.";
		
		static formatStatsDescription = function() {
	
			statsDescription = "HP: " + string(maxHp);
			statsDescription += "\nDamage: " + string(kinDam) + " kinetic";
	
		}

		static setupFunc = function(source) {
		
			energyCost = 90;
			maxHp = 300 + (level - 1) * 25;
			
			kinDam = 22 + (level - 1) * 2;
			shields = 0;
		
			var ga = scr_skills_findCharSkill("guardianArray", source, false);
		
			if (is_struct(ga)) {
				shields = ga.petShields;
			}
	
		}
	
		static castFunc = function(source) {
		
			var aimX = source.aimX;
			var aimY = source.aimY;
		
			var gunX = source.gunX;
			var gunY = source.gunY;
		
			var dir = point_direction(gunX, gunY, aimX, aimY);
		
			var aimDist = point_distance(gunX, gunY, aimX, aimY);
			var dist = min(200, aimDist);
		
			var xx = gunX + lengthdir_x(dist, dir);
			var yy = gunY + lengthdir_y(dist, dir);
		
			var existing = 0;
		
			var inst = scr_char_spawnPet(obj_mechPet, source, undefined, xx, yy, maxSpawns, true);
			inst.level = level;
			inst.baseStats.maxHp = maxHp;
			inst.kinDam = kinDam;
			inst.baseStats.maxShield = shields;
			
			//bioBomb - applies bio
			scr_skills_applyBioBomb(inst, source, 5);
			
			//irradiated
			scr_skills_applyIonizingField(inst, source);
			scr_skills_applyVolatile(inst, source);
			
			//cyb aug
			scr_skills_applyCyberneticAugmentation(inst, source, kinDam);

			if (instance_exists(inst)) return true;

		}
	
	}

	#endregion

#endregion

#region PASSIVES

	#region physics

	function skill_joltzmanShield() : skill() constructor {

		name = "Joltzman Shield";
		key = "joltzmanShield";
		icon = spr_icon_joltzmanShield;
		txtCol = c_black;
		maxLevel = 3;
		
		levelReq = 5;
	
		description = "Grants you shield points.";
	
		static setupFunc = function(source) {
	
			passives = {
	
				maxShield: level
	
			};
	
		}
	
	}
	
	function skill_radiationSickness() : skill() constructor {

		name = "Radiation Sickness";
		key = "radiationSickness";
		icon = spr_icon_forceField;
		maxLevel = 9;
		damage = undefined;
		chance = 0;
		
		levelReq = 10;
	
		description = "Certain skills have a chance of applying irradiated to";
		description += "\nenemies, causing them to take damage over time.";
		description += "\n\nApplies to:";
		description += "\n- Radioactive Weapons\n- Ionizing Field\n- Particle Shower\n- Antimatter Blast\n- Any skill affected by Decay";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Irradiate Chance: " + string(chance) + "%";
			statsDescription += "\nDamage: " + string(damage.rad * 12) + " radiation over 12s";
			
		}
		
		static setupFunc = function(source) {
	
			chance = 12 + (level - 1) * 3;
	
			damage = new damageProfile();
	
			damage.rad = 5 + (level - 1) * 2;

			var damKeys = ["rad"];
	
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
	
		}
		
	}
	
	function skill_ionizingField() : skill() constructor {

		name = "Ionizing Field";
		key = "ionizingField";
		icon = spr_icon_irradiated;
		txtCol = c_white;
		maxLevel = 9;
		
		damage = undefined;
		freq = 0.25;
		radius = 100;
		
		levelReq = 10;
	
		description = "You and your summons constantly deal radiation damage to nearby enemies.\nIgnores shields.";
	
		static formatStatsDescription = function() {
		
			var secs = 1 / freq;
			statsDescription = "Radius: " + string(radius);
			statsDescription += "\nDamage: " + string(damage.rad) + " radiation every " + string(secs) + " seconds";
		
		}
	
		static setupFunc = function(source) {

			damage = new damageProfile();
			damage.rad = 10 + (level - 1) * 4;
			
			var damTypes = ["radDam"];
			
			damage = scr_stats_calculateSkillDamage(source, damage, damTypes);
			
			freq = 0.3 + (level - 1) * 0.0125;
			radius = 180 + (level - 1) * 12;
	
		}
		
		static extraEffects = function(source) {
		
			var ir = instance_create_layer(source.x, source.y, "Instances", obj_ionizingField);
			ir.caster = source;
			ir.owner = source;
			ir.damage = damage;
			ir.freq = freq;
			ir.radius = radius;
		
		}
	
	}
	
	function skill_leadCoat() : skill() constructor {

		name = "Lead Coat";
		key = "leadCoat";
		icon = spr_icon_leadCoat;
		txtCol = c_white;
		maxLevel = 4;
		
		description = "Increases your radiation resistance.";
	
		static setupFunc = function(source) {
	
			passives = {
	
				radRes: 4 + 4 * level
	
			};
	
		}
	
	}
	
	function skill_vacuumEnergy() : skill() constructor {

		name = "Vacuum Energy";
		key = "vacuumEnergy";
		icon = spr_icon_vacuumEnergy;
		txtCol = c_white;
		maxLevel = 9;
		
		levelReq = 5;
		
		description = "Harness the energy of virtual particles as they emerge from the quantum vacuum.";
	
		static setupFunc = function(source) {
	
			passives = {
	
				energyRegen: 0.25 + 0.25 * level
	
			};
	
		}
	
	}
	
	function skill_predictiveModelling() : skill() constructor {

		name = "Predictive Modelling";
		key = "predictiveModelling";
		icon = spr_icon_predictiveModelling;
		txtCol = c_white;
		maxLevel = 8;
		
		description = "Advanced predictive models continuously calculate incoming trajectories,"
		description += "\nallowing you to avoid the most dangerous impacts.";
	
		static setupFunc = function(source) {
	
			passives = {
	
				da: 5 + (level - 1) * 5
	
			};
	
		}
	
	}
	
	function skill_decay() : skill() constructor {

		name = "Decay";
		key = "decay";
		icon = spr_icon_decay;
		txtCol = c_white;
		maxLevel = 8;
		levelReq = 10;
		damPerc = 4;
		
		description = "Adds radiation damage to certain abilites.\nThe extra damage is proportional to the\nability's primary damage element.";
		description += "\n\nAffected abilites: ";
		description += "\n- Singularity\n- Bio Bomb\n- Tendrils\n- Vestigial Organ\n- Noxious Gas\n- Flamethrower\n- Thermite Charge\n- Chain Lightning\n- EMP";
		//
		static formatStatsDescription = function() {
		
			statsDescription = "Damage: " + string(damPerc) + "% of primary damage";
		
		}
	
		static setupFunc = function(source) {
	
			damPerc = 8 + (level - 1) * 6;
	
		}
	
	}
	
	function skill_radioactiveBullets() :skill() constructor {
	
		name = "Radioactive Weapons";
		key = "radioactiveBullets";
		icon = spr_icon_radioactiveBullets;
		maxLevel = 6;
		
		chance = 3;
		damage = undefined;
		radius = 50;
		radDam = 0;
	
		description = "Your projectiles and melee attacks deal extra radiation damage and\n";
		description += "have a chance to detonate, dealing additonal area radiation damage.";
		
		static formatStatsDescription = function() {

			statsDescription = "Detonation Chance: " + string(chance) + "%";
			statsDescription += "\nDamage Radius: " + string(radius);
			statsDescription += "\nArea Damage: " + string(damage.rad) + " radiation";
		
		}
		
		static extraEffects = function(source) {
			
			var func = scr_effects_radioactiveBullet;
			scr_char_addBulletFunc(source, func);
			scr_char_addMeleeFunc(source, func);
			
		}
		
		static setupFunc = function(source) {
	
			chance = level * 2;
	
			radius = 75 + (level - 1) * 5;

			damage = new damageProfile();
		
			damage.rad = 22 + (level - 1) * 4;
			damage = scr_stats_calculateSkillDamage(source, damage, ["rad"]);
			
			passives = {
		
				radDam: level
		
			}
	
		}
	
	}
	
	function skill_kineticImpact() :skill() constructor {
	
		name = "Kinetic Impact";
		key = "kineticImpact";
		icon = spr_icon_radioactiveBullets;
		maxLevel = 6;
		
		chance = 1;
		
		scale = 86;
	
		description = "Your projectiles and melee attacks deal increased kinetic damage\n";
		description += "and have a chance to repeat damage to the primary target.\n";
		description += "This also releases a damaging kinetic shockwave.\n";
		description += "The shockwave damage is relative to weapon damage.\n";
		description += "Repeated and shockwave damage ignore shields.";
		
		static formatStatsDescription = function() {

			statsDescription = "Repeated Damage Chance: " + string(chance) + "%";
			statsDescription += "\nShockwave Area: " + string(scale);
		
		}
		
		static extraEffects = function(source) {
			
			var func = scr_effects_kineticImpact;
			scr_char_addBulletFunc(source, func);
			scr_char_addMeleeFunc(source, func);
			
		}
		
		static setupFunc = function(source) {
	
			chance = 4 + level * 2;
			scale = 62 + level * 4;

			passives = {
		
				kinDam: level
		
			}
	
		}
	
	}
	
	#endregion

	#region chemistry

	function skill_flashpoint() : skill() constructor {

		name = "Flashpoint";
		key = "flashpoint";
		icon = spr_icon_flashpoint;
		maxLevel = 8;
		damage = undefined;
		
		levelReq = 10;
	
		description = "Certain abilities create burning ground where they are cast.";
		description += "\n\nAffected abilites: ";
		description += "\n- Particle Shower\n- Fungal Turret\n- Auto-Turret\n- EMP";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Bunring Ground Damage: " + string(damage.fire * 2) + " fire p/s";
		
		}
		
		static setupFunc = function(source) {
	
			damage = new damageProfile();
	
			damage.fire = 6 + (level - 1) * 2;

			var damKeys = ["fire"];
			
			var napalm = scr_skills_findCharSkill("napalm", source);
			
			if (napalm != undefined) {

				damage.chem = napalm.chemDam;
				array_push(damKeys, "chem");
				
			}
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
	
		}
		
	}
	
	function skill_flammable() : skill() constructor {

		name = "Flammable";
		key = "flammable";
		icon = spr_icon_flamethrower;
		maxLevel = 9;
		burnDamage = undefined;
		burnChance = 0;
		
		levelReq = 5;
	
		description = "Burning ground and flamethrower have a chance to set";
		description += "\nenemies on fire, causing them to take damage over time.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Burn Chance: " + string(burnChance) + "%";
			statsDescription += "\nDamage: " + string(burnDamage.fire * 8) + " fire over 8s";
			
		}
		
		static setupFunc = function(source) {
	
			burnChance = 12 + (level - 1) * 3;
	
			burnDamage = new damageProfile();
	
			burnDamage.fire = 6 + (level - 1) * 3;

			var damKeys = ["fire"];
	
			burnDamage = scr_stats_calculateSkillDamage(source, burnDamage, damKeys);
	
		}
		
	}
	
	function skill_caustic() : skill() constructor {

		name = "Caustic";
		key = "caustic";
		icon = spr_icon_acidFlasks;
		maxLevel = 9;
		damage = undefined;
		chance = 0;
		
		levelReq = 10;
	
		description = "Acid pools and noxious gas have a chance to corrode";
		description += "\nenemies, causing them to take damage over time.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Corrode Chance: " + string(chance) + "%";
			statsDescription += "\nDamage: " + string(damage.chem * 8) + " chemical over 8s";
			
		}
		
		static setupFunc = function(source) {
	
			chance = 12 + (level - 1) * 3;
	
			damage = new damageProfile();
	
			damage.chem = 6 + (level - 1) * 3;

			var damKeys = ["chem"];
	
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
	
		}
		
	}
	
	function skill_volatile() : skill() constructor {

		name = "Volatile";
		key = "volatile";
		icon = spr_icon_flamethrower;
		maxLevel = 8;
		levelReq = 5;
		
		chance = 5;
		bgDam = undefined;
		bgRadius = 80;
		bgLife = 4;
		expDam = undefined;
		expRadius = 40;
		
		description = "When you and your summons are damaged there is a chance to create";
		description += "\na fiery explosion which leaves behind burning ground.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Chance: " + string(chance) + "%";
			statsDescription += "\n\nExplosion Damage: " + string(expDam.fire) + " fire";
			statsDescription += "\nExplosion Radius: " + string(expRadius);
			statsDescription += "\nBurning Ground Damage: " + string(bgDam.fire * 2) + " fire p/s";
			statsDescription += "\nBurning Ground Radius: " + string(bgRadius);
			
		}
		
		static setupFunc = function(source) {
	
			chance = 4 + (level - 1) * 2;
	
			bgRadius = 80 + level * 4;
			bgLife = 4;
		
			bgDam = new damageProfile();
		
			bgDam.fire = 8 + (level - 1) * 4;
			
			var damKeys = ["fire"];
			
			var napalm = scr_skills_findCharSkill("napalm", source);
			
			if (napalm != undefined) {
				
				bgDam.chem = napalm.chemDam;
				array_push(damKeys, "chem");
				
			}
			
			bgDam = scr_stats_calculateSkillDamage(source, bgDam, damKeys);
			
			expDam = new damageProfile();
			
			expDam.fire = 12 + level * 3;
			
			expDam = scr_stats_calculateSkillDamage(source, expDam, ["fire"]);
			
			expRadius = 68 + level * 4;
			
	
		}
		
		static extraEffects = function(source) {
		
			var vt = instance_create_layer(source.x, source.y, "Instances", obj_volatile);
			
			vt.owner = source;
			vt.caster = source;
			vt.chance = chance;
			
			vt.expDam = expDam;
			vt.expRadius = expRadius;
			vt.bgDam = bgDam;
			vt.bgLife = bgLife;
			vt.bgRadius = bgRadius;
		
		}
		
	}

	function skill_napalm() : skill() constructor {

		name = "Napalm";
		key = "napalm";
		icon = spr_icon_napalm;
		maxLevel = 9;
		fireDam = 4;
		chemDam = 4;
		
		levelReq = 5;
	
		description = "Your acid pools deal fire damage in addition to chemical damage.";
		description += "\nBurning ground deals chemical damage in addition to fire damage.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Acid Pool Fire Damage: " + string(fireDam) + " p/s";
			statsDescription += "\nBurning Ground Chemical Damage: " + string(chemDam * 2) + " p/s";
			
		}
		
		static setupFunc = function(source) {
	
			fireDam = 4 + (level - 1);
			chemDam = 4 + (level - 1) * 2;
	
		}
	
	}

	function skill_PPE() : skill() constructor {

		name = "PPE";
		key = "PPE";
		icon = spr_icon_PPE;
		maxLevel = 6;
	
		description = "Increases your chemical and fire resistances.";
	
		passives = {
	
			chemRes: 3,
			fireRes: 3
	
		};
	
		static setupFunc = function(source) {
	
			passives = {
	
				chemRes: 2 + 3 * level,
				fireRes: 2 + 3 * level
	
			};
	
		}
	
	}
	
	function skill_medicalSynthesis() : skill() constructor {

		name = "Pharmaceutical Synthesis";
		key = "medicalSynthesis";
		icon = spr_icon_medicalSynthesis;
		txtCol = c_black;
		maxLevel = 4;
		
		description = "The first point increases your maximum stim packs by 1.\nEach point increases stim pack regeneration rate.";
	
		static setupFunc = function(source) {
	
			passives = {
	
				maxStimPacks: 1,
				stimPackRegen: level * 0.1
	
			};
	
		}
	
	}
	
	function skill_acidicBullets() : skill() constructor {

		name = "Acidic Weapons";
		key = "acidicBullets";
		icon = spr_icon_acidicBullets;
		maxLevel = 6;
		
		chance = 3;
		damage = undefined;
		radius = 40;
		life = 5;
		chemDam = 1;
	
		description = "Your projectiles and melee attacks deal extra chemical damage and\n";
		description += "have a chance of creating acid pools where they collide.";
		
		static formatStatsDescription = function() {

			statsDescription = "Acid Pool Chance: " + string(chance) + "%";
			statsDescription += "\nAcid Pool Radius: " + string(radius);
			statsDescription += "\nAcid Pool Duration: " + string(life) +" seconds";
			statsDescription += "\nAcid Pool Damage: " + string(damage.chem) + " chemical p/s";
		
		}
		
		static extraEffects = function(source) {
			
			var func = scr_effects_acidicBullet;
			
			scr_char_addBulletFunc(source, func);
			scr_char_addMeleeFunc(source, func);
			
		}
		
		static setupFunc = function(source) {
	
			chance = level * 2;
	
			radius = 40 + level * 2;
			life = 4.5 + level * 0.5;
		
			damage = new damageProfile();
		
			damage.chem = 6 + 2 * level;
			
			var damKeys = ["chem"];
			
			var napalm = scr_skills_findCharSkill("napalm", source);
			
			if (napalm != undefined) {
				
				damage.fire = napalm.fireDam;
				array_push(damKeys, "fire");
				
			}
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			passives = {
		
				chemDam: level
		
			}
	
		}
	
	}
	
	

	#endregion

	#region biology

	function skill_bioBomb() : skill() constructor {
	
		name = "Bio-Bomb";
		key = "bioBomb";
		icon = spr_icon_exosomes;
		txtCol = c_black;
	
		levelReq = 10;
	
		maxLevel = 6;

		damPerc = 5;
		poolDam = 5;

		description = "When a biological summon dies, it explodes with chemical damage\nproportional to its maximum health and leaves behind acid pools."
		description += "\n\nWhen fully upgraded, non-biological summons count as biological.";
		
		static formatStatsDescription = function() {
		
			statsDescription = "Explosion damage: " + string(damPerc) + "% of maximum health";
			statsDescription += "\nAcid pool damage: " + string(poolDam.chem) + " chemical p/s";
			
			if (level >= maxLevel) statsDescription += "\n\nAll summons are biological.";
			
		}

		static setupFunc = function(source) {
		
			damPerc = 5 + (level - 1) * 3;
			
			poolRadius = 40 + level * 2;
		    poolLife = 4.5 + level * 0.5;
			
			poolDam = new damageProfile();
			poolDam.chem = 6 + 2 * level;
			
			var damKeys = ["chem"];
			
			var sk = scr_skills_findCharSkill("napalm", source);
			
			if (is_struct(sk)) {
			
				poolDam.fire = sk.fireDam;
				array_push(damKeys, "fire");
			
			}
			
			poolDam = scr_stats_calculateSkillDamage(source, poolDam, damKeys);
			
		}
	
	}
	
	function skill_powerOverwhelming() : skill() constructor {

		name = "Power Overwhelming";
		key = "powerOverwhelming";
		icon = spr_icon_enhancedHomeostasis;
		maxLevel = 10;
		levelReq = 10;
		
		levelReq = 5;
	
		description = "Pushes the body's biological functions beyond their natural limits,\nvastly enhancing vitality and regenerative capabilities.";
		
		passives = {
	
	
		};
	
		static setupFunc = function(source) {

			var lev = (level - 1);
	
			passives = {

				hpRegenPerc: 6 + lev * 2,
				healingPerc: 6 + lev * 2,
				maxHp: 10 + lev * 5,
				maxEnergy: 10 + lev * 5
	
			};
	
		}
	
	}

	function skill_muscleGrowth() : skill() constructor {

		name = "Myostatin Inhibitor";
		key = "muscleGrowth";
		icon = spr_icon_myostatinInhibitor;
		maxLevel = 6;
		
		levelReq = 5;
	
		description = "Block the body's natural limit on muscle growth, increasing\nyour melee damage";
		description += " and melee recharge speed.";
		
		passives = {
	
			meleeDamPerc: 5
	
		};
	
		static setupFunc = function(source) {
	
			passives = {
	
				meleeDamPerc: 5 + (level -1) * 4,
				meleeRechargeSpeed: level * 2
	
			};
	
		}
	
	}
	
	function skill_crisper() : skill() constructor {

		name = "Crisper";
		key = "crisper";
		icon = spr_icon_crisper;
		maxLevel = 10;
		//damPerc = 8;
		//hpPerc = 8;
	
		description = "Edit your biological summons' genes\nto make them deadlier and crisper.";
	
		//static formatStatsDescription = function() {
		
		//	//statsDescription = "Damage: +" + string(damPerc) + "%";
		//	//statsDescription += "\nHealth: +" + string(hpPerc) + "%";
		
		//}
	
		static setupFunc = function(source) {

			var damPerc = 6 + (level - 1) * 4;
			var hpPerc = 6 + (level - 1) * 4;
			
			passives = {
		
				summonHpPerc: hpPerc,
				summonDamPerc: damPerc
		
			}
	
		}
	
	}
	
	function skill_chitin() : skill() constructor {

		name = "Chitin";
		key = "chitin";
		icon = spr_icon_chitin;
		maxLevel = 8;
		
		levelReq = 5;
	
		description = "You grow a chitinous exoskeleton, increasing your maximum health and all resistances.";
	
		static setupFunc = function(source) {
	
			var res = 1 + level + floor(level / 2);
			var maxHp = level * 10 + ceil(level / 2) * 5;

			passives = {

				maxHp: maxHp,
				kinRes: res,
				fireRes: res,
				chemRes: res,
				elecRes: res,
				radRes: res

			};
	
		}
	
	}
	
	function skill_collagenReinforcement() : skill() constructor {

		name = "Collagen Reinforcement";
		key = "collagenReinforcement";
		icon = spr_icon_collagen;
		maxLevel = 5;
		
		levelReq = 10;
	
		description = "Modify collagen fibres to increase tissue strength.\nIncreases melee resistance.";
	
		static setupFunc = function(source) {
	
			passives = {
	
				meleeRes: level * 4
	
			};
	
		}
	
	}
	
	function skill_adrenalGlands() : skill() constructor {

		name = "Enlarged Adrenal Glands";
		key = "adrenalGlands";
		icon = spr_icon_adrenalGlands;
		maxLevel = 8;
	
		description = "Your adrenal glands produce more adrenaline and cortisole.";
		description += "\nThe first point gives you +1 dash charge. Each subsequent";
		description += "\npoint increases dash recharge speed.";
		
		static setupFunc = function(source) {
	
			passives = {
	
				maxDashes: 1,
				//dashRegen: 0.02 + 0.02 * level
	
			};
	
			if (level > 1) passives.dashRegen = 0.03 * (level - 1);
	
		}
	
	}
	
	function skill_homeostasis() : skill() constructor {

		name = "Enhanced Homeostasis";
		key = "homeostasis";
		icon = spr_icon_enhancedHomeostasis;
		maxLevel = 10;
	
		description = "Implanted bioengineered cells improve your maximum health\nand health regeneration";
	
		static setupFunc = function(source) {
	
			passives = {
	
				maxHpPerc : 5 + (level * 3),
				hpRegen: 0.25 + 0.25 * level
	
			};
	
		}
	
	}
	
	function skill_radiotrophy() : skill() constructor {

		name = "Radiotrophic Cells";
		key = "radiotrophy";
		icon = spr_icon_radiotrophy;
		maxLevel = 6;
		
		levelReq = 5;
		
		recharge = 4;
		
		description = "Your cells absorb ionizing radiation and convert it into energy.";
		description += "\nYou gain radiation resistance, and when you take radiation damage";
		description += "\nyou recharge energy points.";
		
		
		static formatStatsDescription = function() {
		
			statsDescription = "Recharge Maximum: " + string(recharge);
		
		}
		
		static setupFunc = function(source) {
	
			recharge = level;
			
			passives = {
			
				radRes: 2 + level * 2
			
			}
	
		}
		
		static extraEffects = function(source) {
		
			var func = function(char) {
				
				if (char.hp < char.prevHp) {
					
					if (!is_struct(char.mostRecentDamage)) exit;
					
					var radDam = char.mostRecentDamage.rad;
					
					if (radDam < 1) exit;
					
					var sk = scr_skills_findCharSkill("radiotrophy", char);
					
					if (!is_struct(sk)) exit;
					
					var rechargeAmount = min(sk.recharge, radDam);
					
					scr_char_rechargeEnergy(char, rechargeAmount);
					
				}
				
			}
			
			scr_char_addConstantFunc(source, func);
		
		}
	
	}

	#endregion

	#region engineering
	
	function skill_overload(): skill() constructor {
	
		name = "Overload";
		key = "overload";

		icon = spr_icon_thermite;
		
		levelReq = 10;
		maxLevel = 10;
		
		faction = undefined;
		damage = undefined;
		projectiles = 6;
		
		description = "Certain skills release a powerful wave of energy.";
		description += "\n\nAffected abilites: ";
		description += "\n- Thermite Charge";
		description += "\n- Singularity";
		description += "\n- Force Field";
		description += "\n- EMP";
		description += "\n- Chain Lightning";
		description += "\n- Particle Shower";
		description += "\n- Fungal Turret";
		
		static formatStatsDescription = function() {

			statsDescription = "Projectiles: " + string(projectiles);
			statsDescription += "\nDamage:";
			statsDescription += "\n - " + string(damage.fire) + " fire";
			statsDescription += "\n - " + string(damage.rad) + " radiaton";
			statsDescription += "\n - " + string(damage.elec) + " electric";
		
		}
	
		static setupFunc = function(source) {
	
			faction = source.faction;
	
			projectiles = 10 + level * 3;
			
			if (level == 1) projectiles ++;
	
			damage = new damageProfile();
			
			var fireDam = 8 + level * 2;
			var otherDam = 6 + level + level div 2;
			
			if (level == maxLevel) otherDam ++;
			
			damage.fire = fireDam;
			damage.rad = otherDam;
			damage.elec = otherDam;
			
			damage = scr_stats_calculateSkillDamage(source, damage, ["fire", "rad", "elec"]);
			
		}
		
	}

	function skill_cyberneticAugmentation() : skill() constructor {
		
		name = "Cybernetic Augmentation";
		key = "cyberneticAugmentation";

		icon = spr_icon_targetingMonocle;
		txtCol = c_white;
		levelReq = 10;
		maxLevel = 12;
		
		flatDam = 0;
		damPerc = 0;
		
		description = "Biological summons count as mechanical as well as biological.";
		description += "\nAll mechanical summons gain flat electric damage."
	
		static formatStatsDescription = function() {

			statsDescription = "Electric damage: " + string(flatDam) + " + " + string(damPerc) + "% of base damage";
		
		}
	
		static setupFunc = function(source) {
	
			flatDam = level;
			damPerc = 10 + (level - 1) * 2;
			
			if (level == maxLevel) damPerc ++;
	
		}
		
	}

	function skill_targetingMonocle() : skill() constructor {

		name = "Targeting Monocle";
		key = "targetingMonocle";

		icon = spr_icon_targetingMonocle;
		txtCol = c_white;
		maxLevel = 8;
		
		description = "An augmented reality monocle highlights enemy weak points";
		description += "\nimproving the precision of your attacks."
	
		static setupFunc = function(source) {
	
			passives = {
	
				oa: 4 + (level - 1) * 3
	
			};
	
		}
	
	}

	function skill_rubberBoots() : skill() constructor {

		name = "Rubber Boots";
		key = "rubberBoots";
		icon = spr_icon_rubberBoots;
		maxLevel = 4;
		txtCol = c_black;
	
		description = "Increases your electric resistance.";
	
		passives = {
	
			elecRes: 4
	
		};
	
		static setupFunc = function(source) {
	
			passives = {
	
				elecRes: 4 + 4 * level
	
			};
	
		}
	
	}

	function skill_kevlar() : skill() constructor {

		name = "Kevlar";
		key = "kevlar";
		icon = spr_icon_kevlar;
		maxLevel = 5;
	
		description = "Increases your kinetic resistance.\nWhen fully upgraded, increases your projectile resistance";
	
		passives = {
	
			kinRes: 4 * level
	
		};
	
		static setupFunc = function(source) {
	
			passives = {
	
				kinRes: min(4 * level, 16)
	
			};
			
			if (level == maxLevel) passives.projRes = 10;
	
		}
	
	}

	function skill_gunsmith() : skill() constructor {

		name = "Gunsmith";
		key = "gunsmith";
		icon = spr_icon_gunsmith;
		maxLevel = 6;
		
		levelReq = 5;
	
		description = "Modify your guns so that they deal more damage";
		description += "\nand fire faster.";
		
		passives = {
	
			gunDamPerc: 5
	
		};
	
		static setupFunc = function(source) {
	
			passives = {
	
				gunDamPerc: 5 + (level - 1) * 4,
				gunFireRate: level * 2
	
			};
	
		}
	
	}

	function skill_guardianArray() : skill() constructor {

		name = "Guardian Array";
		key = "guardianArray";
		icon = spr_icon_guardianArray;
		petShields = 1;
		maxLevel = 3;
		levelReq = 5;

		description = "Your summons get a shield.";
	
		static formatStatsDescription = function() {
	
			statsDescription = "Summon Shield Points: " + string(petShields);
	
		}
	
		static setupFunc = function(source) {
	
			petShields = level;
	
		}
	
	}
	
	function skill_shieldBattery() : skill() constructor {

		name = "Shield Battery";
		key = "shieldBattery";
		icon = spr_icon_shieldBattery;
		maxLevel = 6;
		levelReq = 5;


		description = "The first point grants you +1 shield point.";
		description += "\nEach subsequent point decreases shield regen delay\nand increases shield regen rate.";
	
		static setupFunc = function(source) {
	
			passives = {
			
				maxShield: 1,


			};
	
			if (level > 1) {
			
				passives.shieldRegenDelay = -0.1 * (level - 1);
				passives.shieldRegen = 0.05 * (level -1);
			
			}
	
		}
	
	}
		
	function skill_incendiaryBullets() : skill() constructor {

		name = "Incendiary Weapons";
		key = "incendiaryBullets";
		icon = spr_icon_incendiaryBullets;
		maxLevel = 6;
		levelReq = 10;
		
		chance = 3;
		damage = undefined;
		radius = 100;
		life = 4;
		fireDam = 1;
	
		description = "Your projectiles and melee attacks deal extra fire damage and\n";
		description += "have a chance of creating burning ground where they collide.";
		
		static formatStatsDescription = function() {

			statsDescription = "Burning Ground Chance: " + string(chance) + "%";
			statsDescription += "\nBurning Ground Radius: " + string(radius);
			statsDescription += "\nBurning Ground Duration: " + string(life) +" seconds";
			statsDescription += "\nBurning Ground Damage: " + string(damage.fire * 2) + " fire p/s";
		
		}
		
		static extraEffects = function(source) {
			
			var func = scr_effects_incendiaryBullet;
			
			scr_char_addBulletFunc(source, func);
			scr_char_addMeleeFunc(source, func);
			
		}
		
		static setupFunc = function(source) {
	
			chance = level * 2;
	
			radius = 80 + level * 4;
			life = 4;
		
			damage = new damageProfile();
		
			damage.fire = 8 + (level - 1) * 4;
			
			var damKeys = ["fire"];
			
			var napalm = scr_skills_findCharSkill("napalm", source);
			
			if (napalm != undefined) {
				
				damage.chem = napalm.chemDam;
				array_push(damKeys, "chem");
				
			}
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			passives = {
		
				fireDam: level
		
			}
	
		}
	
	}
	
	function skill_electricBullets() : skill() constructor {

		name = "Electric Weapons";
		key = "electricBullets";
		icon = spr_icon_electricBullets;
		maxLevel = 6;
		levelReq = 10;
		
		chance = 3;
		damage = undefined;
		targets = 3;
	
		description = "Your projectiles and melee attacks deal extra electric damage and\n";
		description += "have a chance of shocking nearby enemies.";
		
		static formatStatsDescription = function() {

			statsDescription = "Shock Chance: " + string(chance) + "%";
			statsDescription += "\nShock Damage: " + string(damage.elec * 2) + " electric";
			statsDescription += "\nTargets: " + string(targets);
			
		}
		
		static extraEffects = function(source) {
			
			var func = scr_effects_electricBullet;
			
			scr_char_addBulletFunc(source, func);
			scr_char_addMeleeFunc(source, func);
			
		}
		
		static setupFunc = function(source) {
	
			chance = level * 2;
			targets = 2 + level;
		
			damage = new damageProfile();
		
			damage.elec = 6 + (level - 1) * 3;
			
			var damKeys = ["elec"];
			
			damage = scr_stats_calculateSkillDamage(source, damage, damKeys);
			
			passives = {
		
				elecDam: level
		
			}
	
		}
	
	}
	
	#endregion

#endregion