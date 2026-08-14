global.inventory = ["Pie", "Chocolate Coin", "", "", "", "", "", ""];
global.chest = ["", "", "", "", "", "", "", "", "", ""];

function use_item(item_name) {
	switch (item_name) {
		case "Pie":
			global.hp = global.maxhp;
			break;
		case "Chocolate Coin":
			global.hp = min(global.maxhp, global.hp + 10);
			break;
	}
}

function get_item_info(item_name) {
	switch (item_name) {
		case "Pie": return "* Butterscotch Pie\n* Heals all HP.";
		case "Chocolate Coin": return "* Chocolate Coin\n* Heals 10 HP.";
		default: return "* No info.";
	}
}

function get_call_text(call_index) {
	switch (call_index) {
		case 0: return "* I am a green pirate!";
		case 1: return "* -_-";
		default: return "...";
	}
}