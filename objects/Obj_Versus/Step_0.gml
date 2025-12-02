if(place_meeting(x,y,Obj_Player)){
	playerok = 1	
}else{
	playerok = 0	
}

if(place_meeting(x,y,Obj_NotPlayer)){
	otherok = 1	
}else{
	otherok = 0	
}


if(cd <= 0){
	if(playerok+otherok == 2){
		global.Game = 1	
		cd = 10000
	}
}else{
	cd--	
}