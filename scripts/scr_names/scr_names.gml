function scr_names_alienBoss(level){

	var newName = "";

	//prefix

	var prefix = "";
	var prefixes = [];

	if (level >= 5) {
	
		prefixes = ["Big ", "Big ", "Hefty "];

	}
	
	if (level >= 10) {
	
		array_push(prefixes, "Huge ", "Rotund ");
	
	}
	
	if (level >= 20) {
	
		array_push(prefixes, "Biggest ", "Biggest ");
	
	}
	
	if (array_length(prefixes) > 0) prefix = scr_randomElement(prefixes);
	
	//title
	
	var title = choose("Momma ", "Momma ", "Mother ", "Mother ", "Madam ");
	
	//give
	
	var given = choose("Cheryl","Debby","Sally","Stella","Ebony","Lisa","Cleo","Zelda","Grace","Opal","Ruth","Ruby","Judy");
	
	
	//concat
	
	newName += prefix + title + given;
	
	//return
	
	return newName;

}