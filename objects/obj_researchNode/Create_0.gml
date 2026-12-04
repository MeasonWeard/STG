rc = global.researchController;

projectConstructor = undefined;
project = undefined;

setup = true;
research = global.researchController.research;

mouseHover = false;

desc = undefined;
cont = undefined;
progress = 0;

active = false;

isCurrent = false;

levelupReady = false;
lurX = x + sprite_width + sprite_get_width(spr_lvlUp) * 0.5 + 2;
lurY = y - 4;