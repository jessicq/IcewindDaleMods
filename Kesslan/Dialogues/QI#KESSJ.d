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

I_C_T DNYM 7 QI#KESSDNYM
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN
@13 /*~I have walked the halls of the Severed Hand. The dead still stand guard there.~*/
= @14 /*~How much did you get for them, Nym?~*/
== DNYM @15 /*~Enough, honored customer. And the gold was the least of my profits.~*/
END

I_C_T DLARREL 18 QI#KESSDLARREL
== QI#KESS IF ~InParty("QI#KESS") InMyArea("QI#KESS") !StateCheck("QI#KESS",CD_STATE_NOTVALID)~ THEN 
@16 /*~Hm. I don't think we have much time for tales, but it is good to hear of history.~*/
END


/**************************************************************************************************
									Romance Track
**************************************************************************************************/

// Romance Talk 1: Capable Fighter 
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",2)~ THEN QI#KESSJ QI#KessRomanceTalk1.0
@17 /*~You fight well, <CHARNAME>. Remarkably well.~*/
END
++ @18 /*~Thank you. I try to do my best.~*/ + QI#KessRomanceTalk1.1
++ @19 /*~You aren't so bad yourself.~*/ + QI#KessRomanceTalk1.1
++ @20 /*~You sound surprised.~*/ + QI#KessRomanceTalk1.1
++ @21 /*~Your flattery will not work on me.~*/ + QI#KessRomanceTalk1.0.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk1.0.1
@22 /*~Flattery? No.~*/
= @23 /*~I state what I see. Nothing more. Nothing less.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk1.1
@24 /*~I have trained for a century to hone my skills in archery.~*/
= @25 /*~Yet, you move with such ease.~*/
END
+ ~OR(2)
	Race(Player1, ELF)
	Race(Player1, GNOME)~ + @26 /*~You underestimate me. I, too, have trained for many decades.~*/ + QI#KessRomanceTalk1.2
