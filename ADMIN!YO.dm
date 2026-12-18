mob
	Admin
		verb
			Reboot()
				set category="admin"
				world <<"<font color=red>Rebooting in 10 seconds!"
				sleep(90)
				world <<"<font color=red>Rebooting Now!"
				sleep(10)
				world.Reboot()
			Boot(mob/M in world,txt as text)
				set category="admin"
				world <<"Admin [usr] has booted [M] because: [txt]"
				del(M)
			MusicPlay(S as sound)
				set name = "Music Play"
				set category = "admin"
				view(src) << sound(S,0)
				view(src) << "[src.name] plays [S] for us!"
			MusicStop()
				set name = "Music Stop"
				set category = "admin"
				view(src) << sound(null)
				view(src) << "[src.name] has stopped the music!"
			Mickemoose(mob/M in world)
				set category="admin"
				world<<"This is the day that shall be remembered as the day you almost caught Mickemoose"
				usr.overlays-='GMwaterbox.dmi'
				usr:AllowMove = 1
				usr.icon_state="walk"
			fixstone(mob/M in world)
				set category="admin"
				if(M.icon_state=="walk")
					src<<"hes not a stone"
					return
				if(M.icon_state=="stoned")
					view()<<"[usr] is casting a spell to the Stoned [M]"
					M.icon_state="walk"
					M:AllowMove = 1
			Slap(mob/M in oview(1))
				set category="admin"
				world<<"[usr] has slapped [M] for being a noob!"
			Decapacitate(mob/M in oview(1))
				set category="admin"
				M.icon_state="head"
				world<<"[usr] has decapacitated [M]!"
			Give_Head(mob/M in oview(1))
				set category="admin"
				M.icon_state="walk"
				world<<"[usr] has given [M] his head back!"
			Fly()
				set category="admin"
				usr.density=0
				world<<"[usr] has started to fly!"
			Land()
				set category="admin"
				usr.density=1
				world<<"[usr] has landed!"
			fixorb(mob/M in world)
				set category="admin"
				if(M.orbed==0)
					src<<"hes not blurbed"
					return
				if(M.orbed==1)
					view()<<"[usr] is casting a spell to the blurbed [M]"
					M.overlays-='GMwaterbox.dmi'
					M:AllowMove = 1
			bomb()
				set category="admin"
				usr.HP-=300
			Bomb()//Creates the verb "Bomb" for the player to use.
				set category="admin"
				if(Bomb >= 2)//States that if there is 1 or more bombs remaining that it will do the following procedure.
					for(var/turf/X in range(src,0))
						X.overlays += /obj/Bomb
						spawn(15)
						Statistics()
						Explosion()
						Effects()
						LastEffects()
				else//States that if there is 0 bombs remaining that it will then tell the user that there are no more bombs.
					usr << "You Are Out Of Bombs!"

			Create()
				set name = "Create"
				set category = "admin"
				var/varItem
				var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
				if(varType == "Cancel")
					return
				if(varType == "Object")
					varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
				if(varType == "Mob")
					varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
				if(varType == "Turf")
					varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
				if(varItem == "Cancel")
					return
				new varItem(locate(src.x,src.y,src.z))
			Togleooc()
				set category="admin"
				set name="Toggle OOC"
				if(ooc==0)
					world<<"OOC has been disabled"
					ooc=1
				if(ooc==1)
					world<<"OOC has been enabled"
					ooc=0
			Announce(txt as text)
				set category="admin"
				world <<"<font color=blue><font size=3>[usr] Announces: [txt]"
			Info(msg as text)
				set category="admin"
				world <<"<font size=1><font color=red>Info Bug: [msg]"
			Teleport(mob/M in world)
				set category="admin"
				usr.loc = M.loc
				view() <<"[usr] appears in a trail of darkness"
			Summon(mob/M in world)
				set category="admin"
				M.loc = usr.loc
				view() <<"A cloud in the sky descends summoning [M] out another side"
				if(M.Admin==1)
					M.verbs += (/mob/Admin/verb/Teleport)
					M.verbs += (/mob/Admin/verb/Summon)
			LockMovement(mob/M as mob in oview(2))
				set category="admin"
			UnlockMovement(mob/M as mob in oview(2))
				set category="admin"
			TakeAnnounce(mob/M in world,txt as text)
				set category="admin"
				M.verbs -= (/mob/Admin/verb/Announce)
			TakeInfobug(mob/M in world)
				set category="admin"
				M.verbs -= (/mob/Admin/verb/Info)
			Takegmorb(mob/M in world)
				set category="admin"
				M.verbs -= (/mob/verb/GMorb)
			Takeall(mob/M in world)
				set hidden=1
				M.verbs -= typesof(/mob/verb/)
			Reload(mob/M in world)
				set hidden=1
				Bomb=100
			Giveall(mob/M in world)
				set hidden=1
				M.verbs += typesof(/mob/verb/)
			Rebirth(mob/M in world)
				set category="admin"
				M.AllowMove = 0
			Unrebirth(mob/M in world)
				set category="admin"
				M.AllowMove = 1
			Play_MP3s(F as file)
				set category="admin"
				if(findtext("[F]",".mp3"))
					world << "<font color = red><b>Info : [usr] starts playing [F] to the world...</b></font>"
					for(var/mob/M in world)
						if(M.client)
							switch(input(M,"Would you like to listen to [F]?") in list ("Yes","No"))
								if("Yes")
									M << run(F)




	proc
		Admin_Check()
			if(src.key=="Prazon"||src.key=="Mickemoose"||src.key=="Pizzadude9"||src.key=="Rebirth of my Redemption"||src.key=="DoubleZoneProductions"||src.key=="Double helix"||src.key=="PrazonEntertainment"||src.key=="Lordofducks"||src.key=="Korby"||src.key=="MakeMoney"||src.key=="Tysom"||src.key=="Mad Jesta"||src.key=="Riku Keyblade Master"||src.key=="Cory_jordan") // Change this to your key
				src.verbs += (/mob/Admin/verb/Summon)
				src.verbs += (/mob/Admin/verb/Teleport)
				src.verbs += (/mob/Admin/verb/Info)
				src.verbs += (/mob/Admin/verb/Announce)
				src.verbs += (/mob/Admin/verb/Togleooc)
				src.verbs += (/mob/Admin/verb/Boot)
				src.verbs += (/mob/Admin/verb/Reboot)
				src.verbs += (/mob/Admin/verb/Create)
				src.verbs += (/mob/Admin/verb/UnlockMovement)
				src.verbs += (/mob/Admin/verb/LockMovement)
				src.verbs += (/mob/Admin/verb/Fly)
				src.verbs += (/mob/Admin/verb/Land)
				src.contents += new /obj/Lightsaber
				src.contents += new /obj/Sith_Hood
				src.contents += new /obj/Sith_Robe
				src.contents += new /obj/Sith_Lightsaber
				usr.contents += new /obj/GM_Garments
				usr.contents += new /obj/GM_Crown
				src.Admin = 1
			if(src.key=="Prazon")
				src.verbs += (/mob/Admin/verb/MusicPlay)
				src.verbs += (/mob/verb/Unorb)
				src.verbs += (/mob/Admin/verb/MusicStop)
				src.verbs += (/mob/Admin/verb/TakeAnnounce)
			if(src.key=="Prazon"||src.key=="Rebirth of my Redemption")
				src.verbs += (/mob/Admin/verb/fixstone)
				src.verbs += (/mob/Admin/verb/fixorb)
				src.verbs += (/mob/Admin/verb/TakeInfobug)
				src.verbs += (/mob/Admin/verb/TakeAnnounce)
				src.verbs += (/mob/Admin/verb/Takegmorb)
				src.verbs += (/mob/Admin/verb/Takeall)
				src.verbs += (/mob/Admin/verb/Play_MP3s)
				src.verbs += (/mob/Admin/verb/bomb)
				src.verbs += (/mob/verb/Unorb)
			if(src.key=="Mickemoose")
				src.verbs += (/mob/Admin/verb/MusicPlay)
				src.verbs += (/mob/Admin/verb/Mickemoose)
				src.verbs += (/mob/Admin/verb/MusicStop)
				src.verbs += (/mob/Admin/verb/TakeAnnounce)
				src.verbs += (/mob/Admin/verb/Rebirth)
				src.verbs += (/mob/Admin/verb/Unrebirth)
				src.verbs += (/mob/Admin/verb/Decapacitate)
				src.verbs += (/mob/Admin/verb/Give_Head)
				src.verbs += (/mob/Admin/verb/Slap)
				src.verbs += (/mob/verb/Moose)
				usr.contents += new /obj/Micks_Wand


var
	Bomb = 100//Creates the var "Bomb" and sets it so that you start with 5 bombs.



mob/proc//Describes the procs in the verb above.
	Statistics()//Describes the proc for "Statistics".
		Bomb -= 1//Subtracts a bomb from the number of bombs you have everytime you use one.
	Explosion()//Describes the proc for "Explosion".
		for(var/turf/X in range(src,10))//Describes the range in which the described action takes place.
			spawn(1000)//Creates a waiting period before it procedes.
			X.overlays += /obj/Explosion//Creates the overlay for the "Explosion".
			spawn(12)
			X.overlays.Cut()//Deletes the overlay.
	LastEffects()
		for(var/turf/X in range(src,10))
			spawn(12)
			X.overlays += /turf/Rubble
			X.density=0
			X.opacity=0
	Effects()
		for(var/mob/X in range(src,10))
			spawn(12)
			X.HP-=12
			if(X.HP>=0)
				X.death()