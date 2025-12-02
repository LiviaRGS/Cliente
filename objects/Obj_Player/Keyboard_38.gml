if(!place_meeting(x,y-spd,Obj_Solid)){
	y -= spd
	buffer_seek(Obj_Client.client_buffer,buffer_seek_start,0)
	buffer_write(Obj_Client.client_buffer,buffer_u8,network.move)
	buffer_write(Obj_Client.client_buffer,buffer_u16,x)
	buffer_write(Obj_Client.client_buffer,buffer_u16,y)
	network_send_packet(Obj_Client.client,Obj_Client.client_buffer,buffer_tell(Obj_Client.client_buffer))
}