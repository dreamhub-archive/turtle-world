
mob // The player
	verb // The verbs
		ShootGun() // This is the shooting verb.
			set category="Weapon"
			if(usr.fired == 0)// If the usr can shoot...
				var/obj/Bullet/O = new /obj/Bullet(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.fired = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.fired = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		Fire() // This is the proc. Exactly the same thing as the verb.
			if(usr.fired == 0)// If the usr can shoot...
				var/obj/Bullet/O = new /obj/Bullet(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.fired = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.fired = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		fired = 0 // The variable to stop super fast shooting.




mob // The player
	verb // The verbs
		ShootBow() // This is the shooting verb.
			set category="Weapon"
			if(usr.arrowed == 0)// If the usr can shoot...
				var/obj/Arrow/O = new /obj/Arrow(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.arrowed = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.arrowed = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		Bow() // This is the proc. Exactly the same thing as the verb.
			if(usr.arrowed == 0)// If the usr can shoot...
				var/obj/Arrow/O = new /obj/Arrow(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.arrowed = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.arrowed = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		arrowed = 0 // The variable to stop super fast shooting.



mob // The player
	verb // The verbs
		Force_Lightning() // This is the shooting verb.
			set category="Magic"
			if(usr.forced == 0)// If the usr can shoot...
				var/obj/Force/O = new /obj/Force(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.forced = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.forced = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		Force() // This is the proc. Exactly the same thing as the verb.
			if(usr.forced == 0)// If the usr can shoot...
				var/obj/Force/O = new /obj/Force(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.forced = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.forced = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		forced = 0

mob // The player
	verb // The verbs
		Fireball() // This is the shooting verb.
			set category="Magic"
			if(usr.fire == 0)// If the usr can shoot...
				var/obj/Fire/O = new /obj/Fire(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.fire = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.fire = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		Magic() // This is the proc. Exactly the same thing as the verb.
			if(usr.fire == 0)// If the usr can shoot...
				var/obj/Fire/O = new /obj/Fire(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.fire = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.fire = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		fire = 0

mob // The player
	verb // The verbs
		Ice() // This is the shooting verb.
			set category="Magic"
			if(usr.iced == 0)// If the usr can shoot...
				var/obj/Ice/O = new /obj/Ice(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.iced = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.iced = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		Magic2() // This is the proc. Exactly the same thing as the verb.
			if(usr.iced == 0)// If the usr can shoot...
				var/obj/Ice/O = new /obj/Ice(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.iced = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.iced = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		iced = 0

mob // The player
	verb // The verbs
		Hadoken() // This is the shooting verb.
			set category="Magic"
			if(usr.blasted == 0)// If the usr can shoot...
				var/obj/Blast/O = new /obj/Blast(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.blasted = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.blasted = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		Beam() // This is the proc. Exactly the same thing as the verb.
			if(usr.blasted == 0)// If the usr can shoot...
				var/obj/Blast/O = new /obj/Blast(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.blasted = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.blasted = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		blasted = 0

mob // The player
	verb // The verbs
		Lightning() // This is the shooting verb.
			set category="Magic"
			if(usr.bolt == 0)// If the usr can shoot...
				var/obj/Bolt/O = new /obj/Bolt(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.bolt = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.bolt = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		shock() // This is the proc. Exactly the same thing as the verb.
			if(usr.bolt == 0)// If the usr can shoot...
				var/obj/Bolt/O = new /obj/Bolt(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.bolt = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.bolt = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		bolt = 0

mob // The player
	verb // The verbs
		Stone() // This is the shooting verb.
			set category="Magic"
			if(usr.stoned == 0)// If the usr can shoot...
				var/obj/Stone/O = new /obj/Stone(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.stoned = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.stoned = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		stone() // This is the proc. Exactly the same thing as the verb.
			if(usr.stoned == 0)// If the usr can shoot...
				var/obj/Stone/O = new /obj/Stone(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.stoned = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.stoned = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		stoned = 0




mob // The player
	verb // The verbs
		GMorb() // This is the shooting verb.
			set category="Magic"
			if(usr.orbed2 == 0)// If the usr can shoot...
				var/obj/WaterOrb/O = new /obj/WaterOrb(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.orbed2 = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.orbed2 = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		gmorb() // This is the proc. Exactly the same thing as the verb.
			if(usr.orbed2 == 0)// If the usr can shoot...
				var/obj/WaterOrb/O = new /obj/WaterOrb(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.orbed2 = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.orbed2 = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		orbed2 = 0

mob // The player
	verb // The verbs
		Moose() // This is the shooting verb.
			set category="Magic"
			if(usr.moosed == 0)// If the usr can shoot...
				var/obj/Moose/O = new /obj/Moose(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.moosed = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.moosed = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont cval the rest, or nothing happens.
	proc // The procs
		moose() // This is the proc. Exactly the same thing as the verb.
			if(usr.moosed == 0)// If the usr can shoot...
				var/obj/Moose/O = new /obj/Moose(src.loc) // We make this so that O means the bullet.
				walk(O,usr.dir) // The O walks towards the usr's direction...
				usr.moosed = 1 // The usr has fired...
				spawn(15) // CHANGE THIS NUMBER TO CONTROL THE SPEED AS DESIRED. THE HIGHER THE NUMBER, THE SLOWER YOU SHOOT.
					usr.moosed = 0 // The usr can shoot again.
					del(O) // then we delete the bullet. I make this so that the bullet disppears after a while.
			else // If the user cannot shoot
				return // dont calll the rest, or nothing happens.
		//WE CANNOT USE THE SAME NAME FOR THE VERB AND THE PROC, BECAUSE THE DREAMMAKER
		//TAKES IT AS DUPLICATE DEFINITION, SO WE HAVE TO USE DIFFERENT NAMES.
	var // The variables // The health points.
		moosed = 0