++ @27 /*~I have not lived as long as you have, but I have trained hard.~*/ + QI#KessRomanceTalk1.2
++ @28 /*~I appreciate the acknowledgement of my prowess.~*/ + QI#KessRomanceTalk1.2
++ @29 /*~Thanks for noticing, but it's hardly worth mentioning.~*/ + QI#KessRomanceTalk1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk1.2
@30 /*~Hm.~*/
= @31 /*~Your talents are worth mentioning.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT


// Romance Talk 2: Yxunomei
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",4)~ THEN QI#KESSJ QI#KessRomanceTalk2.0
@32 /*~The demon's corpse is rotting away as we speak.~*/
= @33 /*~We did well, <CHARNAME>.~*/
END 
++ @34 /*~Good. Let the land erase it.~*/ + QI#KessRomanceTalk2.1
++ @35 /*~Better rot than rise again.~*/ + QI#KessRomanceTalk2.1
++ @36 /*~She deserves worse for the terror and destruction she has caused.~*/ + QI#KessRomanceTalk2.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk2.1
@37 /*~I agree.~*/
END 
++ @38 /*~You don't say very much, do you?~*/ + QI#KessRomanceTalk2.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk2.2
@39 /*~I listen more than I speak.~*/
= @40 /*~There is much to learn when one observes.~*/
= @41 /*~But that is neither here nor there.~*/
= @42 /*~Yxunomei is dead. This is a job well done.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 3: Homes
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",6)~ THEN QI#KESSJ QI#KessRomanceTalk3.0
@30 /*~Hm.~*/
END
++ @43 /*~What's on your mind, Kesslan?~*/ + QI#KessRomanceTalk3.1
++ @44 /*~Hm?~*/ + QI#KessRomanceTalk3.1
++ @45 /*~(Ignore him and continue on your way.)~*/ DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~ EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.1
@46 /*~I don't mind the cold or how bitter and ruthless it can be, but the cold in Icewind Dale seems unnatural.~*/
= @47 /*~Life will always find a way to flourish but only the resilient can survive in this weather.~*/
END
++ @48 /*~I suppose that means you're not a native to Icewind Dale?~*/ + QI#KessRomanceTalk3.2
++ @49 /*~What kind of weather were you hoping for in a place called *Ice*wind Dale?~*/ + QI#KessRomanceTalk3.1.1
++ @50 /*~It could be worse.~*/ + QI#KessRomanceTalk3.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.1.1
@51 /*~Hm, you're right.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.2
@52 /*~I'm not from one of the Ten Towns.~*/
= @53 /*~I have been a traveler for much of my life. I've made marks in the Forest of Lethyr, Tethyr, Cloakwood, and many more.~*/
= @54 /*~Some of those forests no longer exist.~*/
END
++ @55 /*~What happened to them?~*/ + QI#KessRomanceTalk3.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3
@56 /*~Human civilization.~*/
= @57 /*~They use the woods from the great trees to build their homes.~*/
= @58 /*~Yet, they do not understand that they destroy the homes of others while doing so.~*/
= @59 /*~Humans are destructive creatures.~*/
END 
+ ~Race(Player1, HUMAN)~ + @60 /*~Do you think I am destructive?~*/ + QI#KessRomanceTalk3.3.1
++ @61 /*~I understand your stance, but humans need homes, too.~*/ + QI#KessRomanceTalk3.4
++ @62 /*~Trees are meant to be used by folks.~*/ + QI#KessRomanceTalk3.3.3
++ @63 /*~You have an archaic way of thinking.~*/ + QI#KessRomanceTalk3.3.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3.1
@64 /*~Yes.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3.2
@65 /*~I disagree.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.4

CHAIN 
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.3.3
@66 /*~*Used*. This crude word strips the forest of its meaning.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk3.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk3.4 
@67 /*~We all need shelter, but the manner of their making matters.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 4: Land is tired
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",8)~ THEN QI#KESSJ QI#KessRomanceTalk4.0
@68 /*~This land is tired.~*/
END 
++ @69 /*~What do you mean?~*/ + QI#KessRomanceTalk4.1
++ @70 /*~I feel it, too.~*/ + QI#KessRomanceTalk4.1
++ @71 /*~How can you tell?~*/ + QI#KessRomanceTalk4.1
++ @72 /*~I'm tired of your banters. I liked you more when you solely observed.~*/ + QI#KessRomanceTalk4.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.0x
@73 /*~Then, walk ahead.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.1
@74 /*~Winter has overstayed its welcome.~*/
= @75 /*~Predators wander where they should not.~*/
= @76 /*~Animals run leaner, and the roots run shallow.~*/
END
++ @77 /*~Perhaps you're unused to the bitter cold of Icewind Dale.~*/ + QI#KessRomanceTalk4.1.1
++ @78 /*~And what do you propose we do about this?~*/ + QI#KessRomanceTalk4.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.1.1
@79 /*~No.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk4.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk4.2
@80 /*~If this had been a normal event, I would have advised to let nature run its course.~*/
= @81 /*~But this is far from normal.~*/
= @82 /*~We must continue on with our quest.~*/
= @83 /*~This is our only path.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 5: Why are you here?
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",10)~ THEN QI#KESSJ QI#KessRomanceTalk5.0
@84 /*~Why are you here?~*/
END
++ @85 /*~Are you talking to me?~*/ + QI#KessRomanceTalk5.0.1
++ @86 /*~I wanted a grand adventure and so here I am.~*/ + QI#KessRomanceTalk5.1
++ @87 /*~Gold and glory. Why else?~*/ + QI#KessRomanceTalk5.1
++ @88 /*~I want to do some good in this world.~*/ + QI#KessRomanceTalk5.1
++ @89 /*~My reasons are my own.~*/ + QI#KessRomanceTalk5.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.0.1
@90 /*~Yes.~*/
END
++ @86 /*~I wanted a grand adventure and so here I am.~*/ + QI#KessRomanceTalk5.1
++ @87 /*~Gold and glory. Why else?~*/ + QI#KessRomanceTalk5.1
++ @88 /*~I want to do some good in this world.~*/ + QI#KessRomanceTalk5.1
++ @89 /*~My reasons are my own.~*/ + QI#KessRomanceTalk5.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1
@91 /*~I see.~*/
= @92 /*~What do you intend to do afterwards?~*/
END
+ ~Race(Player1, HUMAN)~ + @93 /*~I had not thought so far in the future.~*/ + QI#KessRomanceTalk5.1.1a
+ ~!Race(Player1, HUMAN)~ + @93 /*~I had not thought so far in the future.~*/ + QI#KessRomanceTalk5.1.1b
++ @94 /*~I will find another adventure.~*/ + QI#KessRomanceTalk5.1.2
++ @95 /*~I think I will buy my own plot of land and tend to a farm with livestock and crops.~*/ + QI#KessRomanceTalk5.1.3
++ @96 /*~I want to explore the world.~*/ + QI#KessRomanceTalk5.1.4
++ @97 /*~I like the idea of being a mercenary for hire.~*/ + QI#KessRomanceTalk5.1.5
++ @98 /*~I have had enough of the troubles of the world. I want to retire.~*/ + QI#KessRomanceTalk5.1.6
++ @99 /*~I don't know nor do I care.~*/ + QI#KessRomanceTalk5.1.7

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.1a
@100 /*~Hm. A typical human response.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.1b
@101 /*~Your life is long, and you have not thought of your future?~*/
= @102 /*~It seems you have been around humans for too long.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.2
@103 /*~I take it you like to live an 'exciting' life.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.3
@104 /*~A farmer?~*/
= @105 /*~That's an interesting choice.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.4
@106 /*~Ah.~*/
= @107 /*~I think it is good for folks to explore the world - to understand how civilization has wrought chaos and despair to nature.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.5
@30 /*~Hm.~*/
= @108 /*~You like to kill and be paid for it.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.6
@109 /*~A quiet life?~*/
= @110 /*~I can understand that.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.1.7
@111 /*~I have my opinions on this, but I will not meddle in your affairs.~*/
= @112 /*~Your reasons are your own.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2
@113 /*~I cannot predict the ending to this adventure.~*/
= @114 /*~I can only pray that we survive this.~*/
END
++ @115 /*~I hope so, too.~*/ + QI#KessRomanceTalk5.2.1
++ @116 /*~Have faith, Kesslan. We will make it through.~*/ + QI#KessRomanceTalk5.2.2
++ @117 /*~You haven't told me about your plans after this.~*/ + QI#KessRomanceTalk5.2.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2.1
@118 /*~We will hope together.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2.2
@119 /*~Your optimism is refreshing.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.2.3
@120 /*~I am returning to tend to the Forest of Tethyr.~*/
= @121 /*~I am quite fond of the forest and the critters there.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk5.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk5.3
@122 /*~Enough talk.~*/
= @123 /*~The sooner we venture forward, the sooner we can return to the life we desire.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 6: Easy Traveling Companion
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",12)~ THEN QI#KESSJ QI#KessRomanceTalk6.0
@124 /*~You are an easy traveling companion, <CHARNAME>.~*/
= @125 /*~I did not think you would be able to keep up with me. I am surprised.~*/
END 
++ @126 /*~I am full of surprises.~*/ + QI#KessRomanceTalk6.0.1
++ @127 /*~Me? Keep up with you? It's the other way around. I'm surprised you could keep up with me.~*/ + QI#KessRomanceTalk6.0.2
++ @128 /*~Thank you for your words. You are a good traveling companion, too.~*/ + QI#KessRomanceTalk6.0.3
++ @129 /*~More observing and less talking please.~*/ + QI#KessRomanceTalk6.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0x
@130 /*~Done.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0.1
@131 /*~Indeed, you are.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0.2
@132 /*~Ha! An easy and funny traveling companion.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.0.3
@133 /*~Hm. Thank you.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.1
@134 /*~<CHARNAME>.~*/
END
++ @135 /*~Yes, Kesslan?~*/ + QI#KessRomanceTalk6.2
++ @136 /*~What is it?~*/ + QI#KessRomanceTalk6.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.2
@137 /*~I am a man of few words.~*/
END
++ @138 /*~Tell me something I don't know.~*/ + QI#KessRomanceTalk6.3
++ @139 /*~Oh, really? I never would have guessed.~*/ + QI#KessRomanceTalk6.3
++ @140 /*~Yes, I know.~*/ + QI#KessRomanceTalk6.3
++ @141 /*~Sometimes, the few words you speak are plenty enough.~*/ + QI#KessRomanceTalk6.2.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.2.1
@142 /*~I agree.~*/
= @143 /*~It's nice to know we fundamentally understand each other.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk6.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.3
@144 /*~I like traveling alone.~*/
= @145 /*~I find it peaceful.~*/
= @146 /*~I believed traveling with you would be a burden, but it has been the opposite.~*/
= @147 /*~I enjoy your company.~*/
END 
++ @148 /*~I like being around you, too.~*/ + QI#KessRomanceTalk6.4
++ @149 /*~I'm glad to hear you find my company tolerable. You're not so bad yourself.~*/ + QI#KessRomanceTalk6.4
++ @150 /*~I don't want you to get the wrong idea about us. We are, first and foremost, traveling companions. That is all.~*/ + QI#KessRomanceTalk6.3x
++ @151 /*~The feeling is not mutual.~*/ + QI#KessRomanceTalk6.3x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.3x
@152 /*~Hm, I see, and I understand.~*/
= @153 /*~Let's head out.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk6.4
@154 /*~That is... that is good to know.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 7: Your past life
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",14)~ THEN QI#KESSJ QI#KessRomanceTalk7.0
@155 /*~I can only learn so much by observing you, <CHARNAME>.~*/
= @156 /*~The way you walk, your hand gestures, and your facial expressions tell me a story of your past.~*/
= @157 /*~Yet, I want you to tell me of your past instead.~*/
END 
++ @158 /*~What do you want to know?~*/ + QI#KessRomanceTalk7.1
++ @159 /*~I think you know enough about me based upon your observations. I don't think there is anything else I need to share with you.~*/ + QI#KessRomanceTalk7.0.1
++ @160 /*~I don't want to talk about my past.~*/ + QI#KessRomanceTalk7.0.2
++ @161 /*~This is too personal. We should remain solely traveling companions.~*/ + QI#KessRomanceTalk7.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0x
@130 /*~Done.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0.1
@79 /*~No.~*/
= @162 /*~I want to hear your past from your own lips.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk7.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0.2
@163 /*~Why?~*/
END
++ @164 /*~I don't want to relive my past.~*/ + QI#KessRomanceTalk7.0.2a
++ @165 /*~Fine. What do you want to know?~*/ + QI#KessRomanceTalk7.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.0.2a
@166 /*~Hm. I see.~*/
= @167 /*~I do not wish to pain you so I will not press further.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk7.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.1
@168 /*~Everything.~*/
= @169 /*~I want to know everything about you.~*/
= @170 /*~I understand this request will take time, but I am willing to devote my time to learning more about you.~*/
= @171 /*~Will you tell me of yourself as we walk?~*/
END
++ @172 /*~I will tell you all you want to know.~*/ + QI#KessRomanceTalk7.2
++ @173 /*~I don't know.~*/ + QI#KessRomanceTalk7.1.1
++ @174 /*~I'm sorry, but I would like to keep my life to myself.~*/ + QI#KessRomanceTalk7.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.1.1
@175 /*~Then, I will do my best to ensure that you will feel comfortable in sharing your past life with me.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk7.2
@176 /*~Good.~*/
= @177 /*~Let's start now.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 8: My past life - pt.1
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",16)~ THEN QI#KESSJ QI#KessRomanceTalk8.0
@178 /*~Trudging through the endless snow is not where I imagined myself to be.~*/
END 
++ @179 /*~Where did you picture yourself to be?~*/ + QI#KessRomanceTalk8.1
++ @180 /*~I didn't think I would be here either.~*/ + QI#KessRomanceTalk8.0.1
++ @181 /*~Really? This is exactly where I pictured myself to be.~*/ + QI#KessRomanceTalk8.0.2
++ @182 /*~No offense, Kesslan, but I would like to continue in silence.~*/ + QI#KessRomanceTalk8.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.0x
@130 /*~Done.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.0.1
@183 /*~That makes two of us.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk8.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.0.2
@184 /*~That makes only one of us.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk8.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.1
@185 /*~As I mentioned to you before, I have only ever traveled between forests down south. That's where I thought I would be.~*/
= @186 /*~I have always been surrounded by the animals and the trees there. I have hunted alongside wolves and bears, and I have run from predators with the rabbits and the deer.~*/
= @187 /*~I stay away from the human civilization.~*/
END 
++ @188 /*~Why are you here, then?~*/ + QI#KessRomanceTalk8.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.2
@189 /*~To investigate the oddities in the north.~*/
= @190 /*~There were rumors of dark tidings in Kuldahar. Animals fleeing and the coldness spreading.~*/
END 
++ @191 /*~Go on.~*/ + QI#KessRomanceTalk8.3
++ @192 /*~We were able to recover the Heartstone Gem, though.~*/ + QI#KessRomanceTalk8.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk8.3
@193 /*~We were able to retrieve the Heartstone Gem, and I thought my investigation would end there.~*/
= @194 /*~But, as you already know, there is more to it.~*/
= @195 /*~I intend to see this to the end. When my task here is done, I will return to the southern forests - away from civilization once again.~*/
= @196 /*~I hope to never be within close contact with the 'civilized' people for many decades to come.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 9: My past life - pt.2
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",18)~ THEN QI#KESSJ QI#KessRomanceTalk9.0
@197 /*~I have not had a traveling companion.~*/
END
++ @198 /*~Am I not your traveling companion, Kesslan?~*/ + QI#KessRomanceTalk9.0.1
++ @199 /*~What do you mean by that?~*/ + QI#KessRomanceTalk9.1
++ @200 /*~Silence is golden. I thought you would know that, seeing as how you prefer the company of animals than people.~*/ + QI#KessRomanceTalk9.0.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.0.1
@201 /*~You are.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk9.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.0.2
@202 /*~You're right. I do prefer the company of animals. There is a silent, mutual understanding between bonds in the animal kingdom.~*/
= @203 /*~But silence doesn't work when bonding with people.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk9.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.1
@204 /*~The humans have called me a 'hermit'. This is true. I would have it no other way either.~*/
= @205 /*~My life has been quiet. I have lived a life of solitude. Days, months, and years... they are all the same to me.~*/
END 
++ @206 /*~Please continue.~*/ + QI#KessRomanceTalk9.2
++ @207 /*~Why are you telling me this?~*/ + QI#KessRomanceTalk9.2
++ @208 /*~Is there a point to what you're saying?~*/ + QI#KessRomanceTalk9.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.2
@209 /*~You are a curious individual.~*/
= IF ~CheckStatGT(Player1, 15, STR)~ THEN @210 /*~You have a bull's strength - raw, sure, and impossible to ignore.~ */
= IF ~CheckStatGT(Player1, 15, DEX)~ THEN @211 /*~You have a cat's grace - precise, agile, and always in control.~ */
= IF ~CheckStatGT(Player1, 15, CON)~ THEN @212 /*~You have a bear's endurance - steady, tireless, and hard to bring low.~*/
= IF ~CheckStatGT(Player1, 15, INT)~ THEN @213 /*~You have a fox's cunning - clever, quick-witted, and always two steps ahead.~ */
= IF ~CheckStatGT(Player1, 15, WIS)~ THEN @214 /*~You have an owl's wisdom - calm, patient, and deeper than it first appears.~ */
= IF ~CheckStatGT(Player1, 15, CHR)~ THEN @215 /*~You have an eagle's splendor - noble, compelling, and a force of personality.~ */
EXTERN QI#KESSJ QI#KessRomanceTalk9.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3
@216 /*~I cannot ignore this.~*/
= @217 /*~I would be a fool to.~*/
= @218 /*~Perhaps, when I return to the southern forests, I may not return alone.~*/
END 
++ @219 /*~I think I would like to visit the forests you call home.~*/ + QI#KessRomanceTalk9.4
++ @220 /*~I cannot make a promise to you that I will travel with you afterwards. I can only say that I would like to see where this goes.~*/ + QI#KessRomanceTalk9.3.1
++ @221 /*~Is this an invitation from you to be a more... permanent traveling companion of yours?~*/ + QI#KessRomanceTalk9.3.2
++ @222 /*~Sorry, Kesslan, but I think you have the wrong impression of me.~*/ + QI#KessRomanceTalk9.3x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3x
@223 /*~No, I do not have the wrong impression of you.~*/
= @224 /*~However, I do understand your words.~*/
= @225 /*~I will take the road home alone.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3.1
@226 /*~I am not expecting a promise, only hope.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk9.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.3.2
@227 /*~Perhaps. We will see where the road takes us.~*/
END
++ @219 /*~I think I would like to visit the forests you call home.~*/ + QI#KessRomanceTalk9.4
++ @220 /*~I cannot make a promise to you that I will travel with you afterwards. I can only say that I would like to see where this goes.~*/ + QI#KessRomanceTalk9.3.1
++ @222 /*~Sorry, Kesslan, but I think you have the wrong impression of me.~*/ + QI#KessRomanceTalk9.3x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk9.4
@228 /*~This is enough for me. More than enough for me.~*/
= @229 /*~It will be strange sharing the road and the forests with two, but I think I welcome this.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",2)~
EXIT 


// Romance Talk 10: Scar
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",20)~ THEN QI#KESSJ QI#KessRomanceTalk10.0
@230 /*~Take a look at this scar here, <CHARNAME>.~*/
END 
++ @231 /*~It looks like it was once a nasty wound.~*/ + QI#KessRomanceTalk10.1
++ @232 /*~What is so important about that scar? You have many scars.~*/ + QI#KessRomanceTalk10.1
++ @233 /*~I've always wanted a scar like that one!~*/ + QI#KessRomanceTalk10.1
++ @234 /*~I don't feel comfortable being so close to you.~*/ + QI#KessRomanceTalk10.0.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.0.1
@235 /*~Your proximity is not needed.~*/
= @236 /*~I will speak of it to you instead.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk10.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.1
@237 /*~I was taming a great grizzly bear, and I miscalculated her movements.~*/
=@238 /* ~I vaguely remember limping towards a river bank and collecting the peat moss there.~*/
= @239 /*~I was lucky enough to survive this wound.~*/
= @240 /*~It reminds me of my luck.~*/
= @241 /* ~Even now, my luck continues to serve me.~*/
END 
++ @242 /*~How so?~*/ + QI#KessRomanceTalk10.2
++ @243 /*~I'm unsure if I would call yourself lucky in our current situation.~*/ + QI#KessRomanceTalk10.1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.1.1
@244 /*~Call it what you will from your eyes.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk10.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.2
@245 /*~It has led me to finding you.~*/
END 
++ @246 /*~I am glad you feel this way. I am lucky that our paths have crossed.~*/ + QI#KessRomanceTalk10.3
++ @247 /*~I don't know how much luck has to do with this, but I am not complaining.~*/ + QI#KessRomanceTalk10.3
++ @248 /*~I think you have greatly miscalculated my intentions just as you have with that grizzly bear.~*/ + QI#KessRomanceTalk10.2x
++ @249 /*~Kesslan, I am not interested in you.~*/ + QI#KessRomanceTalk10.2x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.2x
@250 /*~I suppose I have miscalculated once again.~*/
= @251 /*~I have been fooled twice now, so the shame is on me.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk10.3
@252 /*~Our luck will be better together than separately.~*/
= @253 /*~And, to that end, I hope we can avoid near fatal scars like mine without luck.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 11: Humans Pt.1
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",22)~ THEN QI#KESSJ QI#KessRomanceTalk11.0
@254 /*~What do you think of humans, <CHARNAME>?~*/
END
+ ~Race(Player1,HUMAN)~ + @255 /*~You do realize you are speaking to one, yes?~*/ + QI#KessRomanceTalk11.0.1
++ @256 /*~I don't think much of them.~*/ + QI#KessRomanceTalk11.0.2
++ @257 /*~I don't think any more or any less of them compared to other humanoid races.~*/ + QI#KessRomanceTalk11.0.3
++ @258 /*~They are interesting folks. They live such short lives but do a great many things in those short years.~*/ + QI#KessRomanceTalk11.0.4
++ @259 /*~Humans are dirty, chaotic creatures. You can never guess what is going on in their nefarious minds.~*/ + QI#KessRomanceTalk11.0.5

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.1
@260 /*~I know.~*/
= @261 /*~That does not change my question to you.~*/
END 
++ @256 /*~I don't think much of them.~*/ + QI#KessRomanceTalk11.0.2
++ @257 /*~I don't think any more or any less of them compared to other humanoid races.~*/ + QI#KessRomanceTalk11.0.3
++ @262 /*~They are interesting folks. They live such short lives but do a great many things in their limited years.~*/ + QI#KessRomanceTalk11.0.4
++ @259 /*~Humans are dirty, chaotic creatures. You can never guess what is going on in their nefarious minds.~*/ + QI#KessRomanceTalk11.0.5

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.2
@263 /*~Good. They do not deserve more than a singular thought.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.3
@264 /*~The only other humanoid race that are worse than humans are half-orcs.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.4
@265 /*~I don't think humans are capable of any 'greatness'.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.0.5
@266 /*~Yes, they are dirty and chaotic. I could not agree more.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.1
@267 /*~Humans leave a wake of fire and destruction where'er they tread.~*/
= @268 /*~Leave it to the humans to destroy great, ancient beauty.~*/
END
+ ~Race(Player1,HUMAN)~ + @269 /*~Enough! You may be centuries old but you have learned nothing of us.~*/ + QI#KessRomanceTalk11.1a
++ @270 /*~Why do you hate them so much?~*/ + QI#KessRomanceTalk11.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.1a
@271 /*~What more is there to learn from humans?~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2
@272 /*~They kill animals for sport. They destroy homes, because they are careless with their firewood.~*/
= @273 /*~The land I once knew has been altered in such ways that I can no longer recognize it.~*/
END 
++ @274 /*~And what of me, Kesslan? When you speak of humanity with such contempt, do you include me?~*/ + QI#KessRomanceTalk11.2.4
++ @275 /*~Not all humans are like that. Do you think all elves are as kind to nature as you are?~*/ + QI#KessRomanceTalk11.2.1
++ @276 /*~I don't think you dislike humans. It sounds like you're afraid of change.~*/ + QI#KessRomanceTalk11.2.2
++ @277 /*~I understand and agree with your points.~*/ + QI#KessRomanceTalk11.2.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.1
@278 /*~More than humans do.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.2
@279 /*~I dislike change, and I dislike humans.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.3
@280 /*~Good. I am glad you see beyond what most people cannot.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.2.4
@281 /*~I have yet to decide.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk11.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk11.3
@282 /*~I tire of speaking of humans. Let us move on.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 12: Humans Pt. 2
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",24)~ THEN QI#KESSJ QI#KessRomanceTalk12.0
@283 /*~I am ready to speak more on humans.~*/
END
++ @284 /*~If you hate humans so much, why do you want to talk more about them?~*/ + QI#KessRomanceTalk12.0.1
++ @285 /*~Go ahead. Let's hear what you have to say.~*/ + QI#KessRomanceTalk12.1
++ @286 /*~I don't want to hear anymore of what you have to say, Kesslan.~*/ + QI#KessRomanceTalk12.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.0x
@287 /*~Fine.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.0.1
@288 /*~Because you need to understand that my dislike of them comes from past experiences and not from wanton hate.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk12.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.1
@289 /*~I was not always a wanderer.~*/
= @290 /*~I had a home. A place to call my own.~*/
= @291 /*~There was a great oak that sheltered me when I slept beneath it. Its branches were so thick that even the fiercest rains seldom reached me.~*/
= @292 /*~I had known that tree since I was a child.~*/
END
++ @293 /*~What happened to it?~*/ + QI#KessRomanceTalk12.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.2
@294 /*~Fire.~*/
= @295 /*~Two human lords disputed the land.~*/
= @296 /*~When one realized he could not claim it, he ensured the other would have nothing worth claiming.~*/
= @297 /*~Neither had ever set foot beneath my oak.~*/
END
++ @298 /*~I am sorry to hear that, Kesslan.~*/ + QI#KessRomanceTalk12.3
++ @299 /*~Ah, I see. Not all humans are as cold or as calculated as the ones you have described.~*/ + QI#KessRomanceTalk12.2.1
++ @300 /*~Such is the nature of war. I cannot fault them for it.~*/ + QI#KessRomanceTalk12.2x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.2x
@301 /*~Then you are as corrupted as they were.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.2.1
@302 /*~No?~*/
= @303 /*~Actions speak louder than words.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk12.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk12.3
@304 /*~Words will never revive what was lost to me that day.~*/
= @305 /*~Yet, I feel some semblance of relief sharing this with you.~*/
= @306 /*~Thank you, <CHARNAME>.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 


// Romance Talk 13: Understanding
CHAIN
IF ~!Global("QI#KesslanRomanceActive","GLOBAL",3)
	Global("QI#KesslanRomanceTalk","GLOBAL",26)~ THEN QI#KESSJ QI#KessRomanceTalk13.0
@307 /*~<CHARNAME>. I need to make this clear for you.~*/
END 
++ @308 /*~What is it, Kesslan?~*/ + QI#KessRomanceTalk13.1
++ @309 /*~Is something bothering you?~*/ + QI#KessRomanceTalk13.1
++ @310 /*~I wasn't confused before, but now I am.~*/ + QI#KessRomanceTalk13.1
++ @311 /*~Not now. This is not a good time for chit chat.~*/ + QI#KessRomanceTalk13.0.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.0.1
@312 /*~You should know that I don't stand for idle 'chit chat' by now.~ */
EXTERN QI#KESSJ QI#KessRomanceTalk13.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.1
@313 /*~Banters are not my strong suit.~*/
END 
++ @314 /*~Tell me something I don't already know.~*/ + QI#KessRomanceTalk13.2
++ @315 /* ~Okay?~*/ + QI#KessRomanceTalk13.2
++ @316 /*~You're not that bad at bantering.~*/ + QI#KessRomanceTalk13.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.2
@317 /*~Empathy towards others is also not my strong suit.~*/
= @318 /*~I like peace. Quietness. I prefer this.~*/
= @319 /*~I go days, even weeks, without speaking to another being.~*/
END 
++ @191 /*~Go on.~*/ + QI#KessRomanceTalk13.3
++ @207 /*~Why are you telling me this?~*/ + QI#KessRomanceTalk13.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3
@320 /*~I have always looked after myself.~*/
= @321 /*~The woods and its animals come first in my world.~*/
= @322 /*~You need to know and understand this about me, if you choose to be with me.~*/
END 
+ ~Race(Player1, HUMAN)~ + @323 /*~If I choose to be with you, I need to be the one that comes first in your world.~*/ + QI#KessRomanceTalk13.3.1a
+ ~!Race(Player1, HUMAN)~ + @323 /*~If I choose to be with you, I need to be the one that comes first in your world.~*/ + QI#KessRomanceTalk13.3.1b
++ @324 /*~I already knew this about you, and I accept it. I accept all of you.~*/ + QI#KessRomanceTalk13.4
++ @325 /*~This is too much for me. I'm sorry, Kesslan, but whatever we have cannot continue.~*/ + QI#KessRomanceTalk13.3.2a
++ @326 /*~You're too stuck in your ways. It seems you will never change, not even for me. I cannot choose you.~*/ + QI#KessRomanceTalk13.3.2b

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1a
@327 /*~You are a human. You will never understand my ways.~*/
= @328 /*~Your life is too short. The trees will live far longer than you will.~*/
= @329 /*~There is no point in putting you above all else, especially when your life will carry so much less meaning.~*/
END
++ @330 /*~If that is how you truly feel, then I must choose myself in this. I deserve more.~*/ + QI#KessRomanceTalk13.3.1ax
++ @331 /*~I understand, but please know that I am reluctant to accept these terms of yours.~*/ + QI#KessRomanceTalk13.3.1aa
++ @332 /*~I pity you, Kesslan, if that is truly how you see us humans.~ */ + QI#KessRomanceTalk13.3.1ax
++ @333 /*~After everything we've been through together, that's your verdict on humanity?~*/ + QI#KessRomanceTalk13.3.1ab
++ @334 /*~You have lived for centuries, Kesslan, and yet you have learned so little.~*/ + QI#KessRomanceTalk13.3.1axx

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1ab
@64 /*~Yes.~*/
END
++ @330 /*~If that is how you truly feel, then I must choose myself in this. I deserve more.~*/ + QI#KessRomanceTalk13.3.1ax
++ @331 /*~I understand, but please know that I am reluctant to accept these terms of yours.~*/ + QI#KessRomanceTalk13.3.1aa
++ @335 /*~Then live out your centuries in ignorance. I want no part of it.~*/ + QI#KessRomanceTalk13.3.1ax
++ @334 /*~You have lived for centuries, Kesslan, and yet you have learned so little.~*/ + QI#KessRomanceTalk13.3.1axx

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1axx
@336 /*~I have learned enough.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1ax
@337 /*~After all this, I should have stuck to my instincts on humans.~*/
= @338 /*~You are too selfish to understand and see life's greater purpose.~*/
= @339 /*~It is good that we do not continue this further. Solitude is the best path forward.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1aa
@340 /*~This is your choice not mine. If you cannot accept it later, then you are always free to leave.~*/
= @341 /*~I will not bind your short life to mine. I will hold no anger in my heart, if you choose a different path.~*/
= @342 /*~For now, I am content with what we have. I pray that I may change your reluctancy and that you will see the truth in the greater balance of life.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	RealSetGlobalTimer("QI#KesslanRomanceTimer","GLOBAL",3600)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.1b
@343 /*~You are not human.~*/
= @344 /*~You will live a long life. You may even live longer than the trees we will live in and under.~*/
= @345 /*~I can see there is value in placing you above all else. Together, we can better protect the woods for decades... for centuries.~*/
= @346 /*~I can learn this.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.2a
@347 /*~Then, it was good while it lasted.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.3.2b
@348 /*~Change is hard. Change occurs when I must, when it is a necessity.~*/
= @349 /*~You and me - we are not a necessity. So there is no need to change.~*/
= @350 /*~This was a good 'change' of pace while it lasted, but I now know there is no need for me to deviate from my norms.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)
	SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.4
@351 /*~(His eyes do not leave yours as he brings your hand to his lips.)~*/
= @352 /*~Wolves do not choose lightly - but when they do, they remain.~*/
= @353 /*~When our business in the north is finished, there is somewhere I would like to take you.~*/
END
++ @354 /*~Where?~*/ + QI#KessRomanceTalk13.5
++ @355 /*~Somewhere in the Forest of Tethyr, perhaps?~*/ + QI#KessRomanceTalk13.5
++ @356 /*~Have you already made plans for us, Kesslan?~*/ + QI#KessRomanceTalk13.5

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5
@357 /*~Do you remember the oak I spoke of?~*/
= @358 /*~I had always preferred to remember it as it was. I did not wish to see what remained.~*/
= @359 /*~I think I would like to see it now.~*/
END
++ @360 /*~I would be honored to accompany you.~*/ + QI#KessRomanceTalk13.5.1
++ @361 /*~You would not need to face it alone, Kesslan.~*/ + QI#KessRomanceTalk13.5.2
++ @362 /*~Perhaps we could plant another oak there.~*/ + QI#KessRomanceTalk13.5.3
++ @363 /*~What if there is nothing left?~*/ + QI#KessRomanceTalk13.5.4

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.1
@364 /*~Good.~*/
= @365 /*~There is much of my home I would like you to see.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.2
@366 /*~I know.~*/
= @367 /*~It is a strange thing to know.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.3
@368 /*~Another oak?~*/
= @369 /*~It would take centuries for it to grow as tall and as strong as the one I knew.~*/
= @370 /*~I think I would enjoy watching it grow.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.5.4
@371 /*~Then there is room for something new to take root.~*/
EXTERN QI#KESSJ QI#KessRomanceTalk13.6

