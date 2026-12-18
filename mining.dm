/*This is just some extra stuff to add a visual base to the
  demo.*/

obj/pickaxe									//Our pickaxe
	icon='pick.dmi'
	icon_state="walk"
	var/worn=0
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
				src.worn = 0						//The pickaxe's icon file
	verb/Get()								//The get verb
		set src in oview(0)					//Have the verb appear if the player is over the items
		src.Move(usr)						//Move the item into the players contents
		usr<<"You get the [src]!"			//Give a message
	verb/Drop()								//The Drop verb
		src.Move(usr.loc)					//Move the item to the players location
		usr<<"You drop the [src]!"			//Give a message


						//The grass' icon f								//Move() proc
						//Return the parent proc

mob/Stat()									//Mobile's Stat() proc
	..()									//Call the parent proc
	statpanel("Mining")						//New statpanel named "Mining"
	stat("Mining Level:","[MiningLevel] ([round((MiningEXP/MiningMaxEXP)*100,0.01)]%)")  //Mining Level and EXP
			//New statpanel named "Contents", shows the contents list

/*This part is going to show you how we're going to
  make the minerals. We will give it an icon, and
  how to give a description.*/

obj									//Object
	mineral							//The category our minerals are going \
									  to be in.
		icon='tools.dmi'			//We want to set the icon variable to \
									  be set to minerals.dmi for          \
									  everything under /obj/minerals.
		Click()						//The Click() proc, (it's okay to use \
									  'usr' here. Applies to everything   \
									  under /obj/mineral.
			usr<<"[Description]"	//Send the minerals (src) Description \
									  to the player (usr).
		Red						//Ruby, below is going to be it's vars.
			icon_state="red"		//We set the name of the icon.
			Probability=10			//We set the Probability variable to  \
									  10, which will be equivelent to 10%
			LevelReq=3				//We set the Mining Level required
			Description="A shining red crystal."	//Our decription for the ruby
		Blue					//Sapphire, below is going to be it's \						  vars.
			icon_state="blue"	//We set the name of the icon.
			Probability=15			//We set the Probability variable to  \
									  15, which will be equivelent to 15%
			LevelReq=3				//We set the Mining Level required
			Description="A shining blue crystal."	//Our decription for the sapphire
		Orange						//Topaz, below is going to be it's vars.
			icon_state="orange"		//We set the name of the icon.
			Probability=25			//We set the Probability variable to  \
									  25, which will be equivelent to 25%
			LevelReq=1				//We set the Mining Level required
			Description="A shining yellow crystal."
		Green					//Sapphire, below is going to be it's \
									  vars.
			icon_state="green"	//We set the name of the icon.
			Probability=15			//We set the Probability variable to  \
									  15, which will be equivelent to 15%
			LevelReq=3				//We set the Mining Level required
			Description="A shining green crystal."
		Purple					//Sapphire, below is going to be it's \
									  vars.
			icon_state="purple"	//We set the name of the icon.
			Probability=30			//We set the Probability variable to  \
									  15, which will be equivelent to 15%
			LevelReq=3				//We set the Mining Level required
			Description="A shining purple crystal."
		Pearl					//Sapphire, below is going to be it's \
									  vars.
			icon_state="Pearl"	//We set the name of the icon.
			Probability=2			//We set the Probability variable to  \
									  15, which will be equivelent to 15%
			LevelReq=1				//We set the Mining Level required
			Description="A round white pearl."


/*In here, we're going to show you how to make *PROPER*
  mining proc. This can be easily edited. */

