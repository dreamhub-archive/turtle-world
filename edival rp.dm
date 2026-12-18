world
	hub="Rebirth of my Redemption.TurtleWorld"
	name="Turtle World"
	view=6
	status = "<B><font size = -2><font color = blue>Turtle World OPEN TESTING</font> <font color = yellow>{Version: Beta}</font>"




client
	script = "<STYLE>BODY {background: black; color: #999999;font-size: -2;font-weight: bold;font-family:Tahoma}</STYLE>"
	perspective = EDGE_PERSPECTIVE


mob
	var
		HP=100
		MHP=100
		dead=0
		turtos=100
		smith=0
		cook=0
		orbed=0
		sex=""
		delay=0
		worn=0
		mute=0
		NPC=0
		king=0
		jester=0
		Sith=0
		queen=0
		mage2=0
		royalguard=0
		archer=0
		preist=0
		mage=0
		doc=0
		AllowMove = "On"
		peasent=0
		begin=0
		weapon=0
		str=5
		teleport=0
		Admin=0
		DP=1000
		global.ooc=0
		jedi=0
		sith=0
		sailor=0
		movement_used = 0
		movement_reversed = 0
		click_movement = 0
		movement_locked = 0
		constant_movement = 0

mob/PC/Stat()
   stat("Name:",src.name)
   stat("Health:","[usr.HP]/[usr.MHP]")
   stat("------------------------------------------")
   stat("Gender",src.sex)
   stat("Turtos:",src.turtos)
   stat("Location: [src.x],[src.y],[src.z]")
   statpanel("Inventory")//Statpanel showing the user's items
   stat(src.contents)


mob
	DblClick()
		for(var/mob/E in get_step(usr,usr.dir))
			if(E.NPC==0)
				E.HP-=5
				view()<<"[usr] attacks [E]!"
				if(E.HP<=0)
					world<<"<font color=red><I><small>[E] died!"
					E.HP=E.MHP
					death()
					E.turtos+=E.turtos
					E.icon_state="dead"
					E.turtos=0
					return
			else
				if(E.HP<=0)
					world<<"<font color=blue><I><small>[usr] killed [E]!"
					usr.turtos+=E.turtos
					usr.DP+=E.DP
					E.turtos=0
					return


mob/Move()
	if(src.AllowMove == 0)
		return // Move is called before the mob actually moves, so calling a return would disallow the movement
	..()








mob/verb/Say(t as text)
	view()<<"<PRE><B><font color=green>[usr] says</B> [t]"
mob/verb/Heal(mob/M in world)
	set category="Magic"
	world<<"[usr] is healing[M]"
	M.HP+=12
	flick("healed",M)
mob/verb/Rebel(mob/M in oview(1))
	set category="Peasent"
	if(M.king==1)
		world<<"[usr] the peasent has chosen to Rebel against the king!!"
		M.icon_state="cuffed"
		M.loc=locate(45,47,3)
		usr.loc=locate(45,44,3)
		view()<<"<PRE><B><font color=green>[usr] says</B> King [M] so nice of you to cooperate but all for a loss."
		M.AllowMove=0
		usr.AllowMove=0
		view()<<"<PRE><B><font color=green>[usr] says</B> now King [M] you shall die."
		usr.loc=locate(45,45,3)
		sleep(10)
		usr.loc=locate(45,46,3)
		view()<<"<PRE><B><font color=green>[M] says</B> NOOOOOOOOO!!!!!!"
		M.HP=0
		if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
			M.death()
		M.loc=locate(8,15,1)
		M.contents -= /obj/Kings_Cape
		M.contents -= /obj/King_Crown
		usr.contents -= /obj/Peasent_Hat
		usr.contents -= /obj/Peasent_Clothes
		M.overlays-= "Kings Cape"
		src.worn = 0
		M.overlays-= "King Crown"
		src.worn = 0
		usr.overlays-= "Peasent Hat"
		src.worn = 0
		usr.overlays-= "Peasent Clothes"
		M.king=0
		usr.king=1
		usr.contents += new /obj/Kings_Cape
		usr.contents += new /obj/King_Crown
		M.contents += new /obj/Peasent_Hat
		M.contents += new /obj/Peasent_Clothes
		world<<"[usr] is now the king!"
		world<<"[M] is now a peasent!"
		usr.loc=locate(29,48,1)
		M.verbs -= (/mob/verb/Jail)
		M.verbs -= (/mob/verb/Unjail)
		M.verbs -= (/mob/verb/Shackle)
		M.verbs -= (/mob/verb/UnShackle)
		M.verbs -= (/mob/verb/Give_Turtos)
		M.verbs += (/mob/verb/Rebel)
		usr.verbs += (/mob/verb/Jail)
		usr.verbs += (/mob/verb/Unjail)
		usr.verbs += (/mob/verb/Shackle)
		usr.verbs += (/mob/verb/UnShackle)
		usr.verbs += (/mob/verb/Give_Turtos)
		usr.verbs -= (/mob/verb/Rebel)
	else
		usr<<"hes not the king!"
