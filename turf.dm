turf
	icon='turf.dmi'
	woodfloor
		icon_state="wood floor"
		density=0
		opacity=0
	royalfloor
		icon_state="royalcarpet"
		density=0
		opacity=0
	castlefloor
		icon_state="castke floor"
		density=0
		opacity=0
	water3
		icon_state="water"
		density=0
		opacity=0
	candle
		icon='fire.dmi'
		icon_state="candle"
		verb
			Kick()
				set src in oview(1)
				usr<<alert("OH NO! Kicking the candle made a fire! Who would have known?")
				usr<<alert("You better put it out! (click it)")
				new/obj/fire(src.loc)
				sleep(30)
				for(var/obj/fire/O in src.loc)
					del(src)
	woodwall
		icon_state="wood wall"
		density=1
		opacity=1
		var/bash=0
		verb
			Bash()
				if(bash>=100)
					view()<<"[usr] bashed the [src]!"
					bash+=5
				else
					view()<<"[usr] nashed the [src] down!!!"
					del src
	door
		icon_state="wooddoor"
		density=0
		opacity=1
		Entered(mob/M)
			src.icon_state="wooddooropen"
			density=0
			opacity=0
			sleep(10)
			src.icon_state="wooddoor"
			opacity=1

	cookdoor
		icon_state="wooddoor"
		density=0
		opacity=1
		Entered(mob/M)
			if(usr.cook==1)
				src.icon_state="wooddooropen"
				density=0
				opacity=0
				sleep(10)
				src.icon_state="wooddoor"
				opacity=1
			else
				usr<<"only the cook can enter here"
				usr.loc=locate(50,26,1)
				return

	kingdoor
		icon_state="wooddoor"
		density=0
		opacity=1
		Entered(mob/M)
			if(usr.king==1)
				src.icon_state="wooddooropen"
				density=0
				opacity=0
				sleep(10)
				src.icon_state="wooddoor"
				opacity=1
			else
				usr<<"only the king can enter here"
				usr.loc=locate(30,48,1)
				return
	Rubble//Creates the turf "Rubble".
		icon = 'turf.dmi'
		icon_state = "grass"


	GMdoor
		icon_state="GMdoor"
		density=0
		opacity=1
		Entered(mob/M)
			if(usr.Admin==1)
				src.icon_state="GMdoor2"
				density=0
				opacity=0
				sleep(10)
				src.icon_state="GMdoor"
				opacity=1
			else
				usr<<"only admins can enter here"
				usr.loc=locate(20,48,1)
				return


	teleport
		icon_state="teleport"
		density=0
		Entered(mob/M)
			if(istype(M,/mob))//is it a mob that entered?
				M.loc=locate(22,19,2)

	teleport2
		icon_state="teleport"
		density=0
		Entered(mob/M)
			if(istype(M,/mob))//is it a mob that entered?
				M.loc=locate(33,27,1)
	teleport3out
		icon_state="tele2"
		density=0
		Entered(mob/M)
			if(istype(M,/mob))//is it a mob that entered?
				M.loc=locate(34,41,4)
				M.icon_state="tiny"

	teleport3int
		icon_state="tele2"
		density=0
		Entered(mob/M)
			if(istype(M,/mob))//is it a mob that entered?
				M.loc=locate(35,26,1)
				M.icon_state="walk"

	wall
		icon_state="wall"
		density=1
		opacity=1
		var/bash=0
		verb
			Bash()
				if(bash>=150)
					view()<<"[usr] bashed the [src]!"
					bash+=5
				else
					view()<<"[usr] bashed the [src] down!!!"
					del src

	cellwall
		icon_state="cellwall"
		density=1
		opacity=0
		var/bash=0
		verb
			Bash()
				if(bash>=150)
					view()<<"[usr] bashed the [src]!"
					bash+=5
				else
					view()<<"[usr] bashed the [src] down!!!"
					del src
	beer
		icon='objects.dmi'
		icon_state="beer"
		density=0
		opacity=0
		verb
			Get()
				set src in oview(1)
				usr<<"You drink the [src]!"
	grass
		icon_state="grass"
		density=0
		opacity=0
	castlesmall
		name="TURTLEVANIA"
		icon_state="castlesmall"
		density=1
		opacity=0
	cfloor
		icon_state="churchfloor"
		density=0
		opacity=0
	anvil
		icon_state="anvil"
		density=1
		opacity=0
	water
		icon_state="water"
		density=1
		opacity=0
	mfloor
		icon_state="mfloor"
		density=0
		opacity=0
	mwall
		icon_state="mwall"
		density=1
		opacity=1
	ment
		icon_state="black"
		density=0
		opacity=0
		Entered(mob/M)
			if(istype(M,/mob))//is it a mob that entered?
				M.loc=locate(26,24,3)

	ment2
		icon_state="black"
		density=0
		opacity=1
		Entered(mob/M)
			if(istype(M,/mob))//is it a mob that entered?
				M.loc=locate(26,67,1)


	rod
		icon='tools.dmi'
		icon_state="handle"
		density=0
		opacity=0
		DblClick()
			switch(input("What to build?.","Build") in list("handle"))
				if("handle")
					usr.contents += new /turf/handle
	metal
		icon_state="metal"
		density=1
		opacity=0
		verb
			CreateRod()
				set src in oview(1)
				set category = "Metal"
				usr.contents += new /turf/rod

	dungeondoor
		icon_state="dungeondoor"
		density=1
		opacity=0
	throne
		icon='objects.dmi'
		icon_state="throne"
		density=0
		opacity=0
	churchwindow
		icon='turf.dmi'
		icon_state="churchwall"
		density=1
		opacity=0
	torch
		icon='objects.dmi'
		icon_state="torch"
		density=1
		opacity=1


/turf/handle
	icon='tools.dmi'
	icon_state="handle"
	verb/combine()
		set src in usr
		if(alert(usr,"Make a purple lightsaber?","Combine","Yes","No")=="Yes")
			var/obj/Purple_Lightsaber/X=Combine(usr,list(/obj/mineral/Purple,/turf/rod),/obj/Purple_Lightsaber)//don't have to add the ',1' to destroy the ingredients because that is the default
			if(X)
				alert(usr,"You Create a Purplen Lightsaber!")
				X.loc=usr
			else
				alert(usr,"You Dont Have that!")
		else
			alert(usr,"Maybe not...")


proc/Combine(atom/S,list/I,atom/B,N = 1)
	for(var/g in I)
		if(locate(g) in S)
		else
			return null
	if(N == 1)
		for(var/g in I)
			var/atom/b = locate(g) in S
			if(b) del(b)
	var/atom/X = new B ()
	return X