mob													//Mobile
	proc											//This declares that we want a proc
		Mine(var/obj/mineral/M)						//The Mine() proc, takes 1 variable
			if(!M)									//If M does not exist
				return								//Stop the proc
			if(MiningPause)							//If the player's MiningPause=1
				return								//Stop the proc
			if(M.LevelReq>MiningLevel)				//If the minerals required level is  \
													  higher than your Mining Level
				src<<"You need a Mining Level of [M.LevelReq]!"  //Give a warning message
				return								//Stop the proc
			MiningPause=1							//Set MiningPause to 1
			src<<"You start mining..."
			src.icon_state="Mining"
			AllowMove=0
			sleep(600)
			src.icon_state=""
			AllowMove=1
									//Pause the proc for the amount      \
													  designated.
			if(prob(M.Probability+MiningLevel)) 	//The probability of the statement   \
													  passing
				src<<"You get a [M]!"				//You get the mineral!!
				contents.Add(M)						//Add the mineral to the players	 \
													  contents
				MiningEXP++							//Add 1 MiningEXP
				MineLevel()							//Call the MineLevel() proc
			else									//If the statement failed...
				src<<"All you see is rocks!"		//Give a failure statement
			MiningPause=0							//Make MiningPause equal 0

		MineMultiple(var/list/Minerals)				//The MineMultiple() proc, takes 1   \
													  variable
			if(MiningPause)							//If the player's MiningPause=1
				return								//Stop the proc
			MiningPause=1							//Set MiningPause to 1
			src<<"You start mining..."
			AllowMove=0
			sleep(600)
			AllowMove=1					//Pause the proc for the amount      \
													  designated.
			for(var/obj/mineral/M in Minerals)		//Loop through all the contents of   \
													  the list: Minerals.
				if(M.LevelReq<=MiningLevel)				//If the minerals required level is  \
														  less than you equal to your Mining Level
					if(prob(M.Probability+MiningLevel))	//The probability of the statement   \
														  passing
						src<<"You get a [M]!"			//You get the mineral!!
						contents.Add(M)					//Add the mineral to the players	 \
														  contents
						MiningEXP++						//Add 1 MiningEXP
						MineLevel()						//Call the MineLevel() proc
						break							//Stop the loop from looping.
					else								//If the statement failed...
						Minerals.Remove(M)				//Remove the chosen item from the list
				else									//If it isn't
					Minerals.Remove(M)					//Remove the chosen item from the list
			if(!length(Minerals))					//If the length of the list is 0
				src<<"All you see is rocks!"		//Give a failure statement

			MiningPause=0							//Make MiningPause equal 0

		MineLevel()									//The MineLevel() proc
			if(MiningEXP>=MiningMaxEXP)				//If the players MiningEXP is higher \
													  then the MaxEXP...
				MiningEXP=0							//Make MiningEXP equal 0 now
				MiningLevel++						//Add 1 to MiningLevel
				MiningMaxEXP+=5						//Add 5 to the MaxEXP
				src<<"You Mining Ability increased!"//Display the level message.

/*Okay, here we're going to show you how to create
  the Mining verb, and how to call the Mining proc.*/

turf								//turf
	rock							//The category our rocks will be in.
		icon='tools.dmi'			//We want to set the icon variable to \
									  be set to rocks.dmi for
		density=1					//We want our rocks to be dense.	  \
									  applies to everything under		  \
									  /turf/rocks
		verb/Mine()					//We'll define our verb here, and edit\
									  it in the corresponding rock.
		Rock					//Our ruby rock
			icon_state="rock2"		//We set the name of the icon.
			Mine()					//Starting of the verb
				set src in oview(1) //Make sure that the rock is always 1 \
									  tile from the player
				if(get_dir(usr,src)!=usr.dir)	//If the direction returned \
												  by get_dir() does not     \
												  match the player's direction
					return						//Stop the verb
				if(!(locate(/obj/pickaxe) in usr.contents))	//If a Pick Axe \
															  is not found  \
															  in the players\
															  contents
					usr<<"You need a Pick Axe!"				//Give a message
					return									//Then stop
				usr.MineMultiple(list(new/obj/mineral/Red, \
									new/obj/mineral/Blue, \
									new/obj/mineral/Purple, \
									new/obj/mineral/Orange, \
									new/obj/mineral/Green))//call the Mine() proc with \
												  new/obj/mineral/Ruby as an\
												  argument




			//call the MineMultiple() \
																  proc with a list() as an \
																  argument


/*In this part of the demo, this is where we are going to
  store all of our variables. Variables are the things
  that keep our internal information. Things like,
  experience, level, health, etc., are kept in variables.
  In this section, we will learn how to set several types
  of variables.*/

mob                  		//Mobile
	var                 	//This declares that we want a variable
		MiningEXP=0			//This will be our Mining EXP, we need to \
		                      set it at 0.
		MiningMaxEXP=10 	//This will be our Mining Max EXP, we can \
						      set it at a certain value.
		MiningLevel=1		//This will be our Mining Level, we need  \
							  to set this at 1.
		MiningDelay=20		//The time you wait until you can mine    \
							  again.
		tmp
			MiningPause=0   //This will determine when we can mine.   \
							  1 = not able, 0 = able (We want to make \
							  this temporary so it won't save.)


obj/mineral					//Object, restricted to mineral
	var						//This declares that we want a variable
		Probability=0		//The number that tells how often the     \
							  mineral can be mined.
		LevelReq=1			//The required Mining Level for the       \
							  mineral to be mined.
		Description=""		//This will determine what the minerals   \
							  description is. The "" is not required, \
							  but it's a good reminder of what it's   \
							  purpose is.