mob/verb/Give_Turtos(mob/M in world)
	set category="King"
	M.turtos+=200
	usr.turtos-=200
	view()<<"<PRE><B><font color=green>[M] says</B> Thank you my lord!"
	world<<"King [usr] has given [M] 200 Turtos!"
mob/verb/Shackle(mob/M in oview(1))
	set category="King"
	world<<"[usr] has shackled [M]"
	M.icon_state="cuffed"
	M:AllowMove = 0
mob
	verb/Unstone(mob/M in oview(1))
		set category="Magic"
		if(M.icon_state=="walk")
			src<<"hes not a stone"
			return
		if(M.icon_state=="stoned")
			view()<<"[usr] is casting a spell to the Stoned [M]"
			M.icon_state="walk"
			M:AllowMove = 1
mob
	verb/Unorb(mob/M in oview(1))
		set category="Magic"
		if(M.orbed==0)
			src<<"hes not blurbed"
			return
		if(M.orbed==1)
			view()<<"[usr] is casting a spell to the blurbed [M]"
			M.icon_state="walk"
			M.orbed=0
			M.overlays-='GMwaterbox.dmi'
			M:AllowMove = 1
mob/verb/Poison(mob/M in oview(1))
	world<<"[usr] has poisoned [M]"
	flick("poi",M)
	M.HP-=15
	if(M.HP >= 0)
		M.death()
mob/verb/UnShackle(mob/M in oview(1))
	set category="King"
	world<<"[usr] has unshackled [M]"
	M.icon_state="walk"
	M:AllowMove = 1
mob/verb/Smith(mob/M in usr)
	set category="Smith"
	usr.contents += new /turf/handle
mob/verb/Jail(mob/M in world)
	set category="King"
	world<<"[usr] has sentenced [M] to jail"
	view()<<"<PRE><B><font color=green>[usr] says</B> take [M] away at once!"
	view()<<"<PRE><B><font color=green>[M] says</B> please your higness ill be good!"
	switch(input("Below pick one of the following jails you wish for the prisoner.","Jail?") in list("Jail1","Jail2","Jail3","Jail4","Execution"))
		if("Jail1")
			M.loc=locate(47,39,1)
		if("Jail2")
			M.loc=locate(47,35,1)
		if("Jail3")
			M.loc=locate(47,33,1)
		if("Jail4")
			M.loc=locate(38,28,1)
		if("Execution")
			world<<"[usr] has sentenced [M] to execution!"
			view()<<"<PRE><B><font color=green>[M] says</B> anything but that!"
			M.loc=locate(29,53,1)
			M.AllowMove = 0
			M.<<alert("So dead you be!")
			usr.overlays -= "King Crown"
			usr.worn = 0
			usr.overlays += "Executioner Mask"
			usr.worn = 1
			usr.loc=locate(31,52,1)
			usr.AllowMove = 0
			view()<<"<PRE><B><font color=green>[usr] says</B> Goodbye [M]."
			world<<"[M] will die in 10 seconds!"
			sleep(10)
			world<<"[M] will die in 9 seconds!"
			sleep(10)
			world<<"[M] will die in 8 seconds!"
			sleep(10)
			world<<"[M] will die in 7 seconds!"
			sleep(10)
			world<<"[M] will die in 6 seconds!"
			sleep(10)
			world<<"[M] will die in 5 seconds!"
			sleep(10)
			world<<"[M] will die in 4 seconds!"
			sleep(10)
			world<<"[M] will die in 3 seconds!"
			sleep(10)
			world<<"[M] will die in 2 seconds!"
			sleep(10)
			world<<"[M] will die in 1 seconds!"
			sleep(10)
			world<<"[M] will die NOW!!!!!"
			M.HP=0
			if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
				M.death()
			world<<"<font color=blue>[usr] OOC: [M] has died! W00T!!!"
			usr.loc=locate(30,48,1)
			usr.overlays += "King Crown"
			src.worn=1
			usr.overlays -= "Executioner Mask"
			src.worn=0
			usr.AllowMove = 1
