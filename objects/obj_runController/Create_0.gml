global.runController = self;

sc = noone;

gameState = "running";
runLevel = 1;
extraLevel = 0;
restartOnDeath = false;

zoneConstructor = undefined;
generateMap = true;
generateWeights = true;
levelWeights = [];

minorGroups = [];
majorGroups = [];
generateGroups = true;

zoneInst = undefined;
map = undefined;
startPos = undefined;

startX = 0;
startY = 0;

posX = 0;
posY = 0;

miniMap = undefined;

currentCell = undefined;

firstStage = true;

resources = {};
loot = {};
uniqueLoot = [];

uniqueChance = 1.25;