CHAIN
IF ~~ THEN QI#KESSJ QI#KessRomanceTalk13.6
@372 /*~For much of my life, I have wandered from forest to forest.~*/
= @373 /*~I have known many places of great beauty. I have called none of them home.~*/
= @374 /*~Perhaps it is time I did.~*/
DO ~IncrementGlobal("QI#KesslanRomanceTalk","GLOBAL",1)~
EXIT 


/**************************************************************************************************
									Event Dialogues
**************************************************************************************************/

// Find his bow
CHAIN
IF ~Global("QI#KessBow","GLOBAL",1)~ THEN QI#KESSJ QI#KessBowTalk1.0
@375 /*~One of the lizard folk took my bow.~*/
= @376 /*~Last I saw, the lizard went deeper in Dragon's Eye. Let's make haste.~*/
= @377 /*~The sooner I have my bow, the better I'll be able to defend myself.~*/
DO ~SetGlobal("QI#KessBow","GLOBAL",2)
	AddJournalEntry(%qi_kess_j0%,QUEST)~ /*~Kesslan's Bow
Within the caverns of Dragon's Eye, I encountered an elven ranger by the name of Kesslan. It would seem that one of the lizard men inhabiting these caverns has made off with his bow. According to Kesslan, the creature was last seen retreating deeper into the caverns.~*/
EXIT

