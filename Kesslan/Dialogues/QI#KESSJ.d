BEGIN QI#KESSJ 

/**************************************************************************************************
									Interjections
**************************************************************************************************/

I_C_T DCOW 0 QI#KESSDCOW
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@0 /*~You are a fine bovine. Thank you for your bountiful nourishments.~*/
== DCOW @1 /*~Moo.~*/
END 

I_C_T DDOLAN 2 QI#KESSDDOLAN
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@2 /*~This hunting of yours should be done respectfully.~*/
END 

I_C_T DHARPY 2 QI#KESSDHARPYROM
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID) Global("QI#KesslanRomanceActive","GLOBAL",2)~ THEN 
@3 /*~My arrows will fly before you can come close to <CHARNAME>.~*/
END 

I_C_T DHARPY 2 QI#KESSDHARPYNOROM
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID) !Global("QI#KesslanRomanceActive","GLOBAL",2)~ THEN 
@4 /*~My bow is at the ready, <CHARNAME>.~*/
END 

I_C_T DALBION 25 QI#KESSDALBION 
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@5 /*~Treachery! Ready yourselves!~*/
END

I_C_T DLIZARDK 5 QI#KESSDLIZARDK
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@6 /*~What would a snake queen want with the Gem? Nothing good, it would seem.~*/
= @7 /*~And as for these lizard folk, let nature run its course with them. It will be short. I am sure.~ */
END 

I_C_T DYXUN 21 QI#KESSDYXUN
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@8 /*~We must reclaim it, <CHARNAME>. No matter the cost.~*/
END 

I_C_T DPOMEND 7 QI#KESSDPOMEND
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@9 /*~Humans and their desire for greatness. They know no bounds.~*/
END 

/*
I_C_T DARUNDEL 82 QI#KESSDARUNDEL
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@10 ~I've heard of these creatures... a pity we could not have arrived sooner to change your destiny, Arundel.~
END 
*/

I_C_T DYXUN 16 QI#KESSDYXUN01
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@11 /*~There is nothing natural about this abomination. Kill it, <CHARNAME>, and take back the Gem!~*/
END 

I_C_T DYXUN 19 QI#KESSXYUXON02
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@12 /*~It spews poison into our ears. How can one convince evil of its own malicious intent? You cannot.~*/
END 

I_C_T DLARREL 18 QI#KESSDLARREL
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@13 /*~Hm. I don't think we have much time for tales, but it is good to hear of history.~*/
END


/**************************************************************************************************
									Romance Track
**************************************************************************************************/

// Romance Talk 1: Capable Fighter 
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",2)~ THEN QI#KESSJ QI#KessRomanceTalk1.0
@14 /*~You fight well, <CHARNAME>. Remarkably well.~*/
END
++ @15 /*~Thank you. I try to do my best.~*/ + QI#KessRomanceTalk1.1
++ @16 /*~You aren't so bad yourself.~*/ + QI#KessRomanceTalk1.1
++ @17 /*~You sound surprised.~*/ + QI#KessRomanceTalk1.1
++ @18 /*Your flattery will not work on me.*/ + QI#KessRomanceTalk1.0.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk1.0.1
@19 /*~Flattery? No.~*/
= @20 /*~I state what I see. Nothing more. Nothing less.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk1.1
@21 /*~I have trained for a century to hone my skills in archery.~*/
= @22 /*~Yet, you move with such ease.~*/
END
+ ~OR(2)
	Race(Player1, ELF)
	Race(Player1, GNOME)~ + @23 /*~You underestimate me. I, too, have trained for many decades.~*/ + QI#KessRomanceTalk1.2
