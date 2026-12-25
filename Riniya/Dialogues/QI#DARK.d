BEGIN QI#DARK

CHAIN
IF ~Global("QI#RiniyaSoulFight","GLOBAL",3)~ THEN QI#DARK DarkSoul1.0
@0 /*~Hello, my little turnip.~*/
= @1 /*~You didn't think you could keep me at bay forever, did you?~*/
EXTERN QI#RINJ DarkSoul1.1

CHAIN QI#RINJ DarkSoul1.1
@2 /*~No, no, no! Go away!~*/
EXTERN QI#DARK DarkSoul1.2

CHAIN QI#DARK DarkSoul1.2
@3 /*~Tsk, tsk. All those dark thoughts swirling within you: the despair, the desperation, the cowardice...~*/
= @4 /*~All so delicious.~*/
= @5 /*~You used to think of butterflies, waterfalls, and a nice, warmth hearth, but now... you carry so much doubt and almost - what is that I detect? Abhorrence?~*/
= @6 /*~Had I known the winters would have such an effect on you, I would have brought you here sooner.~*/
= @7 /*~Regardless, I have come to take what is rightfully mine - the bit of magic you stole from me.~*/
= @8 /*~And, your soul.~*/
EXTERN QI#RINJ DarkSoul1.3

CHAIN QI#RINJ DarkSoul1.3
@9 /*~It was never my intention to steal from you - I didn't even want your magic to begin with!~*/
EXTERN QI#DARK DarkSoul1.5

CHAIN QI#DARK DarkSoul1.5
@10 /*~If you don't want it, then I'll be taking it back. Starting with your life.~*/
END
++ @11 /*~I will not allow you to take her life or her soul.~*/ + DarkSoul1.5.1
++ @12 /*~Stay away from her, or you will have to face me!~*/ + DarkSoul1.5.1
++ @13 /*~(Say nothing.)~*/ + DarkSoul1.5x
++ @14 /*~This should be interesting.~*/ + DarkSoul1.5.3

// Riniya is protected, Devil goes away, Monsters Spawn
CHAIN QI#DARK DarkSoul1.5.1
@15 /*~Eh? You've found another protector, Riniya?~*/
= @16 /*~In the end, it matters naught to me. I am here to take Riniya, and that is it.~*/
= @17 /*~But, since you are here... I suppose we could all have a little fun.~*/
= @18 /*~Fine, then. Have it your way, I'll be back for you though, my little turnip. You can't run or hide from me forever.~*/
DO ~SetGlobal("QI#RiniyaSoulFight","GLOBAL",4) 
	SetGlobal("QI#RiniyaProtected","GLOBAL",1)
	ReallyForceSpell(MYSELF, DRYAD_TELEPORT)~ 
EXIT 

CHAIN QI#DARK DarkSoul1.5x
@19 /*~Come now, my little turnip. It's time to go.~*/
EXTERN QI#RINJ DarkSoul1.5xx

CHAIN QI#RINJ DarkSoul1.5xx
@20 /*~No, no, NO!~*/
DO ~DropInventory() LeaveParty() Kill(Myself)~ 
EXTERN QI#DARK DarkSoul1.5xxx

// Riniya is killed, PC gets reward
CHAIN QI#DARK DarkSoul1.5xxx
@21 /*~Delicious.~*/
= @22 /*~I haven't forgotten about you, <CHARNAME>. You made my life easier by not letting our little turnip go so willingly. Such obedience deserves a reward, no?~*/
= @23 /*~Enjoy yourself and your new found knowledge.~*/
DO ~AddExperienceParty(50000) 
	SetGlobal("QI#RiniyaSoulFight","GLOBAL",4) 
	ReallyForceSpell(MYSELF, DRYAD_TELEPORT)~ 
EXIT 

CHAIN QI#DARK DarkSoul1.5.3
@24 /*~Mortals never cease to amaze me.~*/
= @25 /*~It's almost a pity that those you travel with don't care for your well-being. Almost a pity.~*/
EXTERN QI#DARK DarkSoul1.5x

