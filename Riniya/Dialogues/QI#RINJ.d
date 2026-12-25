BEGIN QI#RINJ 

/**************************************************************************************************
									Interjections
**************************************************************************************************/

I_C_T CDDAEN 2 QI#RINCDDAEN
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@0 /*~I cannot imagine being mute... we need to help this poor soul rest.~*/
END 

I_C_T DACOLYTE 0 QI#RINDACOLYTE
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@1 /*~No, no! That was not us. Please, <CHARNAME>, tell them!~*/
END 

I_C_T DAMBERE 3 QI#RINDAMBERE
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@2 /*~... I think I would much rather be roasted alive than frozen to death... ~*/
END 

I_C_T DARUNDEL 7 QI#RINDARUNDEL1
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@3 /*~I wish these occurrences were false... ~*/
END 

I_C_T DARUNDEL 17 QI#RINDARUNDEL2
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@4 /*~I would sooner bury myself under fur blankets than march into the darkness unaware of the evils surrounding me... but this Kaleel must be a brave man.~*/
END 

I_C_T DARUNDEL 74 QI#RINDARUNDEL3
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@5 /*~Ohh, it would be wonderful to travel in warmer climates... even if it is in a cavern. Anything is better than standing in a blizzard.~*/
END 

I_C_T DDAVIN 6 QI#RINDDAVIN
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@6 /*~<CHARNAME>, we must help these people. We must.~*/
END 

I_C_T DEREVAIN 3 QI#RINDEREVAIN
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@7 /*~I, too, am used to the sunny climate... I long for it so.~*/
END 

I_C_T DGINA2 4 QI#RINDGINA2
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@8 /*~I once 'fell down' two flights of stairs. I had to take a whole week to recover... ~*/
END 

I_C_T DHATRED 4 QI#RINDHATRED
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@9 /*~Beauty is life, and life is beauty. Death is an end to beauty.~*/
END

I_C_T DLIZARDK 2 QI#RINDLIZARDK
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@10 /*~Good thing I'm not human, hehe. Ohh, that was a terrible joke, wasn't it? I'm so sorry.~*/
END 

I_C_T DLWRUM 0 QI#RINDLWRUM
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@11 /*~Sometimes, a child's tall tale is actually the truth. It's a shame that we don't believe the young, when they are the ones most likely to be influenced by more dangerous aspects of the world.~*/
END

I_C_T DVALESTI 1 QI#RINDVALESTI
== QI#RINJ IF ~InParty("QI#RIN") InMyArea("QI#RIN") !StateCheck("QI#RIN",CD_STATE_NOTVALID)~ THEN 
@12 /*~I wish I could've witnessed the arboretum when it was at its finest. I am sure it was such a beautiful sight for sore eyes.~*/
END 


/**************************************************************************************************
									Event Dialogues
**************************************************************************************************/

// Berserk
CHAIN
IF ~Global("QI#RiniyaBerserk","GLOBAL",2) !Global("QI#RiniyaReallyBerserk","GLOBAL",1)~ THEN QI#RINJ Berserk1.0
@25 /*~I-- ~*/
= @587 /*~I'm sorry, <CHARNAME>. These headaches of mine can sometimes cause disorientation... and I lose track of reality.~*/
= @588 /*~I'll try my hardest to fight through it next time.~*/
DO ~SetGlobal("QI#RiniyaBerserk","GLOBAL",0)~ EXIT

// Really Berserk
CHAIN
IF ~Global("QI#RiniyaBerserk","GLOBAL",2) Global("QI#RiniyaReallyBerserk","GLOBAL",1)~ THEN QI#RINJ ReallyBerserk1.0
@590 /*~<CHARNAME>!~*/
= @591 /*~I... I'm sorry. I have no excuse... I'm so sorry.~*/
= @592 /*~These headaches of mine are becoming too powerful, and I just... I'm sorry... ~*/
DO ~SetGlobal("QI#RiniyaBerserk","GLOBAL",0)
	SetGlobal("QI#RiniyaReallyBerserk","GLOBAL",0)~ EXIT

// Yeti Pelts
CHAIN
IF ~Global("QI#RiniyaYetiPelts","GLOBAL",1)~ THEN QI#RINJ HasYetiPelt1.0
@13 /*~Such large pelts... and they're so furry.~*/
= @14 /*~It's such a shame to see life reduced to a pile of pelts. I hope they will not be used as trophies but for warm clothing and a hefty blanket.~*/
= @15 /*~I think... I think that would be a good use for them.~*/
DO ~SetGlobal("QI#RiniyaYetiPelts","GLOBAL",2)~ EXIT


// Area Away From Kuldahar Event
CHAIN
IF ~Global("QI#RiniyaOutside","GLOBAL",1)~ THEN QI#RINJ OutsideKuldahar1.0
@16 /*~Ugh. Please give me a moment, <CHARNAME>. My head is beginning to spin.~*/
END 
++ @17 /*~Of course. Please take the time you need.~*/ + OutsideKuldahar1.1
++ @18 /*~Fine. I can give you a few seconds.~*/ + OutsideKuldahar1.1
++ @19 /*~I suppose we can spare a few moments.~*/ + OutsideKuldahar1.1
++ @20 /*~No, we have to march on.~*/ + OutsideKuldahar1.0.1

CHAIN QI#RINJ OutsideKuldahar1.0.1
@21 /*~No, please, I really need to stop. It will only take a few moments... ~*/
END 
++ @22 /*~Fine. I can give you a few seconds.~*/ + OutsideKuldahar1.1
++ @23 /*~I suppose we can spare a few moments.~*/ + OutsideKuldahar1.1
++ @24 /*~You're pathetic. How did you survive for so long?~*/ + OutsideKuldahar1.0.2

CHAIN QI#RINJ OutsideKuldahar1.0.2
@25 /*~I-- ~*/
= @26 /*~Ugh... ~*/
EXTERN QI#RINJ OutsideKuldahar1.2

CHAIN QI#RINJ OutsideKuldahar1.1
@27 /*~Thank you... ~*/
EXTERN QI#RINJ OutsideKuldahar1.2

CHAIN QI#RINJ OutsideKuldahar1.2
@28 /*~Okay, I feel a bit better now. It seems the farther away we get from Kuldahar, the more my temples begin to throb.~*/
END
++ @29 /*~Are you sure you can travel in your condition?~*/ + OutsideKuldahar1.2.1
++ @30 /*~I think you need to go back to Kuldahar.~*/ + OutsideKuldahar1.2.2
++ @31 /*~You really are pathetic.~*/ + OutsideKuldahar1.2.3

CHAIN QI#RINJ OutsideKuldahar1.2.1
@32 /*~Yes, I am sure.~*/
= @33 /*~These migraines come and go. Sometimes, they simply cause me to feel a little nauseous, but other times... ~*/
EXTERN QI#RINJ OutsideKuldahar1.3

CHAIN QI#RINJ OutsideKuldahar1.2.2
@34 /*~If I go back now, how can I ensure that the great winters of Icewind Dale won't some day overtake the radiance of the Great Oak?~*/
EXTERN QI#RINJ OutsideKuldahar1.3

CHAIN QI#RINJ OutsideKuldahar1.2.3
@35 /*~Your words may ring true, but there are greater powers beyond me at work here.~*/
EXTERN QI#RINJ OutsideKuldahar1.3

CHAIN QI#RINJ OutsideKuldahar1.3
@36 /*~I don't need to go back to Kuldahar. I can't.~*/
= @37 /*~I can't hide forever... ~*/
= @38 /*~But, we can keep moving.~*/
DO ~SetGlobal("QI#RiniyaOutside","GLOBAL",2)~ EXIT 


// AR3503 - Kresselack's Tomb
CHAIN
IF ~Global("QI#RiniyaKresselack","GLOBAL",1)~ THEN QI#RINJ TombLevel3.0
@39 /*~The air here is so... musty. It reeks of... of... ~*/
= @40 /*~I don't like it here, <CHARNAME>... ~*/
DO ~SetGlobal("QI#RiniyaKresselack","GLOBAL",2)~ EXIT 


// Lysan Dead
CHAIN
IF ~Global("QI#RiniyaLysanDead","GLOBAL",1)~ THEN QI#RINJ LysandDeadTalk1.0
@41 /*~I wish there was another way... I wish she could've seen the light of the sun instead of turning to the bitter cold.~*/
= @42 /*~While her... death may have helped some, I still can't shake this strange eerie feeling. My body feels colder, if anything.~*/
= @43 /*~Please, <CHARNAME>. Let's get out of here and back to Kuldahar.~*/
DO ~SetGlobal("QI#RiniyaLysanDead","GLOBAL",2)~ EXIT 


// AR4001 - Dragon's Eye
CHAIN
IF ~Global("QI#RiniyaDragonsEye","GLOBAL",1)~ THEN QI#RINJ DragonsEyeTalk1.0
@44 /*~This heat is much more inviting than the cold crytps or anything outside of Kuldahar really.~*/
= @45 /*~If only there were less dangers here, I think it would be a good place for us to rest a little bit.~*/
DO ~SetGlobal("QI#RiniyaDragonsEye","GLOBAL",2)~ EXIT 


// AR5500 - Severed Hand Entrance
CHAIN
IF ~Global("QI#RiniyaSeveredHand","GLOBAL",1)~ THEN QI#RINJ SeveredHandEntrance1.0
@46 /*~There's no snow here, but I'm still getting chills down my spine.~*/
END 
++ @47 /*~I feel it, too. Something isn't right here.~*/ + SeveredHandEntrance1.0.1
++ @48 /*~You're always cold, Rin.~*/ + SeveredHandEntrance1.0.2
++ @49 /*~The faster we do this, the faster we can get out of here.~*/ + SeveredHandEntrance1.0.3

CHAIN QI#RINJ SeveredHandEntrance1.0.1
@50 /*~I don't know whether I feel reassured that you feel the same way I do... ~*/
EXTERN QI#RINJ SeveredHandEntrance1.1

CHAIN QI#RINJ SeveredHandEntrance1.0.2
@51 /*~I know, but this feels different than feeling frost on your nose.~*/
EXTERN QI#RINJ SeveredHandEntrance1.1

CHAIN QI#RINJ SeveredHandEntrance1.0.3
@52 /*~Agreed. Let's get out of here as soon as possible, then.~*/
DO ~SetGlobal("QI#RiniyaSeveredHand","GLOBAL",2)~ EXIT 

