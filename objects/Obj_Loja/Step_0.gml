depth = -y

if(sells == "button"){
	image_index = 1	
}else{
	image_index = 0	
	preco = Obj_Control.hats[myhat][2]
	func = function(){
		array_push(Obj_Control.hatunlocked,myhat)
	}
}
if(Obj_Client.MeuPlayer != myplayer){
	image_alpha = 0.5
	if(myplayer == 1){
		image_blend = c_blue	
	}else{
		image_blend = c_red	
	}
}else{
	image_blend = c_white
	image_alpha = 1
}