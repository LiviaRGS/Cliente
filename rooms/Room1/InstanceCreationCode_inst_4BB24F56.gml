preco = 50
func = function(){
	buffer_seek(Obj_Client.client_buffer,buffer_seek_start,0)
	buffer_write(Obj_Client.client_buffer,buffer_u8,network.button)
	buffer_write(Obj_Client.client_buffer,buffer_u8,1)
	network_send_packet(Obj_Client.client,Obj_Client.client_buffer,buffer_tell(Obj_Client.client_buffer))
}