CHAIN QI#RINJ SeveredHandEntrance1.1
@53 /*~Let's get over this quickly.~*/
DO ~SetGlobal("QI#RiniyaSeveredHand","GLOBAL",2)~ EXIT 


// Battle for Her Soul - Wyrm's Tooth: Something is Wrong
CHAIN
IF ~Global("QI#RiniyaSoulFight","GLOBAL",1)~ THEN QI#RINJ SoulBattle1.0
@54 /*~<CHARNAME>. Stop. Please. My head.~*/
= @55 /*~Something is wrong... something is very wrong... ~*/
DO ~SetGlobal("QI#RiniyaSoulFight","GLOBAL",2)~ EXIT 


// Battle for Her Soul - Riniya is Protected
CHAIN
IF ~Global("QI#RiniyaSoulFight","GLOBAL",6)~ THEN QI#RINJ SoulBattle2.0
@56 /*~You... you saved me.~*/
END 
++ @57 /*~I have your back, Rin.~*/ + SoulBattle2.1
++ @58 /*~Of course, I did. I couldn't let that evil have its way.~*/ + SoulBattle2.1
++ @59 /*~Why are you so surprised?~*/ + SoulBattle2.0.1
++ @60 /*~That is the first and last time I'm doing that too.~*/ + SoulBattle2.0.2
++ @586 /*~This is the thing that has been haunting you?~*/ + SoulBattle2.0.3

CHAIN QI#RINJ SoulBattle2.0.1
@61 /*~I... I didn't think anyone would... ~*/
EXTERN QI#RINJ SoulBattle2.1

CHAIN QI#RINJ SoulBattle2.0.2
@62 /*~I... I understand. I just didn't think anyone would... ~*/
EXTERN QI#RINJ SoulBattle2.1

CHAIN QI#RINJ SoulBattle2.0.3
@587 /*~Yes... this is the 'thing' that has been haunting me for the entirety of my life.~*/
= @588 /*~The 'thing' that almost took my life away from me all those years ago and attempted to take my life today.~*/
= @589 /*~But, you, wonderful you, saved me.~*/
EXTERN QI#RINJ SoulBattle2.0.3

CHAIN QI#RINJ SoulBattle2.1
@63 /*~I thought I was alone in this cold, cruel world.~*/
= @64 /*~But, there are good people like you. Truly good people.~*/
= @65 /*~Thank you so much, <CHARNAME>. Your presence really makes me feel at ease... to the point where my headaches have calmed themselves. Thank you for your kindness. Really.~*/
DO ~SetGlobal("QI#RiniyaSoulFight","GLOBAL",7) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT 


// Light Gives Gift
CHAIN
IF ~Global("QI#RiniyaLight","GLOBAL",3)~ THEN QI#RINJ SoulBattle3.0
@66 /*~I... I don't know what I did in my life to deserve this sight of light... this gift.~*/
= @67 /*~<CHARNAME>, I am truly in debt to you.~*/
= @68 /*~Let the light of the sun guide our path, and the warmth of its rays bolster our spirits!~*/
DO ~SetGlobal("QI#RiniyaLight","GLOBAL",4)~ EXIT 


// AR9100 - Lonelywood
CHAIN
IF ~Global("QI#RiniyaLonelywood","GLOBAL",2)~ THEN QI#RINJ Lonelywood1.0
@69 /*~Lonelywood seems so serene... it almost feels isolated from the rest of the world.~*/
= @70 /*~It's still very cold, though. Hopefully, those fishermen don't fall into those frigid waters.~*/
= @71 /*~If only I could find a place like that, but much, much warmer.~*/
END 
++ @72 /*~You need to go out and explore the world more. You'll find a place you can call home soon.~*/ + Lonelywood1.0.1
++ @73 /*~This town seems cozy, why not try it?~*/ + Lonelywood1.0.2
++ @74 /*~I understand what you mean.~*/ + Lonelywood1.0.3
++ @75 /*~I rather like this town. Perhaps I'll stay here for a while, until duty calls.~*/ + Lonelywood1.0.4
++ @76 /*~Come on, let's go. We have much to do.~*/ DO ~SetGlobal("QI#RiniyaLonelywood","GLOBAL",3)~ EXIT 

CHAIN QI#RINJ Lonelywood1.0.1
@77 /*~Maybe.~*/
EXTERN QI#RINJ Lonelywood1.1

CHAIN QI#RINJ Lonelywood1.0.2
@78 /*~No, it's much too cold.~*/
EXTERN QI#RINJ Lonelywood1.1

CHAIN QI#RINJ Lonelywood1.0.3
@79 /*~Maybe we can both aid each other in finding the perfect home for us.~*/
EXTERN QI#RINJ Lonelywood1.1

CHAIN QI#RINJ Lonelywood1.0.4
@80 /*~It's always a wonderful feeling when a city, town, village, forest, or any area in general really, gives you that warm, fuzzy feeling inside.~*/
EXTERN QI#RINJ Lonelywood1.1

CHAIN QI#RINJ Lonelywood1.1
@81/*~I would like to find a place I can truly call home.~*/
= @82 /*~I only wish it would be right on my doorstep instead of turning invisible whenever I look for it.~*/
DO ~SetGlobal("QI#RiniyaLonelywood","GLOBAL",3)~ EXIT 


/**************************************************************************************************
									Friendship Track
**************************************************************************************************/

// Friendship Talk 1: Ailment Explanation
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",2)~ THEN QI#RINJ FriendshipTalk1.0
@83 /*~I suppose I owe you an explanation for my... ailments.~*/
END
++ @84 /*~Yes, now that we are traveling companions, I would like to know what ails you.~*/ + FriendshipTalk1.1
++ @85 /*~Your business is your own. If you would like to share, you may, but I will not prod you for it.~*/ + FriendshipTalk1.1
++ @86 /*~You don't owe me anything, but go ahead.~*/ + FriendshipTalk1.1
++ @87 /*~I don't care for your ailments, as long as you can fight, that's all I care about. Fall back in line and shut up.~*/ DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk1.1
@88 /*~When I was a babe, I was born with paroxysmal coughs. They would make my small body reel uncontrollably, and there were times where I would cough up blood.~*/
= @89 /*~A priest was called to my mother's side to examine me and she was told her that I only had several hours to live. Maybe, if I was lucky, I would have a full day.~ */
= @90 /*~My mother was stricken with grief and coupled with the exhaustion and pain from birthing triplets, she no longer had the willpower to be a part of this world.~*/
END
++ @91 /*~Triplets?!~*/ + FriendshipTalk1.1.1
++ @92 /*~I am so sorry for your loss.~*/ + FriendshipTalk1.1.2
++ @93 /*~Boo hoo. And?~*/ + FriendshipTalk1.2

CHAIN QI#RINJ FriendshipTalk1.1.1
@94 /*~Yes, triplets. I have two older brothers, but that's besides the point.~*/
EXTERN QI#RINJ FriendshipTalk1.2

CHAIN QI#RINJ FriendshipTalk1.1.2
@95 /*~Thank you, but it happened a long time ago. I am only recalling the priest's words, I have no memory of this.~*/
EXTERN QI#RINJ FriendshipTalk1.2

CHAIN QI#RINJ FriendshipTalk1.2
@96 /*~I was told by the priest some time later in my life that on the day of my birth, my very soul was being fought for by demonic and diving beings.~*/
= @97 /*~I had stopped breathing for one whole minute, and during that minute, my hair turned black, then white, and then, black again.~*/
= @98 /*~It stayed black for many seconds, but suddenly, the white fought back and coraled the black to the crown of my head. And finally, there it stayed, and I took a breath of fresh air.~*/
= @99 /*~I was alive, but at what cost?~*/
END 
++ @100 /*~That's a fanciful tale.~*/ + FriendshipTalk1.2.1
++ @101 /*~Please, go on.~*/ + FriendshipTalk1.3
++ @102 /*~You still haven't explained your ailments.~*/ + FriendshipTalk1.3

CHAIN QI#RINJ FriendshipTalk1.2.1
@103 /*~It does sound like a bard's tale, doesn't it?~*/
= @104 /*~But, I have proof. I am the proof.~*/
EXTERN QI#RINJ FriendshipTalk1.3

CHAIN QI#RINJ FriendshipTalk1.3
@105 /*~As I grew older, I began to manifest powers. Without studying in libraries and memorizing scrolls and spells, I could cast spells with the flick of my wrist.~*/
= @106 /*~It was as if I knew how to use magic all my life, but this magic was different. It could cause great harm, but it could also heal others.~*/
= @107 /*~The cost of these powers is my fortitude. I have always been the frailest among my peers, but my magic was the most terrible... and the most beautiful.~*/
= @108 /*~My ailments are from my magic.~*/
END 
++ @109 /*~Be honest with me: would you give up your magic to be freed from your ailments?~*/ + FriendshipTalk1.3.1
++ @110 /*~That sounds like a great trade to me! Where do I sign up for that kind of magic?~*/ + FriendshipTalk1.3.2
++ @111 /*~That is a terrible trade. What use are you to anyone if a headache can kill you?~*/ + FriendshipTalk1.3.3
++ @112 /*~Thank you for sharing. I have no questions for you.~*/ + FriendshipTalk1.3.4

CHAIN QI#RINJ FriendshipTalk1.3.1
@113 /*~I would, yes.~ */
EXTERN QI#RINJ FriendshipTalk1.3.4

CHAIN QI#RINJ FriendshipTalk1.3.2
@114 /*~I would give you this power, if I could.~*/
EXTERN QI#RINJ FriendshipTalk1.3.4

CHAIN QI#RINJ FriendshipTalk1.3.3
@115 /*~I didn't wish for this 'trade' to happen, <CHARNAME>.~*/
EXTERN QI#RINJ FriendshipTalk1.3.4

CHAIN QI#RINJ FriendshipTalk1.3.4
@116 /*~You know, there is nothing I desire more in this world than being able to bask in the warmth of the sun and to find a place where I can call home.~*/
= @117 /*~I would give anything for this.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT 


// Friendship Talk 2: It's cold
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",4)~ THEN QI#RINJ FriendshipTalk2.0
@118 /*~It's... so cold.~*/
END
++ @119 /*~Here, take this blanket. It's not much, but it's better than nothing.~*/ + FriendshipTalk2.0.1
++ @120 /*~Tell me about it. I can't wait to go anywhere but here.~*/ + FriendshipTalk2.0.2
++ @121 /*~For someone who has poor health and prone to sicknesses, why did you choose to come to the coldest part of the world?~*/ + FriendshipTalk2.1
++ @122 /*~Suck it up. It's only going to get colder from here on out.~*/ + FriendshipTalk2.0.3

