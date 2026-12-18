obj
	table
		icon='objects.dmi'
		icon_state="table"
		density=1
		opacity=0
		verb
			Drop()
				new /obj/table(locate(src.x,src.y,src.z))
				usr.contents -= new /obj/table
				usr<<"You drop the [src]!"
	woodwall
		icon='turf.dmi'
		icon_state="wood wall"
		density=1
		opacity=1
		verb
			Drop()
				new /obj/woodwall(locate(src.x,src.y,src.z))
				usr.contents -= new /obj/woodwall
				usr<<"You drop the [src]!"



	firepit
		icon='objects.dmi'
		icon_state="fire"
		density=1
		opacity=0
		verb
			Drop()
				new /obj/firepit(locate(src.x,src.y,src.z))
				usr.contents -= new /obj/firepit
				usr<<"You drop the [src]!"

	chair
		icon='objects.dmi'
		icon_state="chair"
		density=0
		opacity=0
		verb
			Drop()
				new /obj/chair(locate(src.x,src.y,src.z))
				usr.contents -= new /obj/chair
				usr<<"You drop the [src]!"
	tree
		icon='turf.dmi'
		icon_state="tree"
		density=1
		opacity=1
		verb
			ChopTree()
				set src in oview(1)
				set category = "Tree"
				usr.contents += new /obj/wood




	wood
		icon='wood.dmi'
		icon_state="wood"
		density=0
		opacity=0
		verb
			Get()
				set src in oview(1)
				src.Move(usr)
				usr<<"You get the [src]!"
			Drop()
				new /obj/wood(locate(src.x,src.y,src.z))
				usr.contents -= new /obj/wood
				usr<<"You drop the [src]!"

		DblClick()
			switch(input("What to build?.","Build") in list("table","bed","chair","fire","WoodWall"))
				if("table")
					usr.contents += new /obj/table
				if("firepit")
					usr.contents += new /obj/firepit
				if("chair")
					usr.contents += new /obj/chair
				if("WoodWall")
					usr.contents += new /obj/woodwall


obj/Peasent_Hat
	icon = 'peasenthat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Doctor_Hat
	icon = 'doc.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Doctor_Clothes
	icon = 'docclothes.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Executioner_Mask
	icon = 'punish.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Bluemage_Hat
	icon = 'bluemage.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Bluemage_Robe
	icon = 'bluemagerobe.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Jester_Hat
	icon = 'jesterhat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Jester_Uniform
	icon = 'jester.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Peasent_Clothes
	icon = 'peasent.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
			usr.overlays-=src
obj/Mage_Clothes
	icon = 'magerobe.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
			usr.overlays-=src
obj/Mage_hat
	icon = 'mage.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
			usr.overlays-=src

obj/Priest_Robe
	icon = 'preist.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Priest_Hat
	icon = 'priesthat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Archer_Hat
	icon = 'archerhat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Archer_Garments
	icon = 'archer.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/King_Crown
	icon = 'crown.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Guard_Helm
	icon = 'guardhelm.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Guard_Plate
	icon = 'guard.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Royal_Helm
	icon = 'goldhelm.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Royal_Plate
	icon = 'gold guard.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Kings_Cape
	icon = 'king .dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Sith_Robe
	icon = 'emperor.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
				usr.verbs += (/mob/verb/Force_Lightning)
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
				return 0
			else
				usr.overlays-= src
				src.worn = 0
				usr.verbs -= (/mob/verb/Force_Lightning)
		Get()
			set src in oview(1)
			src.Move(usr)
			usr<<"You get the [src]!"
		Drop()
			src.Move(usr.loc)
			usr<<"You drop the [src]!"
obj/Sith_Hood
	icon = 'dark.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Respitory_Suit
	icon = 'vader.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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



obj/Jedi_Robe
	icon = 'jedirobe.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Jedi_Hood
	icon = 'jedihood.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/sailor_shirt
	icon = 'sailor clothes.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/sailor_hat
	icon = 'sailor hat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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


obj/Trooper_Suit
	icon = 'trooper.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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

obj/Smith_Hat
	icon = 'smithhat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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

obj/Smith_Apron
	icon = 'blacksmith.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Hammer
	icon = 'hammer.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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

obj/Purple_Lightsaber
	icon = 'purple.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		equip()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		unequip()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Cook_Garments
	icon = 'CookShirt.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/GM_Garments
	icon = 'gm.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/GM_Crown
	icon = 'gmcrown.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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
obj/Cook_Hat
	icon = 'CookHat.dmi'
	icon_state = "walk"
	layer=MOB_LAYER+1
	var/worn = 0
	verb
		wear()
			set src in usr
			if(src.worn == 1)
				usr << "You are already wearing that!"
				return 0
			else
				usr.overlays+= src
				src.worn = 1
		takeoff()
			set src in usr
			if(src.worn == 0)
				usr << "You not wearing that!"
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