++ @24 /*~I have not lived as long as you have, but I have trained hard.~*/ + QI#KessRomanceTalk1.2
++ @25 /*~I appreciate the acknowledgement of my prowess.~*/ + QI#KessRomanceTalk1.2
++ @26 /*~Thanks for noticing, but it's hardly worth mentioning.~*/ + QI#KessRomanceTalk1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk1.2
@27 /*~Hm.~*/
= @28 /*~Your talents are worth mentioning.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT


// Romance Talk 2: Yxunomei
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",4)~ THEN QI#KESSJ QI#KessRomanceTalk2.0
@29 /*~The demon's corpse is rotting away as we speak.~*/
= @30 /*~We did well, <CHARNAME>.~*/
END 
++ @31 /*~Good. Let the land erase it.~*/ + QI#KessRomanceTalk2.1
++ @32 /*~Better rot than rise again.~*/ + QI#KessRomanceTalk2.1
++ @33 /*~She deserves worse for the terror and destruction she has caused.~*/ + QI#KessRomanceTalk2.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk2.1
@34 /*~I agree.~*/
END 
++ @35 /*~You don't say very much, do you?~*/ + QI#KessRomanceTalk2.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk2.2
@36 /*~I listen more than I speak.~*/
= @37 /*~There is much to learn when one observes.~*/
= @38 /*~But that is neither here nor there.~*/
= @39 /*~Yxunomei is dead. This is a job well done.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 3: Homes
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",6)~ THEN QI#KESSJ QI#KessRomanceTalk3.0
@27 /*~Hm.~*/
END
++ @40 /*~What's on your mind, Kesslan?~*/ + QI#KessRomanceTalk3.1
++ @41 /*~Hm?~*/ + QI#KessRomanceTalk3.1
++ @42 /*~(Ignore him and continue on your way.)~*/ DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~ EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.1
@43 /*~I don't mind the cold or how bitter and ruthless it can be, but the cold in Icewind Dale seems unnatural.~*/
= @44 /*~Life will always find a way to flourish but only the resilient can survive in this weather.~*/
END
++ @45 /*~I suppose that means you're not a native to Icewind Dale?~*/ + QI#KessRomanceTalk3.2
++ @46 /*~What kind of weather were you hoping for in a place called *Ice*wind Dale?~*/ + QI#KessRomanceTalk3.1.1
++ @47 /*~It could be worse.~*/ + QI#KessRomanceTalk3.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.1.1
@48 /*~Hm, you're right.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.2
@49 /*~I'm not from one of the Ten Towns.~*/
= @50 /*~I have been a traveler for much of my life. I've made marks in the Forest of Lethyr, Tethyr, Cloakwood, and many more.~*/
= @51 /*~Some of those forests no longer exist.~*/
END
++ @52 /*~What happened to them?~*/ + QI#KessRomanceTalk3.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3
@53 /*~Human civilization.~*/
= @54 /*~They use the woods from the great trees to build their homes.~*/
= @55 /*~Yet, they do not understand that they destroy the homes of others while doing so.~*/
= @56 /*~Humans are destructive creatures.~*/
END 
+ ~Race(Player1, HUMAN)~ + @57 /*~Do you think I am destructive?~*/ + QI#KessRomanceTalk3.3.1
++ @58 /*~I understand your stance, but humans need homes, too.~*/ + QI#KessRomanceTalk3.4
++ @59 /*~Trees are meant to be used by folks.~*/ + QI#KessRomanceTalk3.3.3
++ @60 /*~You have an archaic way of thinking.~*/ + QI#KessRomanceTalk3.3.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3.1
@61 /*~Yes.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3.2
@62 /*~I disagree.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.4

CHAIN 
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3.3
@63 /*~*Used*. This crude word strips the forest of its meaning.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.4 
@64 /*~We all need shelter, but the manner of their making matters.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 4: Land is tired
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",8)~ THEN QI#KESSJ QI#KessRomanceTalk4.0
@65 /*~This land is tired.~*/
END 
++ @66 /*~What do you mean?~*/ + QI#KessRomanceTalk4.1
++ @67 /*~I feel it, too.~*/ + QI#KessRomanceTalk4.1
++ @68 /*~How can you tell?~*/ + QI#KessRomanceTalk4.1
++ @69 /*~I'm tired of your banters. I liked you more when you solely observed.~*/ + QI#KessRomanceTalk4.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.0x
@70 /*~Then, walk ahead.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.1
@71 /*~Winter has overstayed its welcome.~*/
= @72 /*~Predators wander where they should not.~*/
= @73 /*~Animals run leaner, and the roots run shallow.~*/
END
++ @74 /*~Perhaps you're unused to the bitter cold of Icewind Dale.~*/ + QI#KessRomanceTalk4.1.1
++ @75 /*~And what do you propose we do about this?~*/ + QI#KessRomanceTalk4.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.1.1
@76 /*~No.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk4.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.2
@77 /*~If this had been a normal event, I would have advised to let nature run its course.~*/
= @78 /*~But this is far from normal.~*/
= @79 /*~We must continue on with our quest.~*/
= @80 /*~This is our only path.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 5: Why are you here?
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",10)~ THEN QI#KESSJ QI#KessRomanceTalk5.0
@81 /*~Why are you here?~*/
END
++ @82 /*~Are you talking to me?~*/ + QI#KessRomanceTalk5.0.1
++ @83 /*~I wanted a grand adventure and so here I am.~*/ + QI#KessRomanceTalk5.1
++ @84 /*~Gold and glory. Why else?~*/ + QI#KessRomanceTalk5.1
++ @85 /*~I want to do some good in this world.~*/ + QI#KessRomanceTalk5.1
++ @86 /*~My reasons are my own.~*/ + QI#KessRomanceTalk5.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.0.1
@87 /*~Yes.~*/
END
++ @83 /*~I wanted a grand adventure and so here I am.~*/ + QI#KessRomanceTalk5.1
++ @84 /*~Gold and glory. Why else?~*/ + QI#KessRomanceTalk5.1
++ @85 /*~I want to do some good in this world.~*/ + QI#KessRomanceTalk5.1
++ @86 /*~My reasons are my own.~*/ + QI#KessRomanceTalk5.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1
@88 /*~I see.~*/
= @89 /*~What do you intend to do afterwards?~*/
END
+ ~Race(Player1, HUMAN)~ + @90 /*~I had not thought so far in the future.~*/ + QI#KessRomanceTalk5.1.1a
+ ~!Race(Player1, HUMAN)~ + @90 /*~I had not thought so far in the future.~*/ + QI#KessRomanceTalk5.1.1b
++ @91 /*~I will find another adventure.~*/ + QI#KessRomanceTalk5.1.2
++ @92 /*~I think I will buy my own plot of land and tend to a farm with livestock and crops.~*/ + QI#KessRomanceTalk5.1.3
++ @93 /*~I want to explore the world.~*/ + QI#KessRomanceTalk5.1.4
++ @94 /*~I like the idea of being a mercenary for hire.~*/ + QI#KessRomanceTalk5.1.5
++ @95 /*~I have had enough of the troubles of the world. I want to retire.~*/ + QI#KessRomanceTalk5.1.6
++ @96 /*~I don't know nor do I care.~*/ + QI#KessRomanceTalk5.1.7

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.1a
@97 /*~Hm. A typical human response.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.1b
@98 /*~Your life is long, and you have not thought of your future?~*/
= @99 /*~It seems you have been around humans for too long.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.2
@100 /*~I take it you like to live an 'exciting' life.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.3
@101 /*~A farmer?~*/
= @102 /*~That's an interesting choice.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.4
@103 /*~Ah.~*/
= @104 /*~I think it is good for folks to explore the world - to understand how civilization has wrought chaos and despair to nature.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.5
@27 /*~Hm.~*/
= @105 /*~You like to kill and be paid for it.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.6
@106 /*~A quiet life?~*/
= @107 /*~I can understand that.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.7
@108 /*~I have my opinions on this, but I will not meddle in your affairs.~*/
= @109 /*~Your reasons are your own.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2
@110 /*~I cannot predict the ending to this adventure.~*/
= @111 /*~I can only pray that we survive this.~*/
END
++ @112 /*~I hope so, too.~*/ + QI#KessRomanceTalk5.2.1
++ @113 /*~Have faith, Kesslan. We will make it through.~*/ + QI#KessRomanceTalk5.2.2
++ @114 /*~You haven't told me about your plans after this.~*/ + QI#KessRomanceTalk5.2.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2.1
@115 /*~We will hope together.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2.2
@116 /*~Your optimism is refreshing.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2.3
@117 /*~I am returning to tend to the Forest of Tethyr.~*/
= @118 /*~I am quite fond of the forest and the critters there.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.3
@119 /*~Enough talk.~*/
= @120 /*~The sooner we venture forward, the sooner we can return to the life we desire.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 6: Easy Traveling Companion
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",12)~ THEN QI#KESSJ QI#KessRomanceTalk6.0
@121 /*~You are an easy traveling companion, <CHARNAME>.~*/
= @122 /*~I did not think you would be able to keep up with me. I am surprised.~*/
END 
++ @123 /*~I am full of surprises.~*/ + QI#KessRomanceTalk6.0.1
++ @124 /*~Me? Keep up with you? It's the other way around. I'm surprised you could keep up with me.~*/ + QI#KessRomanceTalk6.0.2
++ @125 /*~Thank you for your words. You are a good traveling companion, too.~*/ + QI#KessRomanceTalk6.0.3
++ @126 /*~More observing and less talking please.~*/ + QI#KessRomanceTalk6.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0x
@127 /*~Done.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0.1
@128 /*~Indeed, you are.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0.2
@129 /*~Ha! An easy and funny traveling companion.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0.3
@130 /*~Hm. Thank you.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.1
@131 /*~<CHARNAME>.~*/
END
++ @132 /*~Yes, Kesslan?~*/ + QI#KessRomanceTalk6.2
++ @133 /*~What is it?~*/ + QI#KessRomanceTalk6.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.2
@134 /*~I am a man of few words.~*/
END
++ @135 /*~Tell me something I don't know.~*/ + QI#KessRomanceTalk6.3
++ @136 /*~Oh, really? I never would have guessed.~*/ + QI#KessRomanceTalk6.3
++ @137 /*~Yes, I know.~*/ + QI#KessRomanceTalk6.3
++ @138 /*~Sometimes, the few words you speak are plenty enough.~*/ + QI#KessRomanceTalk6.2.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.2.1
@139 /*~I agree.~*/
= @140 /*~It's nice to know we fundamentally understand each other.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.3
@141 /*~I like traveling alone.~*/
= @142 /*~I find it peaceful.~*/
= @143 /*~I believed traveling with you would be a burden, but it has been the opposite.~*/
= @144 /*~I enjoy your company.~*/
END 
++ @145 /*~I like being around you, too.~*/ + QI#KessRomanceTalk6.4
++ @146 /*~I'm glad to hear you find my company tolerable. You're not so bad yourself.~*/ + QI#KessRomanceTalk6.4
++ @147 /*~I don't want you to get the wrong idea about us. We are, first and foremost, traveling companions. That is all.~*/ + QI#KessRomanceTalk6.3x
++ @148 /*~The feeling is not mutual.~*/ + QI#KessRomanceTalk6.3x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.3x
@149 /*~Hm, I see, and I understand.~*/
= @150 /*~Let's head out.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.4
@151 /*~That is... that is good to know.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 7: Your past life
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",14)~ THEN QI#KESSJ QI#KessRomanceTalk7.0
@168 /*~I can only learn so much by observing you, <CHARNAME>.~*/
= @169 /*~The way you walk, your hand gestures, and your facial expressions tell me a story of your past.~*/
= @170 /*~Yet, I want you to tell me of your past instead.~*/
END 
++ @171 /*~What do you want to know?~*/ + QI#KessRomanceTalk7.1
++ @172 /*~I think you know enough about me based upon your observations. I don't think there is anything else I need to share with you.~*/ + QI#KessRomanceTalk7.0.1
++ @173 /*~I don't want to talk about my past.~*/ + QI#KessRomanceTalk7.0.2
++ @174 /*~This is too personal. We should remain solely traveling companions.~*/ + QI#KessRomanceTalk7.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0x
@127 /*~Done.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0.1
@76 /*~No.~*/
= @152 /*~I want to hear your past from your own lips.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk7.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0.2
@153 /*~Why?~*/
END
++ @154 /*~I don't want to relive my past.~*/ + QI#KessRomanceTalk7.0.2a
++ @155 /*~Fine. What do you want to know?~*/ + QI#KessRomanceTalk7.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0.2a
@156 /*~Hm. I see.~*/
= @157 /*~I do not wish to pain you so I will not press further.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk7.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.1
@158 /*~Everything.~*/
= @159 /*~I want to know everything about you.~*/
= @160 /*~I understand this request will take time, but I am willing to devote my time to learning more about you.~*/
= @161 /*~Will you tell me of yourself as we walk?~*/
END
++ @162 /*~I will tell you all you want to know.~*/ + QI#KessRomanceTalk7.2
++ @163 /*~I don't know.~*/ + QI#KessRomanceTalk7.1.1
++ @164 /*~I'm sorry, but I would like to keep my life to myself.~*/ + QI#KessRomanceTalk7.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.1.1
@165 /*~Then, I will do my best to ensure that you will feel comfortable in sharing your past life with me.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.2
@166 /*~Good.~*/
= @167 /*~Let's start now.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 8: My past life - pt.1
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",16)~ THEN QI#KESSJ QI#KessRomanceTalk8.0
@175 /*~Trudging through the endless snow is not where I imagined myself to be.~*/
END 
++ @176 /*~Where did you picture yourself to be?~*/ + QI#KessRomanceTalk8.1
++ @177 /*~I didn't think I would be here either.~*/ + QI#KessRomanceTalk8.0.1
++ @178 /*~Really? This is exactly where I pictured myself to be.~*/ + QI#KessRomanceTalk8.0.2
++ @179 /*~No offense, Kesslan, but I would like to continue in silence.~*/ + QI#KessRomanceTalk8.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.0x
@127 /*~Done.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.0.1
@180 /*~That makes two of us.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk8.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.0.2
@181 /*~That makes only one of us.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk8.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.1
@182 /*~As I mentioned to you before, I have only ever traveled between forests down south. That's where I thought I would be.~*/
= @183 /*~I have always been surrounded by the animals and the trees there. I have hunted alongside wolves and bears, and I have run from predators with the rabbits and the deer.~*/
= @184 /*~I stay away from the human civilization.~*/
END 
++ @185 /*~Why are you here, then?~*/ + QI#KessRomanceTalk8.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.2
@186 /*~To investigate the oddities in the north.~*/
= @187 /*~There were rumors of dark tidings in Kuldahar. Animals fleeing and the coldness spreading.~*/
END 
++ @188 /*~Go on.~*/ + QI#KessRomanceTalk8.3
++ @189 /*~We were able to recover the Heartstone Gem, though.~*/ + QI#KessRomanceTalk8.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.3
@190 /*~We were able to retrieve the Heartstone Gem, and I thought my investigation would end there.~*/
= @191 /*~But, as you already know, there is more to it.~*/
= @192 /*~I intend to see this to the end. When my task here is done, I will return to the southern forests - away from civilization once again.~*/
= @193 /*~I hope to never be within close contact with the 'civilized' people for many decades to come.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 9: My past life - pt.2
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",18)~ THEN QI#KESSJ QI#KessRomanceTalk9.0
@194 /*~I have not had a traveling companion.~*/
END
++ @195 /*~Am I not your traveling companion, Kesslan?~*/ + QI#KessRomanceTalk9.0.1
++ @196 /*~What do you mean by that?~*/ + QI#KessRomanceTalk9.1
++ @197 /*~Silence is golden. I thought you would know that, seeing as how you prefer the company of animals than people.~*/ + QI#KessRomanceTalk9.0.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.0.1
@198 /*~You are.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk9.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.0.2
@199 /*~You're right. I do prefer the company of animals. There is a silent, mutual understanding between bonds in the animal kingdom.~*/
= @200 /*~But silence doesn't work when bonding with people.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk9.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.1
@201 /*~The humans have called me a 'hermit'. This is true. I would have it no other way either.~*/
= @202 /*~My life has been quiet. I have lived a life of solitude. Days, months, and years... they are all the same to me.~*/
END 
++ @203 /*~Please continue.~*/ + QI#KessRomanceTalk9.2
++ @204 /*~Why are you telling me this?~*/ + QI#KessRomanceTalk9.2
++ @205 /*~Is there a point to what you're saying?~*/ + QI#KessRomanceTalk9.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.2
@206 /*~You are a curious individual.~*/
= IF ~CheckStatGT(Player1, 15, STR)~ THEN @207 /*~You have a bull's strength - raw, sure, and impossible to ignore.~ */
= IF ~CheckStatGT(Player1, 15, DEX)~ THEN @208 /*~You have a cat's grace - precise, agile, and always in control.~ */
= IF ~CheckStatGT(Player1, 15, CON)~ THEN @209 /*~You have a bear's endurance - steady, tireless, and hard to bring low.~*/
= IF ~CheckStatGT(Player1, 15, INT)~ THEN @210 /*~You have a fox's cunning - clever, quick-witted, and always two steps ahead.~ */
= IF ~CheckStatGT(Player1, 15, WIS)~ THEN @211 /*~You have an owl's wisdom - calm, patient, and deeper than it first appears.~ */
= IF ~CheckStatGT(Player1, 15, CHR)~ THEN @212 /*~You have an eagle's splendor - noble, compelling, and a force of personality.~ */
EXTERN QI#KESSJ QI#KessRomanceTalk9.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3
@213 /*~I cannot ignore this.~*/
= @214 /*~I would be a fool to.~*/
= @215 /*~Perhaps, when I return to the southern forests, I may not return alone.~*/
END 
++ @216 /*~I think I would like to visit the forests you call home.~*/ + QI#KessRomanceTalk9.4
++ @217 /*~I cannot make a promise to you that I will travel with you afterwards. I can only say that I would like to see where this goes.~*/ + QI#KessRomanceTalk9.3.1
++ @218 /*~Is this an invitation from you to be a more... permanent traveling companion of yours?~*/ + QI#KessRomanceTalk9.3.2
++ @219 /*~Sorry, Kesslan, but I think you have the wrong impression of me.~*/ + QI#KessRomanceTalk9.3x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3x
@220 /*~No, I do not have the wrong impression of you.~*/
= @221 /*~However, I do understand your words.~*/
= @222 /*~I will take the road home alone.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3.1
@223 /*~I am not expecting a promise, only hope.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk9.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3.2
@224 /*~Perhaps. We will see where the road takes us.~*/
END
++ @216 /*~I think I would like to visit the forests you call home.~*/ + QI#KessRomanceTalk9.4
++ @217 /*~I cannot make a promise to you that I will travel with you afterwards. I can only say that I would like to see where this goes.~*/ + QI#KessRomanceTalk9.3.1
++ @219 /*~Sorry, Kesslan, but I think you have the wrong impression of me.~*/ + QI#KessRomanceTalk9.3x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.4
@225 /*~This is enough for me. More than enough for me.~*/
= @226 /*~It will be strange sharing the road and the forests with two, but I think I welcome this.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",2)~
EXIT 


// Romance Talk 10: Scar
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",20)~ THEN QI#KESSJ QI#KessRomanceTalk10.0
@227 /*~Take a look at this scar here, <CHARNAME>.~*/
END 
++ @228 /*~It looks like it was once a nasty wound.~*/ + QI#KessRomanceTalk10.1
++ @229 /*~What is so important about that scar? You have many scars.~*/ + QI#KessRomanceTalk10.1
++ @230 /*~I've always wanted a scar like that one!~*/ + QI#KessRomanceTalk10.1
++ @231 /*~I don't feel comfortable being so close to you.~*/ + QI#KessRomanceTalk10.0.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.0.1
@232 /*~Your proximity is not needed.~*/
= @233 /*~I will speak of it to you instead.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk10.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.1
@234 /*~I was taming a great grizzly bear, and I miscalculated her movements.~*/
=@235 /* ~I vaguely remember limping towards a river bank and collecting the peat moss there.~*/
= @236 /*~I was lucky enough to survive this wound.~*/
= @237 /*~It reminds me of my luck.~*/
= @238 /* ~Even now, my luck continues to serve me.~*/
END 
++ @239 /*~How so?~*/ + QI#KessRomanceTalk10.2
++ @240 /*~I'm unsure if I would call yourself lucky in our current situation.~*/ + QI#KessRomanceTalk10.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.1.1
@241 /*~Call it what you will from your eyes.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk10.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.2
@242 /*~It has led me to finding you.~*/
END 
++ @243 /*~I am glad you feel this way. I am lucky that our paths have crossed.~*/ + QI#KessRomanceTalk10.3
++ @244 /*~I don't know how much luck has to do with this, but I am not complaining.~*/ + QI#KessRomanceTalk10.3
++ @245 /*~I think you have greatly miscalculated my intentions just as you have with that grizzly bear.~*/ + QI#KessRomanceTalk10.2x
++ @246 /*~Kesslan, I am not interested in you.~*/ + QI#KessRomanceTalk10.2x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.2x
@247 /*~I suppose I have miscalculated once again.~*/
= @248 /*~I have been fooled twice now, so the shame is on me.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.3
@249 /*~Our luck will be better together than separately.~*/
= @250 /*~And, to that end, I hope we can avoid near fatal scars like mine without luck.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 11: Humans Pt.1
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",22)~ THEN QI#KESSJ QI#KessRomanceTalk11.0
@391 /*~What do you think of humans, <CHARNAME>?~*/
END
+ ~Race(Player1,HUMAN)~ + @392 /*~You do realize you are speaking to one, yes?~*/ + QI#KessRomanceTalk11.0.1
++ @393 /*~I don't think much of them.~*/ + QI#KessRomanceTalk11.0.2
++ @394 /*~I don't think any more or any less of them compared to other humanoid races.~*/ + QI#KessRomanceTalk11.0.3
++ @395 /*~They are interesting folks. They live such short lives but do a great many things in those short years.~*/ + QI#KessRomanceTalk11.0.4
++ @396 /*~Humans are dirty, chaotic creatures. You can never guess what is going on in their nefarious minds.~*/ + QI#KessRomanceTalk11.0.5

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.1
@397 /*~I know.~*/
= @398 /*~That does not change my question to you.~*/
END 
++ @393 /*~I don't think much of them.~*/ + QI#KessRomanceTalk11.0.2
++ @394 /*~I don't think any more or any less of them compared to other humanoid races.~*/ + QI#KessRomanceTalk11.0.3
++ @399 /*~They are interesting folks. They live such short lives but do a great many things in their limited years.~*/ + QI#KessRomanceTalk11.0.4
++ @396 /*~Humans are dirty, chaotic creatures. You can never guess what is going on in their nefarious minds.~*/ + QI#KessRomanceTalk11.0.5

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.2
@400 /*~Good. They do not deserve more than a singular thought.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.3
@401 /*~The only other humanoid race that are worse than humans are half-orcs.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.4
@402 /*~I don't think humans are capable of any 'greatness'.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.5
@403 /*~Yes, they are dirty and chaotic. I could not agree more.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.1
@404 /*~Humans leave a wake of fire and destruction where'er they tread.~*/
= @405 /*~Leave it to the humans to destroy great, ancient beauty.~*/
END
+ ~Race(Player1,HUMAN)~ + @406 /*~Enough! You may be centuries old but you have learned nothing of us.~*/ + QI#KessRomanceTalk11.1a
++ @407 /*~Why do you hate them so much?~*/ + QI#KessRomanceTalk11.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.1a
@408 /*~What more is there to learn from humans?~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2
@409 /*~They kill animals for sport. They destroy homes, because they are careless with their firewood.~*/
= @410 /*~The land I once knew has been altered in such ways that I can no longer recognize it.~*/
END 
++ @411 /*~And what of me, Kesslan? When you speak of humanity with such contempt, do you include me?~*/ + QI#KessRomanceTalk11.2.4
++ @412 /*~Not all humans are like that. Do you think all elves are as kind to nature as you are?~*/ + QI#KessRomanceTalk11.2.1
++ @413 /*~I don't think you dislike humans. It sounds like you're afraid of change.~*/ + QI#KessRomanceTalk11.2.2
++ @414 /*~I understand and agree with your points.~*/ + QI#KessRomanceTalk11.2.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.1
@415 /*~More than humans do.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.2
@416 /*~I dislike change, and I dislike humans.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.3
@417 /*~Good. I am glad you see beyond what most people cannot.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.4
@418 /*~I have yet to decide.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.3
@419 /*~I tire of speaking of humans. Let us move on.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 12: Humans Pt. 2
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",24)~ THEN QI#KESSJ QI#KessRomanceTalk12.0
@420 /*~I am ready to speak more on humans.~*/
END
++ @421 /*~If you hate humans so much, why do you want to talk more about them?~*/ + QI#KessRomanceTalk12.0.1
++ @422 /*~Go ahead. Let's hear what you have to say.~*/ + QI#KessRomanceTalk12.1
++ @423 /*~I don't want to hear anymore of what you have to say, Kesslan.~*/ + QI#KessRomanceTalk12.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.0x
@424 /*~Fine.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.0.1
@425 /*~Because you need to understand that my dislike of them comes from past experiences and not from wanton hate.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk12.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.1
@426 /*~I was not always a wanderer.~*/
= @427 /*~I had a home. A place to call my own.~*/
= @428 /*~There was a great oak that sheltered me when I slept beneath it. Its branches were so thick that even the fiercest rains seldom reached me.~*/
= @429 /*~I had known that tree since I was a child.~*/
END
++ @430 /*~What happened to it?~*/ + QI#KessRomanceTalk12.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.2
@431 /*~Fire.~*/
= @432 /*~Two human lords disputed the land.~*/
= @433 /*~When one realized he could not claim it, he ensured the other would have nothing worth claiming.~*/
= @434 /*~Neither had ever set foot beneath my oak.~*/
END
++ @435 /*~I am sorry to hear that, Kesslan.~*/ + QI#KessRomanceTalk12.3
++ @436 /*~Ah, I see. Not all humans are as cold or as calculated as the ones you have described.~*/ + QI#KessRomanceTalk12.2.1
++ @437 /*~Such is the nature of war. I cannot fault them for it.~*/ + QI#KessRomanceTalk12.2x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.2x
@438 /*~Then you are as corrupted as they were.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.2.1
@439 /*~No?~*/
= @440 /*~Actions speak louder than words.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk12.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.3
@441 /*~Words will never revive what was lost to me that day.~*/
= @442 /*~Yet, I feel some semblance of relief sharing this with you.~*/
= @443 /*~Thank you, <CHARNAME>.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 13: Understanding
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",26)~ THEN QI#KESSJ QI#KessRomanceTalk13.0
@251 /*~<CHARNAME>. I need to make this clear for you.~*/
END 
++ @252 /*~What is it, Kesslan?~*/ + QI#KessRomanceTalk13.1
++ @253 /*~Is something bothering you?~*/ + QI#KessRomanceTalk13.1
++ @254 /*~I wasn't confused before, but now I am.~*/ + QI#KessRomanceTalk13.1
++ @255 /*~Not now. This is not a good time for chit chat.~*/ + QI#KessRomanceTalk13.0.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.0.1
@256 /*~You should know that I don't stand for idle 'chit chat' by now.~ */
EXTERN QI#KESSJ QI#KessRomanceTalk13.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.1
@257 /*~Banters are not my strong suit.~*/
END 
++ @258 /*~Tell me something I don't already know.~*/ + QI#KessRomanceTalk13.2
++ @259 /* ~Okay?~*/ + QI#KessRomanceTalk13.2
++ @260 /*~You're not that bad at bantering.~*/ + QI#KessRomanceTalk13.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.2
@261 /*~Empathy towards others is also not my strong suit.~*/
= @262 /*~I like peace. Quietness. I prefer this.~*/
= @263 /*~I go days, even weeks, without speaking to another being.~*/
END 
++ @188 /*~Go on.~*/ + QI#KessRomanceTalk13.3
++ @204 /*~Why are you telling me this?*/ + QI#KessRomanceTalk13.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3
@264 /*~I have always looked after myself.~*/
= @265 /*~The woods and its animals come first in my world.~*/
= @266 /*~You need to know and understand this about me, if you choose to be with me.~*/
END 
+ ~Race(Player1, HUMAN)~ + @267 /*~If I choose to be with you, I need to be the one that comes first in your world.~*/ + QI#KessRomanceTalk13.3.1a
+ ~!Race(Player1, HUMAN)~ + @267 /*~If I choose to be with you, I need to be the one that comes first in your world.~*/ + QI#KessRomanceTalk13.3.1b
++ @268 /*~I already knew this about you, and I accept it. I accept all of you.~*/ + QI#KessRomanceTalk13.4
++ @269 /*~This is too much for me. I'm sorry, Kesslan, but whatever we have cannot continue.~*/ + QI#KessRomanceTalk13.3.2a
++ @270 /*~You're too stuck in your ways. It seems you will never change, not even for me. I cannot choose you.~*/ + QI#KessRomanceTalk13.3.2b

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1a
@271 /*~You are a human. You will never understand my ways.~*/
= @272 /*~Your life is too short. The trees will live far longer than you will.~*/
= @273 /*~There is no point in putting you above all else, especially when your life will carry so much less meaning.~*/
END
++ @274 /*~If that is how you truly feel, then I must choose myself in this. I deserve more.~*/ + QI#KessRomanceTalk13.3.1ax
++ @275 /*~I understand, but please know that I am reluctant to accept these terms of yours.~*/ + QI#KessRomanceTalk13.3.1aa
++ @389 /*~I pity you, Kesslan, if that is truly how you see us humans.~ */ + QI#KessRomanceTalk13.3.1ax
++ @386 /*~After everything we've been through together, that's your verdict on humanity?~*/ + QI#KessRomanceTalk13.3.1ab
++ @387 /*~You have lived for centuries, Kesslan, and yet you have learned so little.~*/ + QI#KessRomanceTalk13.3.1axx

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1ab
@61 /*~Yes.~*/
END
++ @274 /*~If that is how you truly feel, then I must choose myself in this. I deserve more.~*/ + QI#KessRomanceTalk13.3.1ax
++ @275 /*~I understand, but please know that I am reluctant to accept these terms of yours.~*/ + QI#KessRomanceTalk13.3.1aa
++ @388 /*~Then live out your centuries in ignorance. I want no part of it.~*/ + QI#KessRomanceTalk13.3.1ax
++ @387 /*~You have lived for centuries, Kesslan, and yet you have learned so little.~*/ + QI#KessRomanceTalk13.3.1axx

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1axx
@390 /*~I have learned enough.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1ax
@276 /*~After all this, I should have stuck to my instincts on humans.~*/
= @277 /*~You are too selfish to understand and see life's greater purpose.~*/
= @278 /*~It is good that we do not continue this further. Solitude is the best path forward.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1aa
@279 /*~This is your choice not mine. If you cannot accept it later, then you are always free to leave.~*/
= @280 /*~I will not bind your short life to mine. I will hold no anger in my heart, if you choose a different path.~*/
= @281 /*~For now, I am content with what we have. I pray that I may change your reluctancy and that you will see the truth in the greater balance of life.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1b
@282 /*~You are not human.~*/
= @283 /*~You will live a long life. You may even live longer than the trees we will live in and under.~*/
= @284 /*~I can see there is value in placing you above all else. Together, we can better protect the woods for decades... for centuries.~*/
= @285 /*~I can learn this.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.2a
@286 /*~Then, it was good while it lasted.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.2b
@287 /*~Change is hard. Change occurs when I must, when it is a necessity.~*/
= @288 /*~You and me - we are not a necessity. So there is no need to change.~*/
= @289 /*~This was a good 'change' of pace while it lasted, but I now know there is no need for me to deviate from my norms.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.4
@290 /*~(His eyes do not leave yours as he brings your hand to his lips.)~*/
= @291 /*~Wolves do not choose lightly - but when they do, they remain.~*/
= @444 /*~When our business in the north is finished, there is somewhere I would like to take you.~*/
END
++ @445 /*~Where?~*/ + QI#KessRomanceTalk13.5
++ @446 /*~Somewhere in the Forest of Tethyr, perhaps?~*/ + QI#KessRomanceTalk13.5
++ @447 /*~Have you already made plans for us, Kesslan?~*/ + QI#KessRomanceTalk13.5

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5
@448 /*~Do you remember the oak I spoke of?~*/
= @449 /*~I had always preferred to remember it as it was. I did not wish to see what remained.~*/
= @450 /*~I think I would like to see it now.~*/
END
++ @451 /*~I would be honored to accompany you.~*/ + QI#KessRomanceTalk13.5.1
++ @452 /*~You would not need to face it alone, Kesslan.~*/ + QI#KessRomanceTalk13.5.2
++ @453 /*~Perhaps we could plant another oak there.~*/ + QI#KessRomanceTalk13.5.3
++ @454 /*~What if there is nothing left?~*/ + QI#KessRomanceTalk13.5.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.1
@455 /*~Good.~*/
= @456 /*~There is much of my home I would like you to see.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.2
@457 /*~I know.~*/
= @458 /*~It is a strange thing to know.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.3
@459 /*~Another oak?~*/
= @460 /*~It would take centuries for it to grow as tall and as strong as the one I knew.~*/
= @461 /*~I think I would enjoy watching it grow.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.4
@462 /*~Then there is room for something new to take root.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.6
@463 /*~For much of my life, I have wandered from forest to forest.~*/
= @464 /*~I have known many places of great beauty. I have called none of them home.~*/
= @465 /*~Perhaps it is time I did.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)~
EXIT 


/**************************************************************************************************
									Event Dialogues
**************************************************************************************************/

