randomize()

enum network {
	move,
	players,
	othermove,
	click,
	button,
	buttonadd,
	connect,
	disconnect,
	final,
	hat,
	playerhat,
}
MeuPlayer = 0
client = network_create_socket(network_socket_tcp)//Cria socket


client_buffer = buffer_create(1024,buffer_fixed,1) //Principal buffer para comunicação
ip = ""

global.song = audio_play_sound(Snd_Song,1,1)