CHAIN QI#RINJ FriendshipTalk2.0.1
@123 /*~Oh, thank you for your kindness. It is very much appreciated.~*/
EXTERN QI#RINJ FriendshipTalk2.0.2

CHAIN QI#RINJ FriendshipTalk2.0.2
@124 /*~These chills are truly dreadful.~*/
= @125 /*~You might be wondering how or why I came to be here, especially since I share no love for the snow.~*/
EXTERN QI#RINJ FriendshipTalk2.1

CHAIN QI#RINJ FriendshipTalk2.0.3
@126 /*~I... I know. With every step I take, I contemplate why I left the warm fires of Kuldahar.~*/
EXTERN QI#RINJ FriendshipTalk2.1

CHAIN QI#RINJ FriendshipTalk2.1
@127 /*~I'll tell you one of these days why I chose to go to Icewind Dale, but right now, I'd like to know where home is for you.~*/
END 
++ @128 /*~I'm a native to Icewind Dale. This is my home.~*/ + FriendshipTalk2.1.1
++ @129 /*~I'm from a region that is a lot warmer than here.~*/ + FriendshipTalk2.1.2
++ @130 /*~Home is far away from here.~*/ + FriendshipTalk2.1.3
++ @131 /*~I have no true home. For as long as I can remember, I have been a nomad.~*/ + FriendshipTalk2.1.4
++ @132 /*~I would rather not talk about it.~*/ + FriendshipTalk2.1.5

CHAIN QI#RINJ FriendshipTalk2.1.1
@133 /*~That makes sense. You seem so natural in this climate. The cold doesn't seem to bother you.~*/
EXTERN QI#RINJ FriendshipTalk2.2

CHAIN QI#RINJ FriendshipTalk2.1.2
@134 /*~The climate here must have been a shock to you. I know it was for me.~*/
EXTERN QI#RINJ FriendshipTalk2.2

CHAIN QI#RINJ FriendshipTalk2.1.3
@135 /*~Oh. I hope you are able to return to your home soon.~*/
EXTERN QI#RINJ FriendshipTalk2.2

CHAIN QI#RINJ FriendshipTalk2.1.4
@136 /*~Oh. I suppose there is no need for a home, when the whole world is your oyster.~*/
EXTERN QI#RINJ FriendshipTalk2.2

CHAIN QI#RINJ FriendshipTalk2.1.5
@137 /*~That's alright. The topic of home is not an easy, I think.~*/
EXTERN QI#RINJ FriendshipTalk2.2

CHAIN QI#RINJ FriendshipTalk2.2
@138 /*~For me, I don't know where home is. I would like to find one.~*/
= @139 /*~All I know is that I was born in Kara-Tur, but I wasn't raised there. Even in the areas I have lived in, I would not consider them my home.~ */
= @140 /*~I think I would like to visit my birth place some day.~*/
= @141 /*~Maybe, that is where my home lies... ~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT 


// Friendship Talk 3: Not again...
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",6)~ THEN QI#RINJ FriendshipTalk3.0
@142 /*~<CHARNAME>... another moment, please... the throbbing in my head is coming back, and I feel like I need to vomit... ~*/
END
++ @143 /*~Yes, of course. As I've said before, please take the time you need.~*/ + FriendshipTalk3.1
++ @144 /*~Sure, go ahead. I'm not watching.~*/ + FriendshipTalk3.1
++ @145 /*~Not this again... ~*/ + FriendshipTalk3.0.1
++ @146 /*~Ew! Don't get me sick!~*/ + FriendshipTalk3.0.1
++ @147 /*~This better be the last time this happens!~*/ + FriendshipTalk3.0.1

CHAIN QI#RINJ FriendshipTalk3.0.1
@148 /*~This will only take me couple of minutes... ~*/
EXTERN QI#RINJ FriendshipTalk3.1

CHAIN QI#RINJ FriendshipTalk3.1
@149 /*~Th-Thank you. That was one of the worst migraines I've had in a long time. It was almost worse than that one time... ~*/
END
++ @150 /*~That one time...?~*/ + FriendshipTalk3.2

CHAIN QI#RINJ FriendshipTalk3.2
@151 /*~Oh, you don't really want to hear me ramble, do you?~*/
END 
++ @152 /*~Yes, I would like to know.~*/ + FriendshipTalk3.3
++ @153 /*~If you're willing to share.~*/ + FriendshipTalk3.3
++ @154 /*~You're right. I don't want to hear you ramble. Or, for that matter, I really don't want to hear you speak to me at all.~*/ + FriendshipTalk3.0x

CHAIN QI#RINJ FriendshipTalk3.0x
@155 /*~Oh, okay... I'll leave you alone from here on out.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk3.3
@156 /*~Oh, alright, then.~*/
= @157 /*~I was traveling near the outskirts of Luskan, where I witnessed bandits robbing a poor farmer. I only remember bits and pieces of the events that transpired, but I can vividly recall how I felt.~*/
= @158 /*~So much anger. So much abhorrence for those bandits. I... I had never felt anything like this before. This... this vengeance boiled inside me and next thing I knew, I had the most severe migraine I ever had.~*/
= @159 /*~I don't know where my words were coming from, but I recall addressing the bandits and the farmer with hateful words unlike anything I would've said before. I felt as if I was watching myself from the outside.~*/
= @160 /*~Next thing I knew, the world turned black.~*/
END 
++ @161 /*~What happened next?~*/ + FriendshipTalk3.4
++ @162 /*~This is getting good! Please, continue.~*/ + FriendshipTalk3.4
++ @163 /*~Time is of the essence right now. We've already wasted time waiting for your migraine to pass. Can you go any faster?~*/ + FriendshipTalk3.4

CHAIN QI#RINJ FriendshipTalk3.4
@164 /*~When the migraine subsided and I came to, they were all... dead. My handprint was on all of them, the farmer included. I was horrified. I killed them all.~*/
= @165 /*~And, that's why I'm here - in Icewind Dale. I didn't want something like that to happen again, I couldn't. I just want to be left in peace.~*/
= @166 /*~Then, I found the Great Oak, and it provided me with such comfort that I spent my days in a trance under its majestic branches.~*/
= @167 /*~But, as luck would have it, you came by and awoke me from my trance.~*/
= @168 /*~Maybe that wasn't luck, though. Maybe I should've spent my days under the tree far from the troubles of the world... ~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT 


// Friendship Talk 4: Did I scare you?
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",8)~ THEN QI#RINJ FriendshipTalk4.0
@169 /*~I... I didn't scare you, did I?~*/
= @170 /*~If I did and you want me to leave, I would understand. I would be afraid of me. I *am* afraid of me.~*/
END 
++ @589 /*~You do not frighten me. If anything, I am glad you shared your story with me.~*/ + FriendshipTalk4.1
++ @172 /*~If I was afraid of you, I would have let you go already.~*/ + FriendshipTalk4.1
++ @173 /*~I would rather keep my eyes on you than let you out of my sight.~*/ + FriendshipTalk4.0.1
++ @174 /*~I fear no one.~*/ + FriendshipTalk4.1
++ @175 /*~Ha! Me? Afraid of a frail elf maid like you? Never.~*/ + FriendshipTalk4.0.2

CHAIN QI#RINJ FriendshipTalk4.0.1
@176 /*~That makes sense. It is better to know what you're dealing with it when you're able to scrutinize it.~*/
EXTERN QI#RINJ FriendshipTalk4.1

CHAIN QI#RINJ FriendshipTalk4.0.2
@177 /*~I am quite frail, aren't I? That is good to hear, though. Not me being frail, but you not being afraid of me.~*/
EXTERN QI#RINJ FriendshipTalk4.1

CHAIN QI#RINJ FriendshipTalk4.1
@178 /*~I am glad you're not so easily frightened. You're much braver than me.~*/
= @179 /*~Your bravery is admirable. You're trudging into the unknown with shadows and yetis everywhere. If you were not at my side, I would have fled to the hills and never looked back.~*/
END
++ @180 /*~You're brave, too. Give yourself credit where it is due.~*/ + FriendshipTalk4.1.1
++ @181 /*~I'm honestly surprised you haven't fled already.~*/ + FriendshipTalk4.1.2
++ @182 /*~I do inspire the hearts of many during the battlefield. I am glad I could inspire yours.~*/ + FriendshipTalk4.1.3
++ @183 /*~I don't worry about the dangers ahead of me. The hunt for reward will always be greater than my fears.~*/ + FriendshipTalk4.1.4
++ @184 /*~Bravery has nothing to do with this. I do what I must, because if I don't, who will?~*/ + FriendshipTalk4.1.5

CHAIN QI#RINJ FriendshipTalk4.1.1
@185 /*~You're kind to say so, <CHARNAME>. Truly.~*/
= @186 /*~But, I am no heroine. I am not like you.~*/
EXTERN QI#RINJ FriendshipTalk4.2

CHAIN QI#RINJ FriendshipTalk4.1.2
@187 /*~I am surprised, too.~*/
EXTERN QI#RINJ FriendshipTalk4.2

CHAIN QI#RINJ FriendshipTalk4.1.3
@188 /*~You are inspirational on the battlefield. I cannot deny that.~*/
EXTERN QI#RINJ FriendshipTalk4.2

CHAIN QI#RINJ FriendshipTalk4.1.4
@189 /*~I don't think there is a great enough reward in the world that would give me the courage to fight alone through the hordes of monsters we've fought.~*/
EXTERN QI#RINJ FriendshipTalk4.2

CHAIN QI#RINJ FriendshipTalk4.1.5
@190 /*~You bring up a good point, but at the end of the day, it's not on you to carry the burdens of the world.~*/
EXTERN QI#RINJ FriendshipTalk4.2

CHAIN QI#RINJ FriendshipTalk4.2
@191 /*~Life is so scary, <CHARNAME>. It is so unexpected, and you can never predict what will happen next.~*/
= @192 /*~Some people will say that is what makes life thrilling: the unknown. But, I don't understand how that can be true.~*/
= @193 /*~I very much prefer to have a stable, predictable life. I know that may sound boring to others, but rushing into the unknown... that's not for me.~*/
= @194 /*~I say that now, but look at us - rushing into the unknown right at this very instance.~*/
= @195 /*~Sigh. What have I gotten myself into?~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT 


// Friendship Talk 5: Do you have any family?
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",10)~ THEN QI#RINJ FriendshipTalk5.0
@196 /*~Do you have any family, <CHARNAME>?~ */
END 
++ @197 /*~Once upon a time, I would've said yes, but now, I'm not so sure.~*/ + FriendshipTalk5.0.1
++ @198 /*~Of course, and I miss them dearly.~*/ + FriendshipTalk5.0.2
++ @199 /*~Don't we all? I mean, don't we all come from a family?~*/ + FriendshipTalk5.0.3
++ @200 /*~If you mean any blood relatives, then no.~*/ + FriendshipTalk5.0.1
++ @201 /*~Family is a topic I'm not willing to share with you.~*/ + FriendshipTalk5.0.4