// Bow found
CHAIN
IF ~Global("QI#KessHasBow","GLOBAL",1)~ THEN QI#KESSJ QI#KessBowTalk2.0
@378 /*~Ah, it's my bow.~*/
= @379 /*~It's good to be reunited with you again, my friend.~*/
DO ~SetGlobal("QI#KessHasBow","GLOBAL",2)
	EraseJournalEntry(%qi_kess_j0%)
	AddJournalEntry(%qi_kess_j1%,QUEST_DONE)~ /*~Kesslan's Bow
I recovered Kesslan's bow from the clutches of one of the lizard men inhabiting Dragon's Eye. The elf was most pleased to be reunited with his weapon, which he affectionately referred to as an old friend.~*/
EXIT

// Lizard King - DLIZARDK
CHAIN
IF ~Global("QI#KessLizardKing","GLOBAL",1)~ THEN QI#KESSJ QI#KessLizardKingTalk1.0
@380 /*~King of lizards. King of nothing.~*/
= @381 /*~I thought this was where my quest would end but no.~*/
= @382 /*~It seems there is a greater threat I must address. Lead on, <CHARNAME>, I will follow.~*/
DO ~SetGlobal("QI#KessLizardKing","GLOBAL",2)~ 
EXIT 


// Killing Yxunomei - DYXUN 
CHAIN
IF ~Global("QI#KessYxunomei","GLOBAL",1)~ THEN QI#KESSJ QI#KessYxunomeiTalk1.0
@383 /*~The demon is dead. Good.~*/
= @384 /*~Let's take the Heartstone Gem and quickly make our way to Arundel.~*/
DO ~SetGlobal("QI#KessYxunomei","GLOBAL",2)~ 
EXIT 


