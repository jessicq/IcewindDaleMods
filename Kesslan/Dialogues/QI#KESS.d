BEGIN QI#KESS

CHAIN
IF ~NumTimesTalkedTo(0)~ THEN QI#KESS KesslanJoined1.0
@0 /*~You! Where did you come from?~*/
= @1 /*~Don't speak loudly, the lizards will hear us.~*/ 
END 
++ @2 /*~I have dispatched the ones in this vicinity. There is no need to hide anymore.~*/ + KesslanJoined1.1
++ @3 /*~You are free to go. You need not hide amongst the shadows.~*/ + KesslanJoined1.1
++ @4 /*~I have come from Kuldahar. My quest has led me here.~*/ + KesslanJoined1.0.1
++ @5 /*~Another spawn of the enemy?! You will die now!~*/ + KesslanJoined1.0x

CHAIN QI#KESS KesslanJoined1.0x
@6 /*~If you draw arms, then I, too, will do so.~*/
= @7 /*~Nature have mercy on our souls.~*/
DO ~Enemy() Attack(Player1)~ EXIT 

CHAIN QI#KESS KesslanJoined1.0.1
@8 /*~Kuldahar? Quest?~*/
= @9 /*~Hm, I do not know of your quest, but if it has led you here, then my suspicions are correct.~*/
= @10 /*~I must make haste.~*/
= @11 /*~I assume the lizards have been taken care, if you're able to talk so freely. Good. This will make my life easier.~*/
END 
++ @12 /*~Wait! Perhaps our goals align. We could travel together; it would make searching this area easier.~*/ + KesslanJoined1.3
++ @13 /*~Good luck on your travels.~*/ DO ~EscapeArea()~ EXIT 

CHAIN QI#KESS KesslanJoined1.1
@14 /*~They're dead? Good. This will make my life easier.~*/
= @15 /*~Why are you here?~*/
END 
++ @16 /*~A little 'thank you' would be appreciated.~*/ + KesslanJoined1.1.1
++ @17 /*~My business is my own.~*/ + KesslanJoined1.1.2
++ @18 /*~I have been sent here by Arundel on a quest of grave significance.~*/ + KesslanJoined1.1.3

CHAIN QI#KESS KesslanJoined1.1.1
@19 /*~Hm.~*/
= @20 /*~You haven't answered my question, so I will ask it again: why are you here?~*/
END 
++ @21 /*~My business is my own.~*/ + KesslanJoined1.1.2
++ @22 /*~I have been sent my Arundel to retrieve the Heartstone Gem.~*/ + KesslanJoined1.1.3

CHAIN QI#KESS KesslanJoined1.1.2
@23 /*~That's wise of you not to divulge your business to a stranger.~*/
= @24 /*~However, if there are adventurers like you in this cavern, then my suspicions are correct.~*/
EXTERN QI#KESS KesslanJoined1.2

CHAIN QI#KESS KesslanJoined1.1.3
@25 /*~Arundel? Quest?~*/
= @26 /*~You divulge too much information to a stranger, but this name is familiar to me. If he has sent you here, then my suspicions are correct.~*/
EXTERN QI#KESS KesslanJoined1.2

CHAIN QI#KESS KesslanJoined1.2
@27 /*~I must make haste.~*/
= @28 /*~Safe travels.~*/
END 
++ @29 /*~Wait! Perhaps our goals align. We could travel together; it would make searching this area easier.~*/ + KesslanJoined1.3
++ @30 /*~Good luck on your travels.~*/ DO ~EscapeArea()~ EXIT 

CHAIN QI#KESS KesslanJoined1.3
@31 /*~I prefer to travel alone.~*/
= @32 /*~But you are able to hold your own. I suppose I could make an exception just this once. The circumstances are dire.~*/
= @33 /*~Fine. Let us be off, stranger.~*/
END 
++ @34 /*~I have a name, you know. You can call me <CHARNAME>.~*/ + KesslanJoined1.4
++ @35 /*~I am <CHARNAME>, is a pleasure to meet you... ?~*/ + KesslanJoined1.4
++ @36 /*~Sure, let's go.~*/ DO ~SetGlobal("QI#KesslanJoined","GLOBAL",1) JoinParty()~ EXIT 

CHAIN QI#KESS KesslanJoined1.4
@37 /*~Kesslan. That is my name.~*/
= @38 /*~Now, let's go. We're wasting time.~*/
DO ~SetGlobal("QI#KesslanJoined","GLOBAL",1) JoinParty()~ EXIT 


BEGIN QI#KESSP

CHAIN
IF ~Global("QI#KesslanJoined","GLOBAL",1)~ THEN QI#KESSP KesslanLeft1.0
@39 /*~All things must come to an end. I will leave, and I will not return.~*/
END
++ @40 /*~Safe travels, Kesslan.~*/ DO ~SetGlobal("QI#KesslanJoined","GLOBAL",0) EscapeArea()~ EXIT 
++ @41 /*~No, that was my mistake. Stay with the party.~*/ EXIT 