CHAIN QI#RINJ FriendshipTalk5.0.1
@202 /*~Oh... whatever you're going through - whatever has happened between you and your... family - I hope it gets resolved soon.~*/
EXTERN QI#RINJ FriendshipTalk5.1

CHAIN QI#RINJ FriendshipTalk5.0.2
@203 /*~It warms my heart to hear you are close with your family. Although, I do hope you are able to visit them soon.~*/
EXTERN QI#RINJ FriendshipTalk5.1

CHAIN QI#RINJ FriendshipTalk5.0.3
@204 /*~Yes, I suppose you're right. We all come from somewhere.~*/
EXTERN QI#RINJ FriendshipTalk5.1

CHAIN QI#RINJ FriendshipTalk5.0.4
@205 /*~I understand family can be a sore subject for many people, and I will do my best to respect your wishes.~*/
= @206 /*~Although, I do hope within time you'll tell me about them as we travel together.~*/
END 
++ @207 /*~Did you hear what I said? I have no desire to share such personal matters of my life with you.~*/ + FriendshipTalk5.0x
++ @208 /*~Actually, I have had a change of heart. Yes, I do have a family, and I miss them a lot.~*/ + FriendshipTalk5.0.2
++ @209 /*~If you really must know, I think family shouldn't be restrained to solely blood relatives.~*/ + FriendshipTalk5.0.1
++ @210 /*~Are you really asking me this question? Don't we all have families? We all come from somewhere.~*/ + FriendshipTalk5.0.3

CHAIN QI#RINJ FriendshipTalk5.0x
@211 /*~I understand. I do. Really.~*/
= @212 /*~I'll leave you alone now.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT 

CHAIN QI#RINJ FriendshipTalk5.1
@213 /*~I believe family is the most precious gift to us in all the realms. Family is there in our best time and in our worst times.~*/
= @214 /*~I was... separated from my two older brothers when we were very young. They were always so much more charismatic than me. I recall hiding in a corner of one of the shabby rooms in a run-down orphange, while my brothers would go out into the world and entertain others for a paltry sum of money.~*/
= @215 /*~It was always enough to feed us, though. They were both such kind-hearted individuals; they would always give me the most food, as I was always the weaker one... the sickly one.~*/
END
++ @216 /*~What happened to your brothers?~*/ + FriendshipTalk5.2
++ @217 /*~It sounds like despite your misfortunes, you have wonderful brothers. A good family.~*/ + FriendshipTalk5.1.1
++ @218 /*~I'm not hear to listen to your sob story, Rin. There is a time and place for that, and that is not in my party.~*/ + FriendshipTalk5.1x

CHAIN QI#RINJ FriendshipTalk5.1x
@219 /*~Right... I understand. I'll be silent from now on.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk5.1.1
@220 /*~They are wonderful brothers. I am blessed to have had them in my life.~*/
EXTERN QI#RINJ FriendshipTalk5.2

CHAIN QI#RINJ FriendshipTalk5.2
@221 /*~My brothers were... adopted one day. I was asleep when it happened. I recall waking up and being told that they had new parents now.~*/
= @222 /*~The other children in the orphange made fun of me for it. They called me the unwanted one, and truthfully, I thought it was true.~*/
= @223 /*~I could no longer hide behind my brothers to protect me here anymore. I had to learn to get out of my shell and play the game, just like them.~*/
= @224 /*~Smile a little bit more. Laugh a bit more. Greet potential families as they searched for a child to add to their lives.~*/
END
++ @225 /*~I am sorry to hear that, Rin. I can't believe your brothers left you.~*/ + FriendshipTalk5.2.1
++ @226 /*~Did any of that work?~*/ + FriendshipTalk5.3
++ @227 /*~I don't know what to say to that, but I would like to hear more.~*/ + FriendshipTalk5.3
++ @228 /*~Pfft. Go cry me a river elsewhere.~*/ + FriendshipTalk5.3

CHAIN QI#RINJ FriendshipTalk5.2.1
@229 /*~They didn't leave me. I was told they had no choice in the matter. I suppose it's possible the owners of the orphange lied to me, but they are good people. I trust them.~*/
= @230 /*~I am glad they were adopted. I hold no ill will towards them. My only wish is that they are living wonderful lives with families of their own.~*/
EXTERN QI#RINJ FriendshipTalk5.3

CHAIN QI#RINJ FriendshipTalk5.3
@586 /*~It all worked in the end. Just a couple days after the adoption of my brothers, I, too, was adopted.~*/
= @231 /*~A pair of humans with children of their own took a liking to me, and I was able to have a family once again.~*/
= @232 /*~Thank you for letting me share my story with you, <CHARNAME>. I know we haven't known each other for too long, but this party is starting to resemble a family to me.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 6: All life is precious
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",12)~ THEN QI#RINJ FriendshipTalk6.0
@233 /*~The creatures and beings we kill... is there no other way? Can we not talk to them first?~*/
END 
++ @234 /*~There is no other way, Rin. They force our hands. We die or they die.~*/ + FriendshipTalk6.1
++ @235 /*~Sure, be my guest. I would pay many gold coins to see you walk up to a yeti and nicely ask it to let us pass through.~*/ + FriendshipTalk6.0.1
++ @236 /*~They don't care about us, Rin! And if they don't care about us, that means they don't care to talk to us!~*/ + FriendshipTalk6.1
++ @237 /*~You have asked a lot of ridiculous questions, but I think this one tops them all.~*/ + FriendshipTalk6.1

CHAIN QI#RINJ FriendshipTalk6.0.1
@238 /*~Oh, I don't think that's a good idea. I don't like being in the same vicinity as them... they're too big, too loud.~*/
EXTERN QI#RINJ FriendshipTalk6.1

CHAIN QI#RINJ FriendshipTalk6.1
@239 /*~But, there has to be another way - there has to be.~*/
= @240 /*~To the smallest bugs to the largest of creatures - all life on Toril is precious!~*/
END
++ @241 /*~All life may be precious, but if they don't respect your life, why should you respect theirs?~*/ + FriendshipTalk6.1.1
++ @242 /*~I wish there was another way, but this is a prey versus predator world. We need to be the predators.~*/ + FriendshipTalk6.1.1
++ @243 /*~So, you're telling me that you would go out of your way to save a cockroach, if you were risking your life or a life of another humanoid being?~*/ + FriendshipTalk6.1.2
++ @244 /*~Stop, just stop. You're spouting nonsense at this point, and I've had enough.~*/ + FriendshipTalk6.2

CHAIN QI#RINJ FriendshipTalk6.1.1
@245 /*~But, what if we're the ones not respecting them? What if we are forcing the mentality of predator versus prey?~*/
= @246 /*~We were on the yetis' land, we traversed the snow and entered the crypts where we slaughtered those carrion crawlers and those beetles.~*/
END 
++ @247 /*~Listen to yourself. Is this really what you think? If so, why are you here?~*/ + FriendshipTalk6.2
++ @248 /*~I understand what you're getting at, but we have no choice in this matter. Don't you understand?~*/ + FriendshipTalk6.2
++ @249 /*~Stop, just stop. You're spouting nonsense at this point, and I've had enough.~*/ + FriendshipTalk6.2

CHAIN QI#RINJ FriendshipTalk6.1.2
@250 /*~I'm not saying that one life is more than the other, but that we should respect all life, so we don't have to make that decision.~*/
= @251 /*~We haven't been respecting the denizens here. We stomp into their crypts and crunch through their snow with our heavy boots.~*/
= @252 /*~What if we are the ones causing the distress?~*/
END 
++ @253 /*~Listen to yourself. Is this really what you think? If so, why are you here?~*/ + FriendshipTalk6.2
++ @254 /*~I understand what you're getting at, but we have no choice in this matter. Don't you understand?~*/ + FriendshipTalk6.2
++ @255 /*~Stop, just stop. You're spouting nonsense at this point, and I've had enough.~*/ + FriendshipTalk6.2

CHAIN QI#RINJ FriendshipTalk6.2
@256 /*~No, no, no! You're not listening to me! You don't understand!~*/
= @257 /*~I-- ~*/
= @258 /*~Oh... my head... ~*/
= @259 /*~I... I am sorry for my outburst, <CHARNAME>. I don't know what came upon me. I felt my vision darkening and all I could feel was... was rage.~*/
END 
++ @260 /*~It's fine, Rin, but please learn to control your temper.~*/ + FriendshipTalk6.2.1
++ @261 /*~Apology accepted. Let's just forget this ever happened.~*/ + FriendshipTalk6.2.2
++ @262 /*~You have to control that. From what you've told about your past experiences with blackouts, we don't need one here.~*/ + FriendshipTalk6.2.1
++ @263 /*~You need to leave this party. Now.~*/ + FriendshipTalk6.2x

CHAIN QI#RINJ FriendshipTalk6.2x
@264 /*~You... you're probably right. I will go.~*/
= @265 /*~I will find a place far away from everybody. A place where I can be truly alone... ~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) LeaveParty() EscapeArea()~ EXIT 

CHAIN QI#RINJ FriendshipTalk6.2.1
@266 /*~I... I know. I will do my best to control my anger. I don't know why this is happening all of a sudden... ~*/
EXTERN QI#RINJ FriendshipTalk6.3

CHAIN QI#RINJ FriendshipTalk6.2.2
@267 /*~I want to forget that happened, but I can't, <CHARNAME>.~*/
= @268 /*~If I forget, then it might happen again. I need to learn to control it. I don't know why this is happening all of a sudden... ~*/
EXTERN QI#RINJ FriendshipTalk6.3