// Arundel's Death - Taking the Heartstone Gem to him
CHAIN
IF ~Global("QI#KessArundelDeath","GLOBAL",1)~ THEN QI#KESSJ QI#KessArundelDeathTalk1.0
@385 /*~A great druid has fallen today.~*/
= @386 /*~Such heinous crimes will not go unpunished.~*/
= @387 /*~I will help you root out the evil in this, <CHARNAME>. Mark my words.~*/
DO ~SetGlobal("QI#KessArundelDeath","GLOBAL",2)~
EXIT


// Witnessing the Great Tree
CHAIN
IF ~Global("QI#KessTree","GLOBAL",1)~ THEN QI#KESSJ QI#KessTreeTalk1.0
@388 /*~Amazing. Truly amazing.~*/
= @389 /*~I have heard stories of the great tree, but to see it in person...~*/
= @390 /*~It is a once-in-a-lifetime experience.~*/
DO ~SetGlobal("QI#KessTree","GLOBAL",2)~
EXIT  


// In Romance -- Gravely Injured
CHAIN
IF ~Global("QI#KessInjury","GLOBAL",1)~ THEN QI#KESSJ QI#KessInjuredTalk1.0
@391 /*~You're injured.~*/
= @392 /*~Let me help you.~*/
END
++ @393 /*~(Show him your injuries.)~*/ + QI#KessInjuredTalk1.1
++ @394 /*~It's only a scratch. I'll be fine.~*/ + QI#KessInjuredTalk1.0.1
++ @395 /*~If you have any healing potions, then I'll be okay.~*/ + QI#KessInjuredTalk1.0.1
++ @396 /*~Don't touch me.~*/ + QI#KessInjuredTalk1.0x

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.0x
@397 /*~Your stubbornness will be your downfall.~*/
= @398 /*~But it is something I admire about you.~*/
= @399 /*~Clean and disinfect the wound quickly. The last thing you need is an infection.~*/
DO ~SetGlobal("QI#KessInjury","GLOBAL",2)~
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.0.1
@400 /*~(He ignores your words and takes your injured arm in his calloused hands.)~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.1
@401 /*~(He takes your injured arm in his calloused hands.)~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.2
@402 /*~(He presses a clump of damp moss, dark with mud, against your wound.)~*/
= @403 /*~(The strange mixture gives you pause at first, but the aching soon eases.)~*/
END
++ @404 /*~What did you do?~*/ + QI#KessInjuredTalk1.2.1
++ @405 /*~Thank you. It feels better now.~*/ + QI#KessInjuredTalk1.3
++ @406 /*~You didn't need to do that.~*/ + QI#KessInjuredTalk1.2.2

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.2.1
@407 /*~It's a common healing technique.~*/
= @408 /*~I will teach it to you when we leave this snowy realm.~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.2.2
@409 /*~I know.~*/
EXTERN QI#KESSJ QI#KessInjuredTalk1.3