// Find his bow
CHAIN
IF ~Global("QI#KessBow","GLOBAL",1)~ THEN QI#KESSJ QI#KessBowTalk1.0
@381 /*~One of the lizard folk took my bow.~*/
= @382 /*~Last I saw, the lizard went deeper in Dragon's Eye. Let's make haste.~*/
= @383 /*~The sooner I have my bow, the better I'll be able to defend myself.~*/
DO ~SetGlobal("QI#KessBow","GLOBAL",2)~
EXIT

// Bow found
CHAIN
IF ~Global("QI#KessHasBow","GLOBAL",1)~ THEN QI#KESSJ QI#KessBowTalk2.0
@384 /*~Ah, it's my bow.~*/
= @385 /*~It's good to be reunited with you again, my friend.~*/
DO ~SetGlobal("QI#KessHasBow","GLOBAL",2)~
EXIT

// Lizard King - DLIZARDK
CHAIN
IF ~Global("QI#KessLizardKing","GLOBAL",1)~ THEN QI#KESSJ QI#KessLizardKingTalk1.0
@292 /*~King of lizards. King of nothing.~*/
= @293 /*~I thought this was where my quest would end but no.~*/
= @294 /*~It seems there is a greater threat I must address. Lead on, <CHARNAME>, I will follow.~*/
DO ~SetGlobal("QI#KessLizardKing","GLOBAL",2)~ 
EXIT 


