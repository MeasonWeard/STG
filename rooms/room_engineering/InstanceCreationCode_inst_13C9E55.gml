var tempClass = new class_engineering();

var classBonuses = scr_class_formatClassBonuses(tempClass);

major = classBonuses.major;

txt = major;

var classNum = scr_data_safeStructGet(global.selectedClass, "classNum", 1);

if (classNum == 2) {

	col = c_grey;
	
}