CHAIN
IF ~~ THEN QI#KESSJ QI#KessInjuredTalk1.3
@410 /*~Your wound looks better already.~*/
= @411 /*~Our common enemy needs to be more careful with you next time, or I will hunt them to extinction.~*/
DO ~SetGlobal("QI#KessInjury","GLOBAL",2)~
EXIT 

// In Romance -- Gravely Injured
CHAIN
IF ~Global("QI#KesslanEasthavenTalk","GLOBAL",1)~ THEN QI#KESSJ QI#KessEasthavenTalk1.0
@412 /*~Life always comes full circle.~*/
= @413 /*~Are you ready for this cycle to end, <CHARNAME>?~*/
END
+ ~Global("QI#KesslanRomanceActive","GLOBAL",2)~ + @414 /*~Yes, and I await the new cycle of life with you.~*/ + QI#KessEasthavenTalk1.0a
++ @415 /*~Yes, I am ready for the end.~*/ + QI#KessEasthavenTalk1.0b
++ @416 /*~Yes, and I can hardly believe it.~*/ + QI#KessEasthavenTalk1.0b
++ @417 /*~No, but it is what it is. I hope I will find a new adventure soon.~*/ + QI#KessEasthavenTalk1.0c
++ @418 /*~I was hoping this would last a bit longer.~*/ + QI#KessEasthavenTalk1.0c

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.0a
@419 /*~As am I.~*/
EXTERN QI#KESSJ QI#KessEasthavenTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.0b
@420 /*~Good. We must remain the predators in this vicious end.~*/
EXTERN QI#KESSJ QI#KessEasthavenTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.0c
@421 /*~Ha! At least you will remain a vicious predator in the end.~*/
EXTERN QI#KESSJ QI#KessEasthavenTalk1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#KessEasthavenTalk1.1
@422 /*~Come.~*/
= @423 /*~Let us end this.~*/
DO ~SetGlobal("QI#KesslanEasthavenTalk","GLOBAL",2)~
EXIT 


