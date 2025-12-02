draw_text(x,y,"Dinheiro: "+string(global.Money))
draw_text(x,y+32,"Dinheiro Individual: "+string(global.IndMoney))

if(global.Game == 1){	
	draw_sprite_stretched(Spr_Pixel,0,0,0,room_width,room_height)
	if(timer > 0){
		
		draw_set_halign(fa_center)
		draw_set_valign(fa_middle)
		draw_text(room_width/2,room_height/3,"CLIQUE!!!")
		draw_text(room_width/2,room_height/2,clicks)
		draw_text(room_width/2,room_height-room_height/3,round(timer))
		draw_set_halign(fa_left)
		draw_set_valign(fa_top)
	
		if(mouse_check_button_pressed(mb_left)){
			clicks++	
			if(Obj_Player.hat >= 0){
				hats[hatunlocked[Obj_Player.hat]][1]()	
			}
		}
		timer -= 1/game_get_speed(gamespeed_fps)
	}else{
		if(send == 0){	
			buffer_seek(Obj_Client.client_buffer,buffer_seek_start,0)
			buffer_write(Obj_Client.client_buffer,buffer_u8,network.final)
			buffer_write(Obj_Client.client_buffer,buffer_u16,clicks)
			buffer_write(Obj_Client.client_buffer,buffer_u8,Obj_Client.MeuPlayer)
			network_send_packet(Obj_Client.client,Obj_Client.client_buffer,buffer_tell(Obj_Client.client_buffer))
			send = 1
		}
		if(winner != noone){
			if(winnertimer > 0){
				draw_set_halign(fa_center)
				draw_set_valign(fa_middle)
				draw_text(room_width/2,room_height/2,winner)
				draw_set_halign(fa_left)
				draw_set_valign(fa_top)
				winnertimer--	
			}else{
				winner = noone
				winnertimer = 100
				global.Game = 0
			}
		}
	}
}else{
	clicks = 0	
	send = 0
	timer = timerreset
}