BEGIN QI#LIGH

CHAIN 
IF ~Global("QI#RiniyaLight","GLOBAL",1)~ THEN QI#LIGH LightTalk1.0
@0 /*~Greetings, child. I am Iemial.~*/
= @1 /*~I see you are well, and you have found fine traveling companions.~*/
= @2 /*~I cannot tarry long, but please take this as a reminder that you walk amongst the light. Amongst the clouds. This will keep the dark thoughts at bay.~*/
= @3 /*~And, thank you, <CHARNAME>, for this child's protection.~*/
= @4 /*~Remember, child: it is your desire to see and believe in the good of others. You alone are the master of your life.~*/
= @5 /*~Farewell.~*/
EXTERN QI#RINJ LightTalk1.1

CHAIN QI#RINJ LightTalk1.1
@6 /*~Wait! You... you're the one that has been watching me as well. The one that has protected me sane all these years, and now, you're here again protecting me again.~*/
= @7 /*~Thank you.~*/
EXTERN QI#LIGH LightTalk1.2

CHAIN QI#LIGH LightTalk1.2
@8 /*~You need not thank me, child. The light has always been with you.~*/
= @9 /*~I merely helped you see it.~*/
DO ~GiveItemCreate("QI#GIFT","QI#RIN",0,0,0)
	SetGlobal("QI#RiniyaLight","GLOBAL",2)
	ReallyForceSpell(MYSELF, DRYAD_TELEPORT)~ 
EXIT 