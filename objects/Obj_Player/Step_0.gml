depth = -y
if(place_meeting(x,y,Obj_Botao)){
	if(keyboard_check_pressed(vk_space)){
		Obj_Botao.image_index = 1
		Obj_Botao.alarm[0] = 10
		global.IndMoney += global.Add
		buffer_seek(Obj_Client.client_buffer,buffer_seek_start,0)
		buffer_write(Obj_Client.client_buffer,buffer_u8,network.click)
		buffer_write(Obj_Client.client_buffer,buffer_u16,global.Add)
		network_send_packet(Obj_Client.client,Obj_Client.client_buffer,buffer_tell(Obj_Client.client_buffer))
	}
}

if(place_meeting(x,y,Obj_Loja)){
	if(keyboard_check_pressed(vk_space)){
		var loja = instance_place(x,y,Obj_Loja)
		if(loja.myplayer == Obj_Client.MeuPlayer){
			if(variable_instance_exists(loja,"preco")){
				if(global.IndMoney >= loja.preco){
					if(variable_instance_exists(loja,"func")){
						loja.func()
					}
					global.IndMoney -= loja.preco	
				}
			}
		}
	}
}

if(place_meeting(x,y,Obj_Change)){
	if(keyboard_check_pressed(vk_space)){
		if(global.Money >= 1000){
			buffer_seek(Obj_Client.client_buffer,buffer_seek_start,0)
			buffer_write(Obj_Client.client_buffer,buffer_u8,network.hat)
			network_send_packet(Obj_Client.client,Obj_Client.client_buffer,buffer_tell(Obj_Client.client_buffer))
		}
	}
}

if(keyboard_check_pressed(ord("H"))){
	if(hat < array_length(Obj_Control.hatunlocked)-1){
		hat++	
	}else{
		hat = -1	
	}
	buffer_seek(Obj_Client.client_buffer,buffer_seek_start,0)
	buffer_write(Obj_Client.client_buffer,buffer_u8,network.playerhat)
	if(hat >= 0){
		buffer_write(Obj_Client.client_buffer,buffer_s8,Obj_Control.hatunlocked[hat])
	}else{
		buffer_write(Obj_Client.client_buffer,buffer_s8,hat)
	}
	network_send_packet(Obj_Client.client,Obj_Client.client_buffer,buffer_tell(Obj_Client.client_buffer))
}