CHAIN QI#RINJ FriendshipTalk6.3
@269 /*~But, I will try to control it for not only my sake, but more importantly, for your sake as well.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 7: It keeps getting colder
CHAIN 
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",14)~ THEN QI#RINJ FriendshipTalk7.0
@270 /*~I feel the more we walk, the chillier it gets.~*/
END
++ @271 /*~I feel the same way.~*/ + FriendshipTalk7.1
++ @272 /*~You should consider buying warmer clothes, then.~*/ + FriendshipTalk7.0.1
++ @273 /*~Do you need to stop and rest?~*/ + FriendshipTalk7.0.2
++ @274 /*~No offense, Rin, but I didn't ask you to join this party just so you could whine about how cold it is here. It's Icewind Dale, what did you expect?~*/ + FriendshipTalk7.0x

CHAIN QI#RINJ FriendshipTalk7.0x
@275 /*~I'm only thinking aloud, <CHARNAME>, but I can understand where your perspective.~*/
= @276 /*~I will not bother you anymore with my musings.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk7.0.1
@277 /*~I don't think that will solve anything. At least, it won't solve the harsh chill I feel in my bones.~*/
EXTERN QI#RINJ FriendshipTalk7.1

CHAIN QI#RINJ FriendshipTalk7.0.2
@278 /*~No, I don't want us to stop and rest here, if it's not needed.~*/
= @279 /*~I'll be fine. Really.~*/
EXTERN QI#RINJ FriendshipTalk7.1

CHAIN QI#RINJ FriendshipTalk7.1
@280 /*~I used to think the world was a bright and beautiful place, you know.~*/
= @281 /*~To be fair, I still think so... but there are so many monsters right around the corner and so much more evil than I thought... ~*/
= @282 /*~How can I be ignorant to the evils in this world, <CHARNAME>?~*/
END 
++ @283 /*~You can't. You can only move forward with your life, despite that knowledge. Life will not and does not stop.~*/ + FriendshipTalk7.1.1
++ @284 /*~Honestly, I'm wondering that as well. How can I return to the life I once had?~*/ + FriendshipTalk7.2
++ @285 /*~Easy. Close your eyes and dream of wonderful things.~*/ + FriendshipTalk7.1.2
++ @286 /*~Evil? No, this is survival of the fittest. You either make it in this world or you don't.~*/ + FriendshipTalk7.1.3

CHAIN QI#RINJ FriendshipTalk7.1.1
@287 /*~I... I know.~*/
EXTERN QI#RINJ FriendshipTalk7.2

CHAIN QI#RINJ FriendshipTalk7.1.2
@288 /*~I... I do that already. When we camp, I close my eyes and reminisce of warm summers and hot springs.~*/
= @289 /*~But, those thoughts are short-lived... and I am immediately brought back into this cold, bitter world.~*/
EXTERN QI#RINJ FriendshipTalk7.2

CHAIN QI#RINJ FriendshipTalk7.1.3
@290 /*~But, we're beyond that thinking. We have civilizations, communities, and villages! We are all in this together. We have the capability of leaving no one behind... ~*/
EXTERN QI#RINJ FriendshipTalk7.2

CHAIN QI#RINJ FriendshipTalk7.2
@291 /*~I know it's wishful thinking, but... ~*/
= @292 /*~Sigh. There are no exceptions. I wish for a simpler time. A time where the strength of the Greak Oak was still intact and the snow would recede from it.~*/
= @293 /*~A time with no troubles.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 8: You must see the good in others. Otherwise, there is no point to this world.
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",16)~ THEN QI#RINJ FriendshipTalk8.0
@294 /*~I don't mean to sound so wistful and melancholic, <CHARNAME>.~*/
= @295 /*~There is something about being in these icy winds that makes my soul cry out in pain.~*/
= @296 /*~How can one have hope during these hopeless times?~*/
END 
++ @297 /*~You can't let those self-doubting thoughts get the better of you. They will be your downfall.~*/ + FriendshipTalk8.0.1
++ @298 /*~Everything is dreary and hopeless, isn't it?~*/ + FriendshipTalk8.0.2
++ @299 /*~It's easy to let those thoughts get to you, but you can't let that happen.~*/ + FriendshipTalk8.0.1
++ @300 /*~You must have hope. Hope is the only we can guarantee for ourselves at the very end of the day.~*/ + FriendshipTalk8.0.1
++ @301 /*~The only thing I have hope for is the day that you'll stop talking, but even that hope is dwindling.~*/ + FriendshipTalk8.0x

CHAIN QI#RINJ FriendshipTalk8.0x
@302 /*~I didn't know you felt that way. I wish you would've brought this to my attention sooner... ~*/
= @303 /*~I'll let this hope of yours come into fruition.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk8.0.1
@304 /*~You're right.~*/
= @305 /*~We can't lose hope, especially now.~*/
EXTERN QI#RINJ FriendshipTalk8.1

CHAIN QI#RINJ FriendshipTalk8.0.2
@306 /*~No, no... we can't think like that. We can't. These types of thoughts will lead to our downfall.~*/
= @307 /*~And there's so much more at stake here than us.~*/
EXTERN QI#RINJ FriendshipTalk8.1

CHAIN QI#RINJ FriendshipTalk8.1
@308 /*~It's hard to see the good in this world, <CHARNAME>, when all I can see for miles on end is shadow and snow... ~*/
= @309 /*~But, I need to keep telling myself that there is good in everybody. I have to believe that.~*/
END
++ @310 /*~That is a naive way of thinking. Evil is not capable of holding any good, that is why it is evil.~*/ + FriendshipTalk8.1.1
++ @311 /*~For what it's worth, Rin, I believe there is good within everyone.~*/ + FriendshipTalk8.1.2
++ @312 /*~The world is more than good and evil. There are many different shades in between.~*/ + FriendshipTalk8.1.3
++ @313 /*~Seeing the good in everyone is difficult but an admirable feat, if you can accomplish it.~*/ + FriendshipTalk8.1.4

CHAIN QI#RINJ FriendshipTalk8.1.1
@314 /*~It's not naivety, <CHARNAME>. It's hope.~*/
EXTERN QI#RINJ FriendshipTalk8.2

CHAIN QI#RINJ FriendshipTalk8.1.2
@315 /*~I am really glad to hear that. When one person has hope, then there is hope for us all.~*/
EXTERN QI#RINJ FriendshipTalk8.2

CHAIN QI#RINJ FriendshipTalk8.1.3
@316 /*~I understand that, but we can't deny the fact that there are angels and devils that exist on the planes.~*/
= @317 /*~I can only hope that the devils find some goodness in their heart one day.~*/
EXTERN QI#RINJ FriendshipTalk8.2

CHAIN QI#RINJ FriendshipTalk8.1.4
@318 /*~I think it's something we should all strive for - hope for everyone and every thing..~*/
EXTERN QI#RINJ FriendshipTalk8.2

CHAIN QI#RINJ FriendshipTalk8.2
@319 /*~We *must* see the good in others, <CHARNAME>.~*/
= @320 /*~Otherwise, what's the point in saving the world, if we are believe everyone harbors the worst intentions?~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 9: Have you ever loved before?
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",18)~ THEN QI#RINJ FriendshipTalk9.0
@321 /*~<CHARNAME>, have you ever found love in someone?~*/
END
++ @322 /*~What's with all these questions?~*/ + FriendshipTalk9.0.1
++ @323 /*~Yes, I have loved someone before.~*/ + FriendshipTalk9.0.2
++ @324 /*~I have grown close to someone, but it never went far enough.~*/ + FriendshipTalk9.0.3
++ @325 /*~There is someone special close to my heart now... ~*/ + FriendshipTalk9.0.4
++ @326 /*~No, I haven't found love before.~*/ + FriendshipTalk9.0.5

CHAIN QI#RINJ FriendshipTalk9.0.1
@327 /*~I'm only curious. There's no real reason to my questions.~*/
EXTERN QI#RINJ FriendshipTalk9.1

CHAIN QI#RINJ FriendshipTalk9.0.2
@328 /*~I hear it's a wonderful feeling. I hear it's a different type of warmth that radiates through your entire body.~*/
EXTERN QI#RINJ FriendshipTalk9.1

CHAIN QI#RINJ FriendshipTalk9.0.3
@329 /*~But, to know it was almost close to love is still a good feeling, I think.~*/
EXTERN QI#RINJ FriendshipTalk9.1

CHAIN QI#RINJ FriendshipTalk9.0.4
@330 /*~That's lovely. I am happy for you and this other person.~*/
EXTERN QI#RINJ FriendshipTalk9.1

CHAIN QI#RINJ FriendshipTalk9.0.5
@331 /*~That's alright. I am sure someone like you will find your special someone soon.~*/
EXTERN QI#RINJ FriendshipTalk9.1

CHAIN QI#RINJ FriendshipTalk9.1
@332 /*~I have never loved anybody.~*/
= @333 /*~But, I learned a long time ago that I didn't need anyone else's love.~*/
= @334 /*~Instead, I have turned my attentions to the light, as the morning light has given me the comfort I've always wanted in life. The Morning Lord is everything to me.~*/
END 
++ @335 /*~I didn't know you worshipped any deities.~*/ + FriendshipTalk9.1.1
++ @336 /*~Except for the obvious reasons, why do you follow Lathander?~*/ + FriendshipTalk9.2
++ @337 /*~Why would you follow any deity? They do nothing for us. Have you seen the shadows that have fallen in the vale?~*/ + FriendshipTalk9.1.2
++ @338 /*~I, too, follow Lathander's teachings. It's welcoming to know that you are also a follower of his.~*/ + FriendshipTalk9.1.3

CHAIN QI#RINJ FriendshipTalk9.1.1
@339 /*~I suppose I haven't been doing a good job of saying my morning prayers, then. I have skipped quite a few of them since we started journeying together.~*/
EXTERN QI#RINJ FriendshipTalk9.2

CHAIN QI#RINJ FriendshipTalk9.1.2
@340 /*~You cannot deny the gods and goddesses of the planes, <CHARNAME>! They have done much for us, and they protect us every day in ways we cannot see.~*/
EXTERN QI#RINJ FriendshipTalk9.2

CHAIN QI#RINJ FriendshipTalk9.1.3
@341 /*~Likewise. I knew I could sense a kindred, radiant energy from within you.~*/
EXTERN QI#RINJ FriendshipTalk9.2

CHAIN QI#RINJ FriendshipTalk9.2
@342 /*~In my heart, I feel that Lathander helped me fight for my soul that fateful day.~*/
= @343 /*~I owe everything to him, and the least I can do is spread his light to others in these dark times.~*/
END
++ @344 /*~If you believe Lathander fought for your soul, then who was the devil or demon that wanted your soul?~*/ + FriendshipTalk9.3