// Killing Yxunomei - DYXUN 
CHAIN
IF ~Global("QI#KessYxunomei","GLOBAL",1)~ THEN QI#KESSJ QI#KessYxunomeiTalk1.0
@295 /*~The demon is dead. Good.~*/
= @296 /*~Let's take the Heartstone Gem and quickly make our way to Arundel.~*/
DO ~SetGlobal("QI#KessYxunomei","GLOBAL",2)~ 
EXIT 


// Arundel's Death - Taking the Heartstone Gem to him
CHAIN
IF ~Global("QI#KessArundelDeath","GLOBAL",1)~ THEN QI#KESSJ QI#KessArundelDeathTalk1.0
@297 /*~A great druid has fallen today.~*/
= @298 /*~Such heinous crimes will not go unpunished.~*/
= @299 /*~I will help you root out the evil in this, <CHARNAME>. Mark my words.~*/
DO ~SetGlobal("QI#KessArundelDeath","GLOBAL",2)~
EXIT


// Witnessing the Great Tree
CHAIN
IF ~Global("QI#KessTree","GLOBAL",1)~ THEN QI#KESSJ QI#KessTreeTalk1.0
@300 /*~Amazing. Truly amazing.~*/
= @301 /*~I have heard stories of the great tree, but to see it in person...~*/
= @302 /*~It is a once-in-a-lifetime experience.~*/
DO ~SetGlobal("QI#KessTree","GLOBAL",2)~
EXIT  