/**************************************************************************************************
									Player Initiated Dialogues
**************************************************************************************************/

CHAIN
IF ~IsGabber(Player1)
	!Global("QI#KesslanRomanceActive","GLOBAL",2)~ THEN QI#KESSJ QI#Kess.MainPID
@424 /*~(As you approach him, he turns the other way.)~*/
EXIT 

CHAIN
IF ~IsGabber(Player1)
	Global("QI#KesslanRomanceActive","GLOBAL",2)~ THEN QI#KESSJ QI#Kess.RomPID
@425 /*~(As you approach him, his gaze softens.)~*/
END 
+ ~RandomNum(3,1)~ + @426 /*~Tell me more about yourself.~*/ + QI#Kess.RomPID.Tell1
+ ~RandomNum(3,2)~ + @426 /*~Tell me more about yourself.~*/ + QI#Kess.RomPID.Tell2
+ ~RandomNum(3,3)~ + @426 /*~Tell me more about yourself.~*/ + QI#Kess.RomPID.Tell3
+ ~RandomNum(4,1)~ + @427 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think1
+ ~RandomNum(4,2)~ + @427 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think2
+ ~RandomNum(4,3)~ + @427 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think3
+ ~RandomNum(4,4)~ + @427 /*~What are you thinking?~*/ + QI#Kess.RomPID.Think4
+ ~RandomNum(3,1)~ + @428 /*~(Embrace him.)~*/ + QI#Kess.RomPID.Hug1
+ ~RandomNum(3,2)~ + @428 /*~(Embrace him.)~*/ + QI#Kess.RomPID.Hug2
+ ~RandomNum(3,3)~ + @428 /*~(Embrace him.)~*/ + QI#Kess.RomPID.Hug3
+ ~RandomNum(3,1)~ + @429 /*~(Hold his hand.)~*/ + QI#Kess.RomPID.Hand1
+ ~RandomNum(3,2)~ + @429 /*~(Hold his hand.)~*/ + QI#Kess.RomPID.Hand2
+ ~RandomNum(3,3)~ + @429 /*~(Hold his hand.)~*/ + QI#Kess.RomPID.Hand3
+ ~RandomNum(3,1)~ + @430 /*~(Gingerly kiss his cheek.)~*/ + QI#Kess.RomPID.Cheek1
+ ~RandomNum(3,2)~ + @430 /*~(Gingerly kiss his cheek.)~*/ + QI#Kess.RomPID.Cheek2
+ ~RandomNum(3,3)~ + @430 /*~(Gingerly kiss his cheek.)~*/ + QI#Kess.RomPID.Cheek3
+ ~RandomNum(3,1)~ + @431 /*~(Kiss him fully on the lips.)~*/ + QI#Kess.RomPID.Kiss1
+ ~RandomNum(3,2)~ + @431 /*~(Kiss him fully on the lips.)~*/ + QI#Kess.RomPID.Kiss2
+ ~RandomNum(3,3)~ + @431 /*~(Kiss him fully on the lips.)~*/ + QI#Kess.RomPID.Kiss3
+ ~RandomNum(3,1)~ + @432 /*~It's awfully cold during the day, but it's colder at night.~*/ + QI#Kess.RomPID.Cold1
+ ~RandomNum(3,2)~ + @432 /*~It's awfully cold during the day, but it's colder at night.~*/ + QI#Kess.RomPID.Cold2
+ ~RandomNum(3,3)~ + @432 /*~It's awfully cold during the day, but it's colder at night.~*/ + QI#Kess.RomPID.Cold3
+ ~RandomNum(3,1)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @433 /*~Kesslan, tell me more of your home.~*/ + QI#Kess.RomPID.Home1
+ ~RandomNum(3,2)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @433 /*~Kesslan, tell me more of your home.~*/ + QI#Kess.RomPID.Home2
+ ~RandomNum(3,3)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @433 /*~Kesslan, tell me more of your home.~*/ + QI#Kess.RomPID.Home3
+ ~RandomNum(3,1)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @434 /*~What do you admire about me?~*/ + QI#Kess.RomPID.Admire1
+ ~RandomNum(3,2)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @434 /*~What do you admire about me?~*/ + QI#Kess.RomPID.Admire2
+ ~RandomNum(3,3)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @434 /*~What do you admire about me?~*/ + QI#Kess.RomPID.Admire3
+ ~RandomNum(3,1)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @435 /*~Tell me a secret of yours, Kesslan.~*/ + QI#Kess.RomPID.Secret1
+ ~RandomNum(3,2)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @435 /*~Tell me a secret of yours, Kesslan.~*/ + QI#Kess.RomPID.Secret2
+ ~RandomNum(3,3)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",26)~ + @435 /*~Tell me a secret of yours, Kesslan.~*/ + QI#Kess.RomPID.Secret3
+ ~Global("DarkestHourRead","GLOBAL",1)
   GlobalGT("QI#KesslanRomanceTalk","GLOBAL",24)
   Global("QI#KessSeveredHandTalk","GLOBAL",0)~ + @436 /*~Is the destruction wrought by elven hands any less grievous than that wrought by human ones?~*/ 
	DO ~SetGlobal("QI#KessSeveredHandTalk","GLOBAL",1)~ + QI#Kess.RomPID.SeveredHand
+ ~Global("QI#KESSDNYM","GLOBAL",1)
   Global("QI#KessSeveredHandTalk","GLOBAL",1)~ + @437 /*~Do you remember our conversation concerning the Severed Hand?~*/
	DO ~SetGlobal("QI#KessSeveredHandTalk","GLOBAL",2)~ + QI#Kess.RomPID.Nym
