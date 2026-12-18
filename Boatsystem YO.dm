turf/water2
	icon='turf.dmi'
	icon_state="water"
	Enter(mob/M) //So that when they touch it
		if(ismob(M)) //if it is a mob
			if(usr.boat==0) //if the var boat equals 0
				usr.loc=locate(usr.x,usr.y,usr.z) // they can go on the water
				return //TO MAKE SURE THEY CAN'T PASS
			else //if they var boat does equal 1
				usr.icon_state="boat" //the person's icon changes into the boat
				usr.loc=locate(x,y,z)
				usr.overlays-= 'sailor clothes.dmi'
				usr.overlays-= 'sailor hat.dmi'
				usr.overlays-= 'sithsaber.dmi'
				usr.overlays-= 'emperor.dmi'
				usr.overlays-= 'dark.dmi'
	Exited(mob/M) //if they are in the water and get out
		if(ismob(M)) //if its a mob
			if(usr.boat==1) //if the var equals 1
				usr.icon_state="tiny" //the persons icon chnages back to the original
			else //if var boat doesnt equal 1
				return //they cant go out of the water i think...but you wont really need this if they got int water
//Sry i am not including any icons...cause i know you won't use it anyways

//now this is for the var boat
mob/var
	boat=0 //see how it equals 0..that so they have to earn it to be 1//which means they can sail//come up with an idea to make it 1

//now this is a test of how to make it 1
mob/verb/BuildDestroy_Boat()
	set name="Build/Destroy Boat"
	set category="Sailor"
	if(usr.boat==0)//see this how i use ==. I dont know why i have to use it but i have to
		usr.boat=1 //like the top this makes it 1
		usr<<"You Build A Boat!" //this is  a message to the person that they can sail"
	else	 //you dont have to put this in its just if they dont want to sail
		usr.boat=0
		usr<<"You destroyed the boat =(" //just like the top