CHAIN QI#RINJ FriendshipTalk9.3
@345 /*~I... I don't know, <CHARNAME>.~*/
= @346 /*~I don't think I want to know, really.~*/
= @347 /*~We should probably move on. I think we talked long enough.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 10: Dream Script - Dreams
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",20)~ THEN QI#RINJ FriendshipTalk10.0
@348 /*~<CHARNAME>, I don't mean to bother you at this time, but I was wondering if you could stay up a little longer with me.~*/
END
++ @349 /*~Sure, is something bothering you, Rin?~*/ + FriendshipTalk10.1
++ @350 /*~Yeah, sure. I'm quite tired, though, so I won't be up too much longer.~*/ + FriendshipTalk10.1
++ @351 /*~Can it wait till later?~*/ + FriendshipTalk10.0.1
++ @352 /*~No, I'm tired. Good night.~*/ DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600) Rest()~ EXIT

CHAIN QI#RINJ FriendshipTalk10.0.1
@353 /*~I suppose it can, but I'd really like to talk to you now.~*/
END 
++ @354 /*~Alright, what's bothering you?~*/ + FriendshipTalk10.1
++ @355 /*~Yeah, sure. I'm quite tired, though, so I won't be up too much longer.~*/ + FriendshipTalk10.1
++ @356 /*~No, not right now, I'm tired. Good night.~*/ DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600) Rest()~ EXIT

CHAIN QI#RINJ FriendshipTalk10.1
@357 /*~I... I'm scared.~*/
= @358 /*~My dreams of late have been nothing but complete, endless darkness. I sense nothing, I hear nothing, and I see nothing. It's all black.~*/
= @359 /*~I'm worried, <CHARNAME>, even when I awake from my trances, the darkness lingers.~*/
END 
++ @360 /*~These are dark times. It's normal for you to dream of the dark.~*/ + FriendshipTalk10.2
++ @361 /*~Try being in my dreams. My dreams are actual nightmares, your dreams sound like you're knocked out from a hard day's travel.~*/ + FriendshipTalk10.2
++ @362 /*~Don't be worried. Your dreams cannot hurt you.~*/ + FriendshipTalk10.2
++ @363 /*~Really? This is what you wanted to talk about?~*/ + FriendshipTalk10.2

CHAIN QI#RINJ FriendshipTalk10.2
@364 /*~You don't understand. Elves don't dream like humans do. Our 'dreams' are recollections from our past.~*/
= @365 /*~My memories... they're fading, <CHARNAME>, especially the memories of the summer skies and the birds chirping in the spring time.~*/
= @366 /*~I feel like those memories are being replaced by something darker... something sinister... ~*/
= @367 /*~Sometimes I feel so... so hateful. It scares me.~*/
= @368 /*~It's almost as if the more I rest, the more I lose.~*/
END 
++ @369 /*~You are among friends. I will protect you from whatever darkness is coming.~*/ + FriendshipTalk10.3
++ @370 /*~You rest first tonight. I will sleep after I know you feel safe.~*/ + FriendshipTalk10.3
++ @371 /*~That's not my problem. Good night.~*/ DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600) Rest()~ EXIT

CHAIN QI#RINJ FriendshipTalk10.3
@372 /*~Thank you, <CHARNAME>. I appreciate you so much.~*/
= @373 /*~I think I will... meditate now. Knowing that you are near and watching over me makes me feel protected.~*/
= @374 /*~Thank you.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600) Rest()~ EXIT


// Friendship Talk 11: Days are longer
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",22)~ THEN QI#RINJ FriendshipTalk11.0
@375 /*~These days are so long, <CHARNAME>... and my migraines are coming and going more frequently.~*/
= @376 /*~I'm beginning to think there's no cure for them... ~*/
END
++ @377 /*~Don't lose hope, Rin, we will find something. I don't know when, where, or what it is, but we will find something.~*/ + FriendshipTalk11.0.1
++ @378 /*~It's hard to face the facts, but you might need to learn to live with your migraines for the rest of your life.~*/ + FriendshipTalk11.0.2
++ @379 /*~Don't say that. We haven't searched thoroughly for a cure.~*/ + FriendshipTalk11.0.3
++ @380 /*~You need to learn to grow a backbone.~*/ + FriendshipTalk11.0.4

CHAIN QI#RINJ FriendshipTalk11.0.1
@381 /*~I'm not losing hope, I am slowly easing into the idea that there is nothing for me.~*/
EXTERN QI#RINJ FriendshipTalk11.1

CHAIN QI#RINJ FriendshipTalk11.0.2
@382 /*~Yes, I'm slowly easing into that idea... ~*/
EXTERN QI#RINJ FriendshipTalk11.1

CHAIN QI#RINJ FriendshipTalk11.0.3
@383 /*~I don't think that's it. If anything, I am slowly easing into the idea that there is nothing for me.~*/
EXTERN QI#RINJ FriendshipTalk11.1

CHAIN QI#RINJ FriendshipTalk11.0.4
@384 /*~Growing a backbone doesn't have anything to do with this.~*/
= @385 /*~If anything, I am slowly easing into the idea that there is nothing for me.~*/
EXTERN QI#RINJ FriendshipTalk11.1

CHAIN QI#RINJ FriendshipTalk11.1
@386 /*~I wonder from time to time: if I find a cure for my migraines, will I lose my magic?~*/
= @387 /*~I've told you before that I wouldn't hesitate to trade my magic for simplicity in life, but the horrors I've seen... ~*/
= @388 /*~I think I need my magic to live.~*/
END
++ @389 /*~You don't know that. What if you could keep your magic and stop the migraines?~*/ + FriendshipTalk11.1.1
++ @390 /*~So, you want to keep your migraines, so you can hold onto your magic?~*/ + FriendshipTalk11.1.2
++ @391 /*~There are a lot of things that don't make sense, but I think this makes sense to me.~*/ + FriendshipTalk11.1.3

CHAIN QI#RINJ FriendshipTalk11.1.1
@392 /*~Something tells me that I'm right... ~*/
EXTERN QI#RINJ FriendshipTalk11.2

CHAIN QI#RINJ FriendshipTalk11.1.2
@393 /*~I know that sounds ridiculous, but how else could someone like me defend myself?~*/
EXTERN QI#RINJ FriendshipTalk11.2

CHAIN QI#RINJ FriendshipTalk11.1.3
@394 /*~Oh, I'm relieved to hear that from you. I don't know how else I could defend myself... ~*/
EXTERN QI#RINJ FriendshipTalk11.2

CHAIN QI#RINJ FriendshipTalk11.2
@395 /*~I have no great strength, amazing fortitude, nor am I a savant in anything... my body is frail. I am weak, <CHARNAME>.~*/
= @396 /*~I am nothing without my magic. I would be of no use to you.~*/
END 
++ @397 /*~Your friendship means more to me than your magic.~*/ + FriendshipTalk11.2.1
++ @398 /*~The most powerful thing is something that cannot be seen. It is one's heart.~*/ + FriendshipTalk11.2.2
++ @399 /*~You may not have the physical aptitude of a normal adventurer, but your heart is made of gold.~*/ + FriendshipTalk11.2.2
++ @400 /*~You're right. You would be useless without your magic.~*/ + FriendshipTalk11.2.3

CHAIN QI#RINJ FriendshipTalk11.2.1
@401 /*~You... you think of me as a friend?~*/
= @402 /*~My heart sings knowing you think so highly of me.~*/
EXTERN QI#RINJ FriendshipTalk11.3

CHAIN QI#RINJ FriendshipTalk11.2.2
@403 /*~Even my heart is weak, <CHARNAME>. I truly appreciate your words, and I understand them, but I'm not meant to be an adventurer like you.~*/
EXTERN QI#RINJ FriendshipTalk11.3

CHAIN QI#RINJ FriendshipTalk11.2.3
@404 /*~I know... Really. I do.~*/
EXTERN QI#RINJ FriendshipTalk11.3

CHAIN QI#RINJ FriendshipTalk11.3
@405 /*~I think of you as a good friend, <CHARNAME>. I care a lot for your well-being, and I worry that I may get in your way one day.~*/
END 
++ @406 /*~Like I said before, your friendship means a lot to me. I consider you as a good friend as well.~*/ + FriendshipTalk11.4
++ @407 /*~I think of you as more than a friend... ~*/ + FriendshipTalk11.4.1
++ @408 /*~You have a friend in me, Rin.~*/ + FriendshipTalk11.4
++ @409 /*~I don't know where you got that idea, but we are not friends.~*/ + FriendshipTalk11.4x

CHAIN QI#RINJ FriendshipTalk11.4x
@410 /*~Oh... it seems I'm more oblivious than I thought I was.~*/
= @411 /*~I suppose there's nothing more to say between us. Is there?~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk11.4.1
@412 /*~Oh... I didn't know that.~*/
= @413 /*~I'm flattered... to say the least, but I can't offer you more than friendship right now, <CHARNAME>. I'm sorry.~*/
= @414 /*~Perhaps... perhaps if our paths cross in the future, and I'm in a better state of mind, things could be different.~*/
= @415 /*~But, for now, anything more than us being friends would end up disastrously.~*/
END
++ @416 /*~I wish we had met under different circumstances, but I understand. Thank you for being honest with me. I am glad to remain friends with you.~*/ + FriendshipTalk11.4
++ @417 /*~That's not what I wanted to hear, but at least we can still be friends.~*/ + FriendshipTalk11.4
++ @418 /*~If we cannot be more than friends, then I have nothing more to say to you.~*/ + FriendshipTalk11.4.1x
++ @419 /*~I don't think I could see you as just a friend. So for that reason, I think we should stop talking to each other.~*/ + FriendshipTalk11.4.1x
++ @420 /*~You're a damn tease! All this time I thought you were leaving me hints, and now, you've made me look a fool. Get out of my sight!~*/ + FriendshipTalk11.4.1xx

