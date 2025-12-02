// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function received_packet(buffer){
	msgid = buffer_read(buffer,buffer_u8) //Acha o tipo de mensagem
	switch(msgid){
		case network.move:
			var move_x = buffer_read(buffer,buffer_u16)
			var move_y = buffer_read(buffer,buffer_u16)
		break
		case network.players:
			var use = buffer_read(buffer,buffer_string)
			var sock = buffer_read(buffer,buffer_u8)
			var hat = buffer_read(buffer,buffer_u8)
			var players = json_parse(use)
			if(instance_exists(Obj_NotPlayer)){
				instance_destroy(Obj_NotPlayer)
			}
			for(var i = 0; i < array_length(players);i++){
				var NotPlayer = instance_create_depth(players[i][1],players[i][2],0,Obj_NotPlayer)
				NotPlayer.sock = players[i][0]
			}
			for (var i = 0; i < instance_number(Obj_Loja); i++){
			    var inst = instance_find(Obj_Loja, i);
			    if (inst.sells == "hat"){
					if(inst.myplayer != MeuPlayer){
						inst.myhat = hat
						break
					}
			    }
			}
		break
		case network.othermove:
			var use = buffer_read(buffer,buffer_string)
			var player = json_parse(use)
	
			if(instance_exists(Obj_NotPlayer)){
				for (var i = 0; i < instance_number(Obj_NotPlayer); i++){
				    var inst = instance_find(Obj_NotPlayer, i);
				    if (inst.sock == player[0]){
				        inst.x = player[1]
						inst.y = player[2]
				        break;
				    }
				}
			}
		break
		case network.click:
			var money = buffer_read(buffer,buffer_u16)
			global.Money = money
		break
		case network.buttonadd:
			global.Add += buffer_read(buffer,buffer_u16)
		break
		case network.connect:
			MeuPlayer = buffer_read(buffer,buffer_u8)
			global.Money = buffer_read(buffer,buffer_u16)
			var hat1 = buffer_read(buffer,buffer_u8)
			var hat2 = buffer_read(buffer,buffer_u8)
			for (var i = 0; i < instance_number(Obj_Loja); i++){
			    var inst = instance_find(Obj_Loja, i);
			    if (inst.sells == "hat"){
					if(inst.myplayer == 1){
						inst.myhat = hat1
					}else{
						inst.myhat = hat2	
					}
			    }
			}
			var phat1 = buffer_read(buffer,buffer_s8)
			var phat2 = buffer_read(buffer,buffer_s8)
			if(instance_exists(Obj_NotPlayer)){
				if(MeuPlayer == 1){
					Obj_NotPlayer.hat = phat2
				}else{
					Obj_NotPlayer.hat = phat1	
				}
			}
		break
		case network.disconnect:
			var sock = buffer_read(buffer,buffer_u8)
			if(instance_exists(Obj_NotPlayer)){
				for(var i = 0; i < instance_number(Obj_NotPlayer); i++){
				    var inst = instance_find(Obj_NotPlayer, i);
				    if (inst.sock == sock){
				        instance_destroy(inst)
				        break;
				    }
				}
			}
		break
		case network.final:
			var winner = buffer_read(buffer,buffer_u8)
			if(winner == MeuPlayer){
				global.IndMoney += 1000	
				Obj_Control.winner = string(MeuPlayer)+" venceu!"
			}else if (winner == 0){
				Obj_Control.winner = "Empate!"
			}else{
				Obj_Control.winner = string(winner)+" venceu!"
				if(global.IndMoney >= 1000){
					global.IndMoney -= 1000
				}else{
					global.IndMoney = 0	
				}
			}
		break
		case network.hat:
			var money = buffer_read(buffer,buffer_u16)
			global.Money = money
			var hat1 = buffer_read(buffer,buffer_u8)
			var hat2 = buffer_read(buffer,buffer_u8)
			for (var i = 0; i < instance_number(Obj_Loja); i++){
			    var inst = instance_find(Obj_Loja, i);
			    if (inst.sells == "hat"){
					if(inst.myplayer == 1){
						inst.myhat = hat1
					}else if(inst.myplayer == 2){
						inst.myhat = hat2	
					}
			    }
			}
		break
		case network.playerhat:
			if(instance_exists(Obj_NotPlayer)){
				Obj_NotPlayer.hat = buffer_read(buffer,buffer_s8)
			}
		break
	}
}