mob/verb/Unjail(mob/M in world)
	set category="King"
	world<<"[usr] has unjailed[M]"
	M.loc=locate(42,27,1)
mob/verb/Zombiefy(mob/M in oview(2))
	set category="Magic"
	if(M.icon_state=="zombie")
		src<<"hes not a mortal"
		return
	if(M.icon_state=="walk")
		view()<<"[usr] is casting a spell on [M]"
		M.icon_state="zombie"
		M.verbs += (/mob/verb/Bite)
mob/verb/Bite(mob/M in oview(1))
	set category="Zombie"
	if(M.icon_state=="zombie")
		src<<"hes not a mortal"
		return
	if(M.icon_state=="walk")
		view()<<"[usr] has bit [M]"
		M.icon_state="zombie"
		M.verbs += (/mob/verb/Bite)
mob/verb/Kings_Food(mob/M in oview(1))
	set category="Chef"
	if(M.king==1)
		M.HP-=300
		world<<"The Royal Chef has Killed the king!"
		if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
			M.death()
	else
		usr<<"hes not the king!"
mob/verb/Unzombie(mob/M in oview(5))
	set category="Magic"
	if(M.icon_state=="walk")
		src<<"hes not a zombie"
		return
	if(M.icon_state=="zombie")
		view()<<"[usr] is casting a spell to the zombie [M]"
		M.icon_state="walk"
		M.verbs -= (/mob/verb/Bite)
mob/verb/Emote(t as text)
	view()<<"<PRE><B><font color=yellow>[usr]</B> [t]"
mob/verb/OOC(t as text)
	if(ooc==0)
		world<<"<font color=blue>[usr] OOC: [t]"
	if(ooc==1)
		src<<"ooc is disabled"
mob/verb/Cure(mob/M in oview(1))
	set category="Doctor"
	M.HP=100
mob/verb/Sing(t as text)
	view()<<"<PRE><B>[usr]</B> SINGS WOOO WHOOO ROCK AND ROLL ALL NIGHT!"



mob/Login()
	src<<"Welcome to Turtle World!"
	src<<"Double Click to attack"
	src<<"when you have wood or straw double click to build something."
	src.icon='turtle.dmi'
	src.icon_state="walk"
	src.turtos+=100
	src.loc=locate(32,45,3)
	world<<"[usr] has logged in"
	Admin_Check()
	src.verbs -= (/mob/verb/ShootGun)
	src.verbs -= (/mob/verb/ShootBow)
	src.verbs -= (/mob/verb/Force_Lightning)
	src.verbs -= (/mob/verb/Fireball)
	src.verbs -= (/mob/verb/Lightning)
	src.verbs -= (/mob/verb/Stone)
	src.verbs -= (/mob/verb/Moose)
	src.verbs -= (/mob/verb/GMorb)
	src.verbs -= (/mob/verb/Ice)
	src.verbs -= (/mob/verb/Kings_Food)
	src.verbs -= (/mob/verb/Give_Turtos)
	src.verbs -= (/mob/verb/Jail)
	src.verbs -= (/mob/verb/Rebel)
	src.verbs -= (/mob/verb/Unjail)
	src.verbs -= (/mob/verb/Heal)
	src.verbs -= (/mob/verb/Cure)
	src.verbs -= (/mob/verb/Zombiefy)
	src.verbs -= (/mob/verb/Smith)
	src.verbs -= (/mob/verb/Bite)
	src.verbs -= (/mob/verb/Unzombie)
	src.verbs -= (/mob/verb/Shackle)
	src.verbs -= (/mob/verb/UnShackle)
	src.verbs -= (/mob/verb/Hadoken)
	src.verbs -= (/mob/verb/Unorb)
	src.verbs -= (/mob/verb/Unstone)
	src.verbs -= (/mob/verb/Poison)
	src.verbs -= (/mob/verb/BuildDestroy_Boat)
	src.verbs -= (/mob/Admin/verb/UnlockMovement)
	src.verbs -= (/mob/Admin/verb/LockMovement)
	if(src.key=="Squeegy")
		src<<"i thought this game sucked to you... bye"
		del src
	if(src.key=="Rinzark")
		src<<"no noobs allowed your banned!^.^now we are all happy"
		del src


mob/Logout()
	world<<"[src] has logged out"
	del src








obj
	Bullet // The bullet.
		icon = 'tools.dmi' // The bullet's icon
		icon_state = "shot" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=13 // Takes away one HP from the Enemy.
				flick("blasterhit",M)
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					M.death()

