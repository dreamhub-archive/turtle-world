obj
	candle
		icon='fire.dmi'
		icon_state="candle"
		verb
			Kick()
				set src in oview(1)
				world<<"[usr] tried kicking the candle but Mickemoose didnt let him!"






	fire
		icon='fire.dmi'
		New()
			..()
			spawn() Moves()
			spawn() Spread()
		Click()
			usr<<"SSSSSSizzle."
			for(var/obj/fire/O in oview(1,src))
				del(O)
			del(src)
		proc
			Moves()
				var/moved=0
				while(src)
					sleep(10)
					for(var/obj/fire/O in src.loc)
						if(O!=src)
							if(moved>=10) //deletes the fire if it moved 10 or more times, also helps to keep from lagging
								del(src)
								return
							step_away(src,O,1)
							moved+=1
							continue
			Spread()
				var/spread
				var/die=30 //used to slow the fire down also helps cut from lagging
				while(src)
					sleep(die)
					die+=20
					if(spread>=10) //can't spread more than 2 times, helps cut lag down
						return
					spread+=1
					if(src)
						new/obj/fire(src.loc)