// In Romance -- Gravely Injured
CHAIN
IF ~Global("QI#KessInjury","GLOBAL",1)~ THEN QI#KESSJ QI#KessInjuredTalk1.0
@303 /*~You're injured.~*/
= @304 /*~Let me help you.~*/
END
++ @305 /*~(Show him your injuries.)~*/ + QI#KessInjuredTalk1.1
++ @306 /*~It's only a scratch. I'll be fine.~*/ + QI#KessInjuredTalk1.0.1
++ @307 /*~If you have any healing potions, then I'll be okay.~*/ + QI#KessInjuredTalk1.0.1
++ @308 /*~Don't touch me.~*/ + QI#KessInjuredTalk1.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.0x
@309 /*~Your stubbornness will be your downfall.~*/
= @310 /*~But it is something I admire about you.~*/
= @311 /*~Clean and disinfect the wound quickly. The last thing you need is an infection.~*/
DO ~SetGlobal("QI#KessInjury","GLOBAL",2)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.0.1
@312 /*~(He ignores your words and takes your injured arm in his calloused hands.)~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.1
@313 /*~(He takes your injured arm in his calloused hands.)~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.2
@314 /*~(He presses a clump of damp moss, dark with mud, against your wound.)~*/
= @315 /*~(The strange mixture gives you pause at first, but the aching soon eases.)~*/
END
++ @316 /*~What did you do?~*/ + QI#KessInjuredTalk1.2.1
++ @317 /*~Thank you. It feels better now.~*/ + QI#KessInjuredTalk1.3
++ @318 /*~You didn't need to do that.~*/ + QI#KessInjuredTalk1.2.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.2.1
@319 /*~It's a common healing technique.~*/
= @320 /*~I will teach it to you when we leave this snowy realm.~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.2.2
@321 /*~I know.~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.3
@322 /*~Your wound looks better already.~*/
= @323 /*~Our common enemy needs to be more careful with you next time, or I will hunt them to extinction.~*/
DO ~SetGlobal("QI#KessInjury","GLOBAL",2)~
EXIT 

