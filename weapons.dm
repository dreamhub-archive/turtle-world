
obj
	Explosion//Creates the obj "Explosion".
		icon = 'fire.dmi'
		icon_state = ""
		layer = MOB_LAYER + 1//Makes it a layer so that it appears above other things.

obj
	Bomb//Creates the obj "Bomb".
		icon = 'Bomb.dmi'
		icon_state = "Bomb"



obj/Sith_Lightsaber
	icon = 'sithsaber.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"




obj/Padawan_Lightsaber
	icon = 'padawan.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"




obj/Lightsaber
	icon = 'lightsaber.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"






obj/Orange_Lightsaber
	icon = 'orange.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"




obj/Royal_Sword
	icon = 'goldswordr.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"


obj/Royal_Sword_Left
	icon = 'goldswordl.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"




obj/Sword_Left
	icon = 'guardswordl.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"
obj/Sword
	icon = 'guardswordr.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"



obj/Bow
	icon = 'bow.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
				usr.verbs += (/mob/verb/ShootBow)
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
				usr.verbs -= (/mob/verb/ShootBow)
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"





obj/Magic_Staff
	icon = 'staff.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
				usr.verbs += (/mob/verb/Fireball)
				usr.verbs += (/mob/verb/Ice)
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
				usr.verbs -= (/mob/verb/Fireball)
				usr.verbs -= (/mob/verb/Ice)
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"

obj/Book_Of_Spells
	icon = 'objects.dmi'
	icon_state = "nbook"
	verb
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
			usr.verbs += (/mob/verb/Fireball)
			usr.verbs += (/mob/verb/Ice)
			usr.verbs += (/mob/verb/Heal)
			usr.verbs += (/mob/verb/Lightning)
			usr.verbs += (/mob/verb/Zombiefy)
			usr.verbs += (/mob/verb/Unzombie)
			usr.verbs += (/mob/verb/Stone)
			usr.verbs += (/mob/verb/Unstone)
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"
			usr.verbs -= (/mob/verb/Fireball)
			usr.verbs -= (/mob/verb/Ice)
			usr.verbs -= (/mob/verb/Heal)
			usr.verbs -= (/mob/verb/Lightning)
			usr.verbs -= (/mob/verb/Zombiefy)
			usr.verbs -= (/mob/verb/Unzombie)
			usr.verbs -= (/mob/verb/Stone)
			usr.verbs -= (/mob/verb/Unstone)
obj/Book_Of_Blue_Magic
	icon = 'objects.dmi'
	icon_state = "blue"
	verb
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
			usr.verbs += (/mob/verb/Hadoken)
			usr.verbs += (/mob/verb/Heal)
			usr.verbs += (/mob/verb/Unzombie)
			usr.verbs += (/mob/verb/Unstone)
		Drop()
			src.Move(usr.loc)
			usr.verbs -= (/mob/verb/Hadoken)
			usr.verbs -= (/mob/verb/Heal)
			usr.verbs -= (/mob/verb/Unzombie)
			usr.verbs -= (/mob/verb/Unstone)
obj/Micks_Wand
	icon='mickemoose.dmi'
	icon_state="walk"
	verb
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
			usr.verbs += (/mob/verb/Moose)
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"
			usr.verbs -= (/mob/verb/Moose)
obj/GM_Book
	icon = 'objects.dmi'
	icon_state = "GMbook"
	verb
		Get()
			set src in oview(1)
			if(usr.orbed==1)
				return
			if(usr.orbed==0)
				src.Move(usr)
				usr<<"You get the [src]!"
				usr.verbs += (/mob/verb/GMorb)
				usr.verbs += (/mob/verb/Unorb)
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"
			usr.verbs -= (/mob/verb/GMorb)
			usr.verbs -= (/mob/verb/Unorb)

obj/poison
	icon = 'tools.dmi'
	icon_state="poison"
	verb
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
			usr.verbs += (/mob/verb/Poison)
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"
			usr.verbs -= (/mob/verb/Poison)




obj/E11_Blaster_Rifle
	icon = 'eblaster.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You already have that equipped!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
				usr.verbs += (/mob/verb/ShootGun)
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not holding that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
				usr.verbs -= (/mob/verb/ShootGun)
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"






