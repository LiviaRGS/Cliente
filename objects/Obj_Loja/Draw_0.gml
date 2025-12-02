draw_self()
if(variable_instance_exists(self,"preco")){
	draw_set_halign(fa_center)
	draw_set_valign(fa_middle)
	draw_text(x,y+64,string(preco))
	draw_set_halign(fa_left)
	draw_set_valign(fa_top)
}

if(sells == "hat"){
	draw_sprite(Spr_Hat,Obj_Control.hats[myhat][0],x,y)	
}