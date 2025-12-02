if(room == Type){
	ip = keyboard_string
	if(keyboard_check_pressed(vk_enter)){
		connect = network_connect(client,ip,64196) 
		if(connect == 0){
			room_goto(Room1)	
		}
	}
}