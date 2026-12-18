mob
	Luigi
		name="Luigi"
		icon='turtle.dmi'
		icon_state="npc"
		HP=9999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
		density=1
		Click()
			set src in oview(1)
			if(usr.begin==0)
				switch(input("Below pick one of the following jobs you wish for your character to be.it determines what you are in chat.","Character Background?") in list("King","preist","Jedi","Sith","royalguard","archer","peasent","redmage","bluemage","jester","blacksmith","Sailor","Cook","Doctor"))
					if("King")
						if(king==0)
							king+=1
							usr.loc=locate(30,46,1)
							usr.king=1
							usr.turtos+=500
							usr.begin=1
							usr.verbs += (/mob/verb/Shackle)
							usr.verbs += (/mob/verb/UnShackle)
							usr.verbs += (/mob/verb/Jail)
							usr.verbs += (/mob/verb/Unjail)
							usr.verbs += (/mob/verb/Give_Turtos)
						else
							usr<<"there is already a King or queen pick a different job"
							return
					if("Cook")
						if(cook<=4)
							cook+=1
							usr.cook=1
							usr.begin=1
							usr.loc=locate(55,26,1)
							usr.verbs += (/mob/verb/Kings_Food)
						else
							usr<<"There is already one cook pick a different job"
							return
					if("Doctor")
						if(doc<=3)
							doc+=1
							usr.doc=1
							usr.begin=1
							usr.loc=locate(13,68,1)
							usr.verbs += (/mob/verb/Heal)
							usr.verbs += (/mob/verb/Cure)
							usr.contents += new /obj/Doctor_Clothes
							usr.contents += new /obj/Doctor_Hat
						else
							usr<<"There are already three doctors pick a different job"
							return
					if("Sailor")
						if(sailor<=4)
							sailor+=1
							usr.begin=1
							usr.loc=locate(30,24,1)
							usr.verbs += (/mob/verb/BuildDestroy_Boat)
							usr.contents += new /obj/sailor_shirt
							usr.contents += new /obj/sailor_hat
						else
							usr<<"THERE IS 4 SAILORS ALREADY YO HO HO"
							return
					if("Jedi")
						if(jedi<=3)
							jedi+=1
							usr.begin=1
							usr.loc=locate(34,39,1)
							usr.contents += new /obj/Jedi_Hood
							usr.contents += new /obj/Jedi_Robe
							usr.contents += new /obj/Lightsaber
							usr<<alert("you are one of three lucky people to become a jedi but where there are jedi there are sith only two though.")
						else
							usr<<"there is already three lucky jedi pick a different job"
							return
					if("Sith")
						if(sith<=2)
							sith+=1
							usr.begin=1
							usr.loc=locate(35,31,2)
							usr.contents += new /obj/Sith_Hood
							usr.contents += new /obj/Sith_Robe
							usr.contents += new /obj/Sith_Lightsaber
							usr<<alert("you are one of two lucky people to become a sith but where there are sith there are jedi only three though.")
						else
							usr<<"there is already two lucky sith pick a different job"
							return
					if("blacksmith")
						if(smith<=1)
							smith+=1
							usr.begin=1
							usr.loc=locate(18,25,1)
							usr.verbs += (/mob/verb/Smith)
							usr.contents += new /obj/Smith_Hat
							usr.contents += new /obj/Smith_Apron
						else
							usr<<"there is already a blacksmith pick a different job"
							return
					if("jester")
						if(jester==0)
							jester+=1
							usr.begin=1
							usr.loc=locate(34,39,1)
						else
							usr<<"there is already a Jester pick a different job"
							return
					if("preist")
						if(preist==0)
							preist+=1
							usr.begin=1
							usr.loc=locate(6,7,1)
							usr.verbs += (/mob/verb/Unzombie)
							usr.verbs += (/mob/verb/Heal)
						else
							usr<<"there is already a preist pick a different job"
							return
					if("royalguard")
						if(royalguard<=4)
							royalguard+=1
							usr.begin=1
							usr.loc=locate(19,46,1)
						else
							usr<<"there is already four guards pick a different job"
							return
					if("archer")
						if(archer<=4)
							archer+=1
							usr.begin=1
							usr.loc=locate(40,46,1)
						else
							usr<<"there is already four archers pick a different job"
							return
					if("redmage")
						if(mage<=4)
							mage+=1
							usr.begin=1
							usr.loc=locate(31,32,1)
							usr.contents += new /obj/Mage_hat
							usr.contents += new /obj/Mage_Clothes
							usr.contents += new /obj/Magic_Staff
						else
							usr<<"there is already four redmages pick a different job"
							return
					if("bluemage")
						if(mage2<=4)
							mage2+=1
							usr.begin=1
							usr.loc=locate(31,32,1)
							usr.contents += new /obj/Bluemage_Hat
							usr.contents += new /obj/Bluemage_Robe
							usr.contents += new /obj/Magic_Staff
						else
							usr<<"there is already four bluemages pick a different job"
							return
					if("peasent")
						if(peasent<=10000)
							peasent+=1
							usr.begin=1
							usr.loc=locate(30,32,1)
							usr.verbs += (/mob/verb/Rebel)
							usr.contents += new /obj/Peasent_Clothes
							usr.contents += new /obj/Peasent_Hat
						else
							usr<<"there is already 10000 peasents pick a different job"
							return
						..()
					else
						usr<<"hello again!"












mob
	Commander
		name="Delta-307"
		icon='trooper.dmi'
		icon_state="comander"
		HP=9999999999999999999999999999999999999999999999999999999999999
		density=1
		Click()
			set src in oview(1)
			switch(input(" Hello there would you like to join the republic? We always need new troops.","Join The Republic") in list("Yes","No"))
				if("Yes")
					usr.contents += new /obj/Trooper_Suit
				else
					usr<<"Ok but if you ever change your mind ill be here!"
					return