CHAIN QI#RINJ FriendshipTalk11.4.1x
@421 /*~I... I am sorry to hear that.~*/
= @422 /*~If we cannot be friends, then please know that I will always wish you the best in all your endeavors.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk11.4.1xx
@423 /*~Please, <CHARNAME>! That was never my intention, I only ever wished to be your friend.~*/
= @424 /*~I have only ever seen you as such!~*/
= @425 /*~I-- ~*/
= @426 /*~I will go. I am sorry this turned out this way.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) LeaveParty() EscapeArea()~ EXIT 

CHAIN QI#RINJ FriendshipTalk11.4
@427 /*~It means the world to me that you and I are friends!~*/
= @428 /*~Do I dare say even good friends too?~*/
= @429 /*~It is good to know that whatever may come our way, we have each other to depend on. Just like a family.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 12: In the future
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",24)~ THEN QI#RINJ FriendshipTalk12.0
@430 /*~This might seem like a far off question, but do you ever dream of a place far away from this?~*/
= @431 /*~A place where you would want to stay for the remainder of your days?~*/
END 
++ @432 /*~I plan on traveling the world. There's so much to see, and I can't stay in one place for too long.~*/ + FriendshipTalk12.0.1
++ @433 /*~I would like to settle down some day, and I would like to find a place where I could call home.~*/ + FriendshipTalk12.0.2
++ @434 /*~I haven't thought about it too much.~*/ + FriendshipTalk12.0.3
++ @435 /*~We don't have time to dream about hypothetical futures. We need to live in the present.~*/ + FriendshipTalk12.0x

CHAIN QI#RINJ FriendshipTalk12.0x
@436 /*~I suppose you're right, but thinking about the future helps me overcome the present.~*/
= @437 /*~But, I'll keep those thoughts to myself.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT

CHAIN QI#RINJ FriendshipTalk12.0.1
@438 /*~You're a traveler at heart, I can see that.~*/
EXTERN QI#RINJ FriendshipTalk12.1

CHAIN QI#RINJ FriendshipTalk12.0.2
@439 /*~That sounds lovely. Truly.~*/
EXTERN QI#RINJ FriendshipTalk12.1

CHAIN QI#RINJ FriendshipTalk12.0.3
@440 /*~Really?~*/
= @441 /*~I didn't mean that to come out in such a surprise, my apologies. I thought we all had a goal in mind - a dream.~*/
EXTERN QI#RINJ FriendshipTalk12.1

CHAIN QI#RINJ FriendshipTalk12.1
@442 /*~I dream of the sounds of a rushing waterfall hitting the bottom of its rocks below - each droplet making a singular, whimsical sound as they repeatedly strike onto them.~*/
= @443 /*~There are deer nearby drinking the fresh, cool water, and their fawns dance around them. Even the bear and its cubs hold their truce with the deer in this solace.~*/
= @444 /*~Then, I imagine a great sun high above, overseeing all who drink by the waterfall. The rocks radiate from its warmth, and I am there - basking in the sun's glory.~*/
= @445 /*~The cold never burdens me again.~*/
END
++ @446 /*~That does sound quite nice.~*/ + FriendshipTalk12.2
++ @447 /*~That sounds boring. There are better things to do than to nap under the sun all day.~*/ + FriendshipTalk12.2
++ @448 /*~You sound like a druid. It's not too late to seek guidance from a druid grove.~*/ + FriendshipTalk12.2.1
++ @449 /*~I suppose that is a dream worth fighting for.~*/ + FriendshipTalk12.2

CHAIN QI#RINJ FriendshipTalk12.2.1
@450 /*~Maybe in another life I could be a druid.~*/
= @451 /*~I don't think my life now could withstand the all the elements a druid must face.~*/
= @452 /*~I also do not wish for any duties. I only wish to be alone surrounded only by nature... I suppose that does sound a bit like a druid's dream too.~*/
EXTERN QI#RINJ FriendshipTalk12.2

CHAIN QI#RINJ FriendshipTalk12.2
@453 /*~This... this is my dream.~*/
= @454 /*~I know it is not grandiose, but simplicity is all that I ask for.~*/
= @455 /*~But... it is my final destination. This is my dream.~*/
= @456 /*~No more headaches, no more creeping chills, no more people who wish ill intent on others... it would be a wonderful paradise, if only it could be true.~*/
= @457 /*~Perhaps... perhaps there is a place amongst the clouds...?~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 13: Dream Script - Falling
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",26)~ THEN QI#RINJ FriendshipTalk13.0
@458 /*~No... no... this isn't <CHARNAME>'s fate. It is not. It will not be.~*/
= @459 /*~<CHARNAME>!~*/
END 
++ @460 /*~Rin! I'm here! Everything is okay.~*/ + FriendshipTalk13.1
++ @461 /*~Having bad dreams again?~*/ + FriendshipTalk13.1
++ @462 /*~I was having the most pleasant dream until you startled me away. Is this all necessary?~*/ + FriendshipTalk13.1
++ @463 /*~(Ignore her and go back to sleep.)~*/ DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) Rest()~ EXIT 

CHAIN QI#RINJ FriendshipTalk13.1
@464 /*~<CHARNAME>! You... you're okay. I had a horrible nightmare... ~*/
= @465 /*~I felt my life slipping through my fingers, but then I heard you. You were... calling to me. I don't know, but that doesn't matter. All I know is that I needed to come back for you.~ [QI#RIN43]*/
END
++ @466 /*~Well, I'm here now, and I'm not going anywhere. Neither are you.~*/ + FriendshipTalk13.2
++ @467 /*~What are you going on about? I've been here this entire time.~*/ + FriendshipTalk13.2
++ @468 /*~It was only a nightmare. Go back to sleep.~*/ + FriendshipTalk13.2

CHAIN QI#RINJ FriendshipTalk13.2
@469 /*~I should... slow down.~*/
= @470 /*~We were standing at the precipice of the world, and there was a dark shadow calling out to me.~*/
= @471 /*~Instinctively, I reached out for it, and a terrible pain struck my entire body.~*/
= @472 /*~But, this sharp pain only lasted for a brief moment, and I felt my soul being lifted high up into the air. I was projected out of my body, and I could see my life force dwindling.~*/
= @473 /*~Then, I saw you reach out to me. At first, your lips moved but no words came out. A clap of thunder struck from a distance, and I could somehow hear again... and I could hear you calling out to me.~*/
= @474 /*~My astral self was sucked back into my physical body, and here we are now.~*/
= @475 /*~I... I think you saved me.~*/
END 
++ @476 /*~I don't know what your dream meant, but I'm glad you're here with me now.~*/ + FriendshipTalk13.3
++ @477 /*~Dreams are powerful. Perhaps this is a sign... or a warning.~*/ + FriendshipTalk13.2.1
++ @478 /*~It was only a dream; it probably doesn't mean anything. I wouldn't look too far into it.~*/ + FriendshipTalk13.2.1
+ ~Gender(Player1,MALE)~ + @479 /*~Even in dreams, it seems that I'm still saving the lives of others.~*/ + FriendshipTalk13.2.2m
+ ~Gender(Player1,FEMALE)~ + @480 /*~Even in dreams, it seems that I'm still saving the lives of others.~*/ + FriendshipTalk13.2.2f

CHAIN QI#RINJ FriendshipTalk13.2.1
@481 /*~Maybe... I don't know what to think of it.~*/
EXTERN QI#RINJ FriendshipTalk13.3

CHAIN QI#RINJ FriendshipTalk13.2.2m
@482 /*~I think maybe you were meant to be the hero of the story, <CHARNAME>.~*/
EXTERN QI#RINJ FriendshipTalk13.3

CHAIN QI#RINJ FriendshipTalk13.2.2f
@483 /*~I think maybe you were meant to be the heroine of the story, <CHARNAME>.~*/
EXTERN QI#RINJ FriendshipTalk13.3

CHAIN QI#RINJ FriendshipTalk13.3
@484 /*~At the end of it all, and whatever it may or may not have meant, I'm glad to be traveling with you, <CHARNAME>.~*/
= @485 /*~Thank you for being my ray of sunshine.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) Rest()~ EXIT 


// Friendship Talk 14: After Darkness
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",28)~ THEN QI#RINJ FriendshipTalk14.0
@486 /*~I know we've seen many dangers thus far, but something about that... that devil terrifies me to no end.~*/
= @487 /*~I don't know why he just... left.~*/
END 
++ @488 /*~The devil knew that he confronted us, he would be slain.~*/ + FriendshipTalk14.0.1
++ @489 /*~I'm a scary person, what can I say?~*/ + FriendshipTalk14.0.1
++ @490 /*~There's no need to be afraid anymore. The devil is no longer with us.~*/ + FriendshipTalk14.1
++ @491 /*~We're all scared of something, you just need to learn to get over it.~*/ + FriendshipTalk14.0.2
++ @492 /*~Not again with your yapping. Do you ever learn to stop talking?~*/ + FriendshipTalk14.0x

CHAIN QI#RINJ FriendshipTalk14.0x
@493 /*~I thought we were friends... I suppose I thought wrong.~*/
= @494 /*~Regardless, I am grateful for your protection. It means so much to me, but I will also respect your privacy.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk14.0.1
@495 /*~You are, or you can be, a very intimidating person, <CHARNAME>.~*/
EXTERN QI#RINJ FriendshipTalk14.1

CHAIN QI#RINJ FriendshipTalk14.0.2
@496 /*~I don't think my fears are something I can get over quickly, <CHARNAME>. I'm not you.~*/
EXTERN QI#RINJ FriendshipTalk14.1

CHAIN QI#RINJ FriendshipTalk14.1
@497/*~He's not going to go away, you know.~*/
= @498 /*~I think he'll come back... no, I know he will come back. He is smart. Smarter than most.~*/
= @499 /*~He is going to come when you are no longer there to protect me, I can feel it.~*/
= @500 /*~He is biding his time.~*/
END 
++ @501 /*~If he comes back for you, I will protect you.~*/ + FriendshipTalk14.1.1
++ @502 /*~You're being paranoid. You can't live in constant fear.~*/ + FriendshipTalk14.1.2
++ @503 /*~Then, you better learn how to protect yourself. Fast.~*/ + FriendshipTalk14.1.3

CHAIN QI#RINJ FriendshipTalk14.1.1
@504 /*~I appreciate you so much, <CHARNAME>, I really do.~*/
= @505 /*~But, I think this is something I must face myself.~*/
EXTERN QI#RINJ FriendshipTalk14.2

CHAIN QI#RINJ FriendshipTalk14.1.2
@506 /*~I... I know...~*/
= @507 /*~I also know that this is something I must face myself.~*/
EXTERN QI#RINJ FriendshipTalk14.2

CHAIN QI#RINJ FriendshipTalk14.1.3
@508 /*~I... I will try.~*/
= @509 /*~I know this is something I must face myself one day... ~*/
EXTERN QI#RINJ FriendshipTalk14.2

