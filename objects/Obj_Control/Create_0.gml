global.Money = 0
global.IndMoney = 0
global.Add = 1

global.Game = 0
clicks = 0
timer = 10
timerreset = 10
send = 0

hats = [[0,function(){clicks++},50],[1,function(){
			var crit = irandom(5)
			if(crit == 5){
				clicks += 5	
			}
		},500]]
		
hatunlocked = []

winner = noone
winnertimer = 100