// In Romance -- Gravely Injured
CHAIN
IF ~Global("QI#KesslanEasthavenTalk","GLOBAL",1)~ THEN QI#KESSJ QI#KessEasthavenTalk1.0
@369 /*~Life always comes full circle.~*/
= @370 /*~Are you ready for this cycle to end, <CHARNAME>?~*/
END
+ ~Global("QI#KesslanRomanceActive","GLOBAL",2)~ + @371 /*~Yes, and I await the new cycle of life with you.~*/ + QI#KessEasthavenTalk1.0a
++ @372 /*~Yes, I am ready for the end.~*/ + QI#KessEasthavenTalk1.0b
++ @373 /*~Yes, and I can hardly believe it.~*/ + QI#KessEasthavenTalk1.0b
++ @374 /*~No, but it is what it is. I hope I will find a new adventure soon.~*/ + QI#KessEasthavenTalk1.0c
++ @375 /*~I was hoping this would last a bit longer.~*/ + QI#KessEasthavenTalk1.0c

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.0a
@376 /*~As am I.~*/
EXTERN QI#KESSJ QI#KessEasthavenTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.0b
@377 /*~Good. We must remain the predators in this vicious end.~*/
EXTERN QI#KESSJ QI#KessEasthavenTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.0c
@378 /*~Ha! At least you will remain a vicious predator in the end.~*/
EXTERN QI#KESSJ QI#KessEasthavenTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.1
@379 /*~Come.~*/
= @380 /*~Let us end this.~*/
DO ~SetGlobal("QI#KesslanEasthavenTalk","GLOBAL",2)~
EXIT 