CHAIN QI#RINJ FriendshipTalk14.2
@510 /*~I don't know what this means for me, <CHARNAME>. But, for now, I am grateful my headaches have subsided for the time being.~*/
= @511 /*~I don't think there will be a resolution for me. I think I will always have to fight for my soul. I can't give up, though.~*/
= @512 /*~There is so much to live for in this world, and there are good people to fight for.~*/
= @513 /*~And after all the fighting is done, I will retreat into solitude... under the sunlight.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1) RealSetGlobalTimer("QI#RiniyaFriendshipTimer","GLOBAL",3600)~ EXIT


// Friendship Talk 15: After Darkness - Conclusion
CHAIN
IF ~Global("QI#RiniyaFriendshipTalk","GLOBAL",30)~ THEN QI#RINJ FriendshipTalk15.0
@514 /*~Can I have a word with you, <CHARNAME>?~*/
END
++ @515 /*~What's on your mind?~*/ + FriendshipTalk15.1
++ @516 /*~Sure, what do you need?~*/ + FriendshipTalk15.1
++ @517 /*~If you make it quick, there is a lot of things going on.~*/ + FriendshipTalk15.1
++ @518 /*~Not right now, I'm busy.~*/ + FriendshipTalk15.0.1

CHAIN QI#RINJ FriendshipTalk15.0.1
@519 /*~I know there are more pressing matters at hand, so I will try to be quick.~*/
EXTERN QI#RINJ FriendshipTalk15.1

CHAIN QI#RINJ FriendshipTalk15.1
@520 /*~Everything has been happening so fast. So many ominous events, so many dangers... just... so many new things.~*/
= @521 /*~At the end of the day, though, my life hasn't been the same after meeting you.~*/
= @522 /*~If anything, my world has brightened.~*/
= @523 /*~I thought life would be so dreary, and I was so worried about my headaches... ~*/
= @524 /*~Sigh. What I'm trying to say... ~*/
= @525 /*~I am so happy I had the chance to travel with you! It's wonderful... you're wonderful. And I hope you know that I'll always be there for you. The world is so strange, but if it only gets stranger from here, that's okay, because I know you'll be here with me.~ [QI#RIN45]*/
END 
++ @526 /*~Thank you for sharing your feelings and thoughts with me. I feel the same way.~*/ + FriendshipTalk15.2
++ @527 /*~That was a little more enthusiastic than I thought that would be. Regardless, you're welcome. You're not too bad yourself.~*/ + FriendshipTalk15.2
++ @528 /*~Sorry, but I can't say the feeling is mutual.~*/ + FriendshipTalk15.1x
++ @529 /*~Never say those words to me again. I don't want to be your constant companion and more importantly, I don't consider you a friend.~*/ + FriendshipTalk15.1x

CHAIN QI#RINJ FriendshipTalk15.1x
@530 /*~I didn't realize you felt that way about me... ~*/
= @531 /*~That... That's okay... ~*/
= @532 /*~I'll leave you alone. Really.~*/
DO ~SetGlobal("QI#RiniyaFriendshipActive","GLOBAL",1) IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT 

CHAIN QI#RINJ FriendshipTalk15.2
@533 /*~Your words mean the world to me.~*/
= @534 /*~I know that may sound like an exaggeration, but it really does.~*/
= @535 /*~I somehow feel lighter, happier... life is manageable. More than manageable. It is a good day to be alive and to remember the beauty in life.~*/
DO ~IncrementGlobal("QI#RiniyaFriendshipTalk","GLOBAL",1)~ EXIT


/**************************************************************************************************
									Player Initiated Dialogues
**************************************************************************************************/

CHAIN 
IF ~IsGabber(Player1)~ THEN QI#RINJ PID1.0
@536 /*~Is there something I can do?~ [QI#RIN20]*/
END 
+ ~RandomNum(3,1)~ + @537 /*~How are you doing, Rin?~*/ + PID.feelings1
+ ~RandomNum(3,2)~ + @537 /*~How are you doing, Rin?~*/ + PID.feelings2
+ ~RandomNum(3,3)~ + @537 /*~How are you doing, Rin?~*/ + PID.feelings3
+ ~RandomNum(2,1)~ + @538 /*~I appreciate you being here.~*/ + PID.appreciate1
+ ~RandomNum(2,2)~ + @538 /*~I appreciate you being here.~*/ + PID.appreciate2
+ ~RandomNum(3,1)~ + @539 /*~Tell me a fun fact about yourself.~*/ + PID.fact1
+ ~RandomNum(3,2)~ + @539 /*~Tell me a fun fact about yourself.~*/ + PID.fact2
+ ~RandomNum(3,3)~ + @539 /*~Tell me a fun fact about yourself.~*/ + PID.fact3
+ ~Global("QI#RiniyaProtected","GLOBAL",1)~ + @540 /*~How are you feeling after the encounter with the devil?~*/ + PID.devil
+ ~Global("QI#RiniyaLight","GLOBAL",4)~ + @541 /*~How are you feeling after the encounter with Iemial?~*/ + PID.iemial
+ ~RandomNum(2,1) Global("QI#RiniyaFriendshipTalk","GLOBAL",31)~ + @542 /*~You seem more at ease with yourself lately. Care to share your thoughts?~*/ + PID.change1
+ ~RandomNum(2,2) Global("QI#RiniyaFriendshipTalk","GLOBAL",31)~ + @542 /*~You seem more at ease with yourself lately. Care to share your thoughts?~*/ + PID.change2
+ ~RandomNum(2,1)~ + @543 /*~What were you doing before coming to Icewind Dale?~*/ + PID.before1
+ ~RandomNum(2,2)~ + @543 /*~What were you doing before coming to Icewind Dale?~*/ + PID.before2
+ ~RandomNum(2,1)~ + @544 /*~What do you dream of the most?~*/ + PID.dream1
+ ~RandomNum(2,2)~ + @544 /*~What do you dream of the most?~*/ + PID.dream2
+ ~RandomNum(2,1)~ + @545 /*~How do you normally deal with your headaches?~*/ + PID.headaches1
+ ~RandomNum(2,2)~ + @545 /*~How do you normally deal with your headaches?~*/ + PID.headaches2
+ ~RandomNum(2,1)~ + @546 /*~Do you ever think you'll find respite for yourself?~*/ + PID.respite1
+ ~RandomNum(2,2)~ + @546 /*~Do you ever think you'll find respite for yourself?~*/ + PID.respite2
++ @547 /*~No, there isn't. Let's keep going.~*/ EXIT 

CHAIN QI#RINJ PID.feelings1
@548 /*~I have had better days, but these days are bearable. Most of the time.~*/
= @549 /*~Thank you for asking.~*/
EXIT 

CHAIN QI#RINJ PID.feelings2
@550 /*~That's a good question, <CHARNAME>. I don't know.~*/
EXIT

CHAIN QI#RINJ PID.feelings3
@551 /*~I'm much happier whenever we are near a roaring fire. Let's put it like that.~*/
EXIT

CHAIN QI#RINJ PID.appreciate1
@552 /*~I appreciate being here with you as well.~*/
EXIT

CHAIN QI#RINJ PID.appreciate2
@553 /*~Really?~*/
= @554 /*~Sometimes, I think I am a burden to you. So, it makes my heart soar knowing that you think otherwise.~*/
EXIT 

CHAIN QI#RINJ PID.fact1
@555 /*~Oh, a fun fact about me? Let me think... ~*/
= @556 /*~When I was a small child, a rather large, orange cat used to chase me down the streets.~*/
= @557 /*~Finally, he caught up to me one day and left this scar on my shoulder.~*/
= @558 /*~That's a fun fact, right?~*/
EXIT

CHAIN QI#RINJ PID.fact2
@559 /*~I don't really think there is anything too fun about me, but... ~*/
= @560 /*~I love the sound of water. It soothes my heart and soul. Ohh, and the taste of fresh water. It's simply divine.~*/
EXIT

CHAIN QI#RINJ PID.fact3
@561 /*~I don't want an adventurer's life, and I envy those who are able to reside in their homes peacefully for the rest of their days.~*/
= @562 /*~But, I think you might have already known that about me.~*/
EXIT 

CHAIN QI#RINJ PID.devil
@563 /*~I'm terrified, <CHARNAME>.~*/
= @564 /*~At the same time, though, I have never felt so grateful to have you in my life.~*/
= @565 /*~I don't know why the devil suddenly appeared... I didn't even know that was possible.~*/
= @566 /*~I am scared for tomorrow, but I must accept this simple fact: each second of my life will always be a surprise that I need to be prepared for.~*/
EXIT 

CHAIN QI#RINJ PID.iemial
@567 /*~I feel so blessed. I feel so honored.~*/
= @568 /*~Seeing the good, the light, the purity... ~*/
= @569 /*~I can do it. I can continue fighting for my soul. I can win. I must.~*/
EXIT

CHAIN QI#RINJ PID.change1
@570 /*~You, <CHARNAME>, you.~*/
= @571 /*~You are my most treasured friend, and you have given me so much life and hope.~*/
= @572 /*~Your friendship has inspired me, and I appreciate you to no end.~*/
EXIT

CHAIN QI#RINJ PID.change2
@573 /*~I'm unsure if it's a change, but more so a revelation.~*/
= @574 /*~I live another day, thanks to you. Thanks to the kind hearts on this plane. I will remember that until the end of my days.~*/
EXIT 

CHAIN QI#RINJ PID.before1
@575 /*~I was trying to find a place where I could be left alone in peace, preferably in an area where the sun never stopped shining.~*/
EXIT

CHAIN QI#RINJ PID.before2
@576 /*~What was I doing before Icewind Dale?~*/
= @577 /*~I was... hiding. Hiding away from the world.~*/
EXIT

CHAIN QI#RINJ PID.dream1
@578 /*~I dream of a golden sun shining high above us. I dream of a smooth rock beside a waterfall.~*/
= @579 /*~The rays of the sun hit the rock, and there is no one but me to enjoy it all.~*/
EXIT

CHAIN QI#RINJ PID.dream2
@580 /*~An enchanted cloak that completely nullifies the cold.~*/
EXIT

CHAIN QI#RINJ PID.headaches1
@581 /*~I do nothing sometimes. I just have to bite my lip and push on through the day.~*/
EXIT 

CHAIN QI#RINJ PID.headaches2
@582 /*~If I can meditate before the full effects of the headaches take place, it usually lessens the aches.~*/
EXIT 

CHAIN QI#RINJ PID.respite1
@583 /*~I've had these headaches for as long as I've lived.~*/
= @584 /*~There are good days and there are bad days. So, yes, the good days are my respite.~*/
EXIT

CHAIN QI#RINJ PID.respite2
@585 /*~I very much wish for calm days, that's for sure.~*/
EXIT