++ @438 /*~I think we need to end what we have.~*/ + QI#Kess.RomPID.End
++ @439 /*~Nevermind.~*/ EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Nym
@440 /*~I do.~*/
= @441 /*~I have thought of little else since our encounter with Nym.~*/
END
++ @442 /*~Has your opinion changed since then?~*/ + QI#Kess.RomPID.Nym1.1

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Nym1.1
@443 /*~If anything, it has strengthened my convictions.~*/
= @444 /*~Larrel sought to preserve his home. The drow sought to enrich himself at the expense of others.~*/
= @445 /*~I know which of the two I would condemn.~*/
END
++ @446 /*~And if Larrel had been human? Would you have afforded him the same courtesy?~*/ + QI#Kess.RomPID.Nym1.2

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Nym1.2
@447 /*~No.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Home1
@448 /*~There was a clearing in the woods where the animals liked to gather.~*/
= @449 /*~I would sit for hours in the tall grass and watch them.~*/
= @450 /*~Those were peaceful times.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Home2
@451 /*~It is a painful memory.~*/
= @452 /*~I would rather not speak of it just now.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Home3
@453 /*~A river ran through those woods. On a still day, I could see my reflection as clearly as in a looking glass.~*/
= @454 /*~I know not what remains of it now.~*/
= @455 /*~I have long feared finding out.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Admire1
@456 /*~Your patience.~*/
= @457 /*~Particularly where I am concerned.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Admire2
@458 /*~Is it not obvious?~*/
= @459 /*~Then I ought to tell you more often.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Admire3
@460 /*~Perhaps you can find out later tonight.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret1
@461 /*~Secrets? I have no secrets to hide from you, my <CHARNAME>.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret2
@462 /*~I am not too fond of bugs.~*/
END
++ @463 /*~You call that a secret?~*/ + QI#Kess.RomPID.Secret2.1
++ @464 /*~A ranger who doesn't appreciate insects? That's odd.~*/ + QI#Kess.RomPID.Secret2.2
++ @465 /*~I don't like bugs either.~*/ + QI#Kess.RomPID.Secret2.3

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret2.1
@466 /*~Yes.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret2.2
@467 /*~Yes. It is odd.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret2.3
@468 /*~Another thing we have in common.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret3
@469 /*~I used to help myself to apples from an orchard near the edge of the woods.~*/
= @470 /*~It belonged to a family of humans renowned for the deep crimson of their apples.~*/
= @471 /*~One evening, I replaced a few of their saplings with a variety that bore green fruit.~*/
END
++ @472 /*~Kesslan, that's awful!~*/ + QI#Kess.RomPID.Secret3.1
++ @473 /*~Why would you do that?~*/ + QI#Kess.RomPID.Secret3.2
++ @474 /*~I thought such mischief was beneath you.~*/ + QI#Kess.RomPID.Secret3.3
++ @475 /*~Do you even like green apples?~*/ + QI#Kess.RomPID.Secret3.4
++ @476 /*~How long did you wait to see the fruits of your labor?~*/ + QI#Kess.RomPID.Secret3.5

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret3.1
@477 /*~Was it? The green apples were still good to eat.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret3.2
@478 /*~For fun.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret3.3
@479 /*~When you have lived for centuries, you find joy in the little things.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret3.4
@480 /*~I find green apples too sour for my taste.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Secret3.5
@481 /*~Seven years.~*/
= @482 /*~It was worth it.~*/
EXIT

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.SeveredHand
@483 /*~No.~*/
= @484 /*~I had hoped you would not ask me that.~*/
= @485 /*~Larrel sought to protect his people. His actions were born of desperation.~*/
= @486 /*~The humans who destroyed my home did so out of spite. There is a difference.~*/
END
++ @487 /*~Tell me, Kesslan, do you think the land cares for the intentions of those who destroy it?~*/ + QI#Kess.RomPID.SeveredHand1.1
++ @488 /*~Perhaps, but good intentions do not absolve one of wrongdoing.~*/ + QI#Kess.RomPID.SeveredHand1.2
++ @489 /*~I suppose there is some truth to that.~*/ + QI#Kess.RomPID.SeveredHand1.3
++ @490 /*~And yet, you condemn an entire race for the actions of a few.~*/ + QI#Kess.RomPID.SeveredHand1.4

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.SeveredHand1.1
@483 /*~No.~*/
= @491 /*~I suppose it does not.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.SeveredHand1.2
@492 /*~I did not say they did.~*/
= @493 /*~Larrel has paid dearly for his arrogance. He will continue to do so long after you and I are gone.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.SeveredHand1.3
@494 /*~There is.~*/
= @495 /*~Though I would have preferred that Larrel had sought another path.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.SeveredHand1.4
@496 /*~Hm.~*/
= @497 /*~And you would have me reconsider centuries of experience on account of one elf's folly?~*/
= @498 /*~You ask much of me.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Tell1
@499 /*~What is there to tell?~*/
= @500 /*~I have seen villages rise to cities and then cities to dust.~*/
= @501 /*~Time has no meaning to me.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Tell2
@502 /*~You will learn more about me as we travel.~*/
= @503 /*~Be patient.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Tell3
@504 /*~I am Kesslan.~*/
= @505 /*~A male wood elf.~*/
= @506 /*~What is the point to this?~*/
= @507 /*~You know more about me than any other living being.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think1
@508 /*~I'm thinking about you.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think2
@509 /*~I wonder what is beneath all of the warm furs you are wearing.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think3
@510 /*~Home.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Think4
@511 /*~Green lush forests.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hug1
@512 /*~If I didn't know any better, I would think this is your attempt at suffocating me.~*/
= @513 /*~It would have been a bad attempt.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hug2
@514 /*~(His shoulders drop as your arms reach around him.)~*/
= @515 /*~(You swear you hear a sigh of deep contentment from Kesslan.)~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hug3
@516 /*~Your scent is intoxicating.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hand1
@517 /*~(Instinctively, he dodges your hand.)~*/
= @518 /*~I'm sorry. I'm not used to this... affection.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hand2
@519 /*~(He brings your hand to his chest, and you can feel the gentle beating of his heart against the back of your hand.)~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Hand3
@520 /*~This is... comforting.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cheek1
@521 /*~It feels as if the wings of a butterfly have fluttered nearby.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cheek2
@522 /*~Hm. I could get used to this.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cheek3
@523 /*~(His shoulders relax ever so slightly at the touch of your lips.)~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Kiss1
@524 /*~(He seems petrified as your lips move against his.)~*/
= @30 /*~Hm.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Kiss2
@525 /*~(He returns your kiss with surprising animalistic vigor.)~*/
= @526 /*~We should save this for another time.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Kiss3
@527 /*~I require more of you later.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cold1
@528 /*~The sooner we finish our business here, the sooner we can return to the south.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cold2
@529 /*~I will hold you closer tonight.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.Cold3
@530 /*~Then, we will need to find you more animal furs at night.~*/
= @531 /*~Actually, a good yeti pelt will do the trick.~*/
EXIT 

CHAIN
IF ~~ THEN QI#KESSJ QI#Kess.RomPID.End
@532 /*~If that is what you wish, then I will not fight it.~*/
DO ~SetGlobal("QI#KesslanRomanceActive","GLOBAL",3)~
EXIT 