obj
	Arrow // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "arrow" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				flick("arrowhit",M)
				M.HP -=9 // Takes away one HP from the Enemy.
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					M.death()


obj
	Force // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "force" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=21 // Takes away one HP from the Enemy.
				flick("shocking",M)
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP
					M.death()



obj
	Fire // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "fireball" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=9 // Takes away one HP from the Enemy.
				flick("fire",M)
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP
					M.death()

obj
	Bolt // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "lightning" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=26 // Takes away one HP from the Enemy.
				flick("shocking",M)
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP
					M.death()

obj
	Ice // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "iceball" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=8 // Takes away one HP from the Enemy.
				flick("ice",M)
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP
					M.death()

obj
	Blast // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "hadoken" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=10 // Takes away one HP from the Enemy.
				flick("blue",M)
				del src
				if(M.HP<=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=blue><I><small>[M] died!"
					M.HP=M.MHP
					M.death()

obj
	Stone // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "stone" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=5 // Takes away one HP from the Enemy.
				flick("stone",M)
				M.icon_state="stoned"
				M:AllowMove = 0
				usr.verbs -= (/mob/verb/Stone)
				del src
				if(M.HP>=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP
					M.death()
	Moose // The bullet.
		icon = 'magic.dmi' // The bullet's icon
		icon_state = "moose" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP -=5 // Takes away one HP from the Enemy.
				flick("light",M)
				M.loc=locate(47,23,1)
				M.verbs -= (/mob/Admin/verb/Teleport)
				M.verbs -= (/mob/Admin/verb/Summon)
				del src
				if(M.HP>=0) // Check if the enemy's health is equal to or less than 0
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP
					M.death()
	WaterOrb // The bullet.
		icon = 'GMorb.dmi' // The bullet's icon
		icon_state = "walk" // The bullet's icon state
		density = 1 // It must be dense so it can hit people and turf
		Bump(turf,T) // if it BUMPS a turf...
			del(src) // we destroy the bullet!
		Bump(mob/M) // If it BUMPS a mob...
			if(istype(M,/mob/)) // Make sure what is hit is an Enemy
				M.HP-=1
				M.icon_state="walk"
				M.overlays+='GMwaterbox.dmi'
				M:AllowMove = 0
				M.orbed=1
				del src
				if(M.HP>=0) // Check if the enemy's health is equal to or less than 0
					M.death()
					world<<"<font color=red><I><small>[M] died!"
					M.HP=M.MHP














world
	mob = /mob/PC/

var/HAZE_LAYER = MOB_LAYER-1

proc/distance(atom/A, atom/B) // This procedure gets the distance from one object to another.
  return sqrt((A.x - B.x)**2 + (A.y - B.y)**2) // Standard distance formula you might find in a math textbook.




mob
	var
		exp = 100
	proc
		death(mob/M) // Defines the death Procedure.
			new/obj/Corpse(src.loc,src) // Creates a new Corpse
			src.gravelocate()
			src << "<font color=green> [usr] has killed you."
			src.icon = 'ghost.dmi'
			src.invisibility = 1 // These lines change the player to simulate death
			src.icon_state = ""
			src.sight = SEE_SELF
			src.AllowMove = 1
			src.dead = 1
			src.density=1
			src.overlays-= src
			for(var/area/death_haze/A in world) // To add the haze
				if(A.coverhaze)
					src << A.coverhaze

		gravelocate() // We'll use this to find the closest grave
			var/closestnum = 999999999
			var/obj/Grave_Stone/Z
			for(var/obj/Grave_Stone/G in world)
				if(G.z == src.z)
					var/dist = distance(src,G) // Calls the distance formuka
					if(dist < closestnum) // Compares the distance to the distance to the previously determined closest distance and completes necessary actions if it is less.
						closestnum = dist
						Z = G
			src.loc = Z.loc // Locates at the closest grave
			src.icon='ghost.dmi'
			src.icon_state=""


//////////////////////The Principles for the Haze were drawn from shadowdarke's RoofLib
area
	var// Necessary variable
		icon/hazeicon
		haze_state = ""
		image/coverhaze
	Del()
		if(coverhaze)
			del(coverhaze)
			..()
	New()
		..()
		if(hazeicon)
			coverhaze = image(hazeicon,src,haze_state,HAZE_LAYER) // Defines the coverhaze

	death_haze
		hazeicon = 'DeathHAze.dmi'
		icon_state = ""





var
	grave_num = 0

obj
	Grave_Stone
		icon = 'objects.dmi'
		icon_state = "gstone"
		density =  1
		var
			idtag
		New()
			..()
			spawn(rand(1,10))
				grave_num += 1
				src.name = "Grave [grave_num]"
		verb
			Ressurect() // Resurrection
				set src in oview(1)
				if(usr.dead)
					switch(input("Would You like to ressurect here? You will lose Fifty deathpoints wich help you gain life from this stone if you do so. You may also find your corpse and ressurect for no penalty.") in list ("Yes","No, I Will find my corpse."))
						if("Yes")
							if(usr.DP<=50)
								usr<<"not enough Death Points"
								return
							if(usr.DP>=50)
								usr.DP-=50 // Necessary ressurection penalties
								usr.icon_state = "Mob"
								usr.invisibility = 0
								usr.dead = 0
								usr.density=1
								usr.HP=100
								usr.icon_state="walk"
								usr.icon='turtle.dmi'
								for(var/obj/Corpse/C in world) // Deletes corpse
									if(C.name == "[usr]'s Corpse")
										del(C)
								for(var/area/death_haze/A in world) // Removes the player's haze.
									if(A.coverhaze)
										usr.client.images -= A.coverhaze
						else
							usr << "You are not dead."



obj
	Work_Table
		icon = 'objects.dmi'
		icon_state = "scitable"
		density =  1
		verb
			Respitary() // Resurrection
				set src in oview(1)
				if(usr.dead)
					switch(input("Would You like to wear a respitory suit? You wont lose any deathpoints wich help you gain life from this stone if you do so. You may also find your corpse and ressurect for no penalty but this is easier.") in list ("Yes","No, I Will find my corpse."))
						if("Yes")
							usr.DP-=0 // Necessary ressurection penalties
							usr.icon_state = "Mob"
							usr.invisibility = 0
							usr.dead = 0
							usr.density=1
							usr.icon_state="walk"
							usr.HP=100
							usr.icon='vader.dmi'
							usr <<sound('breath.wav')
							for(var/obj/Corpse/C in world) // Deletes corpse
								if(C.name == "[usr]'s Corpse")
									del(C)
							for(var/area/death_haze/A in world) // Removes the player's haze.
								if(A.coverhaze)
									usr.client.images -= A.coverhaze
				else
					usr << "You are not dead."



obj/Corpse // The corpse
	var
		ownedby = ""

	New(Loc,mob/owner,position)// We want the corpse to be able to be identified and to do some other cool stuff on creation
		src.name = addtext(owner.name,"'s Corpse")
		src.ownedby = "[owner.name]"
		src.icon = 'turtle.dmi'
		src.icon_state = "corpse"
		src.dir = owner.dir
	verb/Ressurect() // Ressurect yourself!
		set src in oview(1)
		if(istype(usr,/mob/PC/)) // Makes sure it is a player
			if(src.ownedby == "[usr]")
				usr.icon='turtle.dmi'
				usr.icon_state = "walk" //  Stuff here resets the player
				usr.invisibility = 0
				usr.dead = 0
				usr.HP=100
				usr.density=1
				for(var/area/death_haze/A in world) // Removes the death haze
					if(A.coverhaze)
						usr.client.images -= A.coverhaze
				del(src)




atom
	Click()
		if(usr.click_movement == 1)
			walk_to(usr,src,0,0)
		else
			..()

client
	North()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,SOUTH)
				if(usr.constant_movement == 1)
					walk(usr,NORTH,0)
			else
				..()

		else
			return
	South()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,NORTH)
				if(usr.constant_movement == 1)
					walk(usr,SOUTH,0)
			else
				..()

		else
			return
	East()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,WEST)
				if(usr.constant_movement == 1)
					walk(usr,EAST,0)
			else
				..()

		else
			return
	West()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,EAST)
				if(usr.constant_movement == 1)
					walk(usr,WEST,0)
			else
				..()

		else
			return
	Northeast()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,SOUTHWEST)
				if(usr.constant_movement == 1)
					walk(usr,NORTHEAST,0)
			else
				..()

		else
			return
	Northwest()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,SOUTHEAST)
				if(usr.constant_movement == 1)
					walk(usr,NORTHWEST,0)
			else
				..()

		else
			return
	Southeast()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,NORTHWEST)
				if(usr.constant_movement == 1)
					walk(usr,SOUTHEAST,0)
			else
				..()

		else
			return
	Southwest()
		if(usr.movement_locked == 0)
			if(usr.movement_used == 1)
				if(usr.movement_reversed == 1)
					step(usr,NORTHEAST)
				if(usr.constant_movement == 1)
					walk(usr,SOUTHWEST,0)
			else
				..()

		else
			return