/**************************************************************************************************
									Player Initiated Dialogues
**************************************************************************************************/

CHAIN
IF ~IsGabber(Player1)
	!Global("QI#KesslanRomanceActive","GLOBAL",2)~ THEN QI#KESSJ QI#Kess.MainPID
@324 /*~(As you approach him, he turns the other way.)~*/
EXIT 

CHAIN
IF ~IsGabber(Player1)
	Global("QI#KesslanRomanceActive","GLOBAL",2)~ THEN QI#KESSJ QI#Kess.RomPID
@325 /*~(As you approach him, his gaze softens.)~*/
END 
+ ~RandomNum(3,1)~ + @326 /*~Tell me more about yourself.~*/ + QI#Kess.RomPID.Tell1
+ ~RandomNum(3,2)~ + @326 /*~Tell me more about yourself.~*/ + QI#Kess.RomPID.Tell2
+ ~RandomNum(3,3)~ + @326 /*~Tell me more about yourself.~*/ + QI#Kess.RomPID.Tell3
+ ~RandomNum(4,1)~ + @327 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think1
+ ~RandomNum(4,2)~ + @327 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think2
+ ~RandomNum(4,3)~ + @327 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think3
+ ~RandomNum(4,4)~ + @327 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think4
+ ~RandomNum(3,1)~ + @328 /*~(Embrace him.)~*/ + QI#Kess.RomPID.Hug1
+ ~RandomNum(3,2)~ + @328 /*~(Embrace him.)~*/ + QI#Kess.RomPID.Hug2
+ ~RandomNum(3,3)~ + @328 /*~(Embrace him.)~*/ + QI#Kess.RomPID.Hug3
+ ~RandomNum(3,1)~ + @329 /*~(Hold his hand.)~*/ + QI#Kess.RomPID.Hand1
+ ~RandomNum(3,2)~ + @329 /*~(Hold his hand.)~*/ + QI#Kess.RomPID.Hand2
+ ~RandomNum(3,3)~ + @329 /*~(Hold his hand.)~*/ + QI#Kess.RomPID.Hand3
+ ~RandomNum(3,1)~ + @330 /*~(Gingerly kiss his cheek.)~*/ + QI#Kess.RomPID.Cheek1
+ ~RandomNum(3,2)~ + @330 /*~(Gingerly kiss his cheek.)~*/ + QI#Kess.RomPID.Cheek2
+ ~RandomNum(3,3)~ + @330 /*~(Gingerly kiss his cheek.)~*/ + QI#Kess.RomPID.Cheek3
+ ~RandomNum(3,1)~ + @331 /*~(Kiss him fully on the lips.)~*/ + QI#Kess.RomPID.Kiss1
+ ~RandomNum(3,2)~ + @331 /*~(Kiss him fully on the lips.)~*/ + QI#Kess.RomPID.Kiss2
+ ~RandomNum(3,3)~ + @331 /*~(Kiss him fully on the lips.)~*/ + QI#Kess.RomPID.Kiss3
+ ~RandomNum(3,1)~ + @332 /*~It's awfully cold during the day, but it's colder at night.~*/ + QI#Kess.RomPID.Cold1
+ ~RandomNum(3,2)~ + @332 /*~It's awfully cold during the day, but it's colder at night.~*/ + QI#Kess.RomPID.Cold2
+ ~RandomNum(3,3)~ + @332 /*~It's awfully cold during the day, but it's colder at night.~*/ + QI#Kess.RomPID.Cold3
++ @333 /*~I think we need to end what we have.~*/ + QI#Kess.RomPID.End
++ @334 /*~Nevermind.~*/ EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Tell1
@335 /*~What is there to tell?~*/
= @336 /*~I have seen villages rise to cities and then cities to dust.~*/
= @337 /*~Time has no meaning to me.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Tell2
@338 /*~You will learn more about me as we travel.~*/
= @339 /*~Be patient.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Tell3
@340 /*~I am Kesslan.~*/
= @341 /*~A male wood elf.~*/
= @342 /*~What is the point to this?~*/
= @343 /*~You know more about me than any other living being.*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think1
@344 /*~I'm thinking about you.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think2
@345 /*~I wonder what is beneath all of the warm furs you are wearing.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think3
@346 /*~Home.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think4
@347 /*~Green lush forests.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hug1
@348 /*~If I didn't know any better, I would think this is your attempt at suffocating me.~*/
= @349 /*~It would have been a bad attempt.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hug2
@350 /*~(His shoulders drop as your arms reach around him.)~*/
= @351 /*~(You swear you hear a sigh of deep contentment from Kesslan.)~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hug3
@352 /*~Your scent is intoxicating.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hand1
@353 /*~(Instinctively, he dodges your hand.)~*/
= @354 /*~I'm sorry. I'm not used to this... affection.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hand2
@355 /*~(He brings your hand to his chest, and you can feel the gentle beating of his heart against the back of your hand.)~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hand3
@356 /*~This is... comforting.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cheek1
@357 /*~It feels as if the wings of a butterfly have fluttered nearby.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cheek2
@358 /*~Hm. I could get used to this.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cheek3
@359 /*~(His shoulders relax ever so slightly at the touch of your lips.)~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Kiss1
@360 /*~(He seems petrified as your lips move against his.)~*/
= @27 /*~Hm.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Kiss2
@361 /*~(He returns your kiss with surprising animalistic vigor.)~*/
= @362 /*~We should save this for another time.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Kiss3
@363 /*~I require more of you later.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cold1
@364 /*~The sooner we finish our business here, the sooner we can return to the south.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cold2
@365 /*~I will hold you closer tonight.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cold3
@366 /*~Then, we will need to find you more animal furs at night.~*/
= @367 /*~Actually, a good yeti pelt will do the trick.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.End
@368 /*~If that is what you wish, then I will not fight it.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT 