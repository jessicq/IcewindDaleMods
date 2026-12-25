BEGIN QI#RIN

CHAIN
IF ~NumTimesTalkedTo(0)~ THEN QI#RIN RiniyaJoined1.0
@0 /*~The Great Oak of Kuldahar is so magnificent... it provides so much warmth to these endless, bitter winters.~*/
= @1 /*~I could bask here forever... ~*/
END
++ @2 /*~Er, hello. Are you alright?~*/+ RiniyaJoined1.1 
++ @3 /*~It's great to see another admirer of the Great Oak.~*/ + RiniyaJoined1.1 
++ @4 /*~I rather like the cold from the winters.~ */ + RiniyaJoined1.1
++ @5 /*~I'll leave you to that, then.~*/ EXIT 

CHAIN QI#RIN RiniyaJoined1.1
@6 /*~Oh! Hello, there. You startled me.~*/
= @7 /*~Are you here to enjoy th-- ~*/
END
++ @8 /*~What's wrong?~*/ + RiniyaJoined1.2 
++ @9 /*~What's the matter with you?~*/ + RiniyaJoined1.2 

CHAIN QI#RIN RiniyaJoined1.2
@10 /*~My head... please forgive me.~*/
= @11 /*~It will pass in a few moments... ~*/
= @12 /*~Sigh.~*/
= @13 /*~Thank you for your patience with me, stranger. I think introductions are in order, yes?~*/
= @14 /*~My name is Riniya, but most people call me Rin. So, please call me the latter.~ [QI#RIN42]*/
END 
++ @15 /*~It's nice to meet you, Rin. My name is <CHARNAME>. Are you alright?~*/ + RiniyaJoined1.3
++ @16 /*~Call me, <CHARNAME>. Are you going to tell me what is wrong with your head?~*/ + RiniyaJoined1.3
++ @17 /*~I'm <CHARNAME>. You should really go see a priest.~*/ + RiniyaJoined1.3
++ @18 /*~Right. Well, I'm going to go now.~*/ EXIT

CHAIN QI#RIN RiniyaJoined1.3
@19 /*~It's nice to meet you, <CHARNAME>.~*/
= @20 /*~As for what happened, I have... migraines. I'm searching for something to ease them, and so far, this place right here - right next to the tree - helped reduce them for a while.~*/
= @21 /*~But, they're beginning to come back again. Something strange is going on here, the wind from the east chills my bones more so than ever before.~*/
END 
++ @22 /*~Is that so? We should investigate it together.~*/ + RiniyaJoined1.4
++ @23 /*~We should travel together. We might be able to find something for your migraine along the way.~*/ + RiniyaJoined1.4
++ @24 /*~Thanks for sharing this with me. Best of luck to you.~*/ EXIT
++ @25 /*~Your words sound like the raving of a lunatic. Good bye.~*/ EXIT 

CHAIN QI#RIN RiniyaJoined1.4
@26 /*~Hm, I would rather not stray too far from the tree, but sitting here and being ignorant to the changes isn't going to help these conditions.~*/
= @27 /*~I will go with you for the time being. I think it will be good to stretch my feet... even if I'm walking into the deathly cold.~*/
DO ~SetGlobal("QI#RiniyaJoined","GLOBAL",1) JoinParty() ~ EXIT 

CHAIN 
IF ~NumTimesTalkedToGT(0)~ THEN QI#RIN RiniyaJoined2.0
@28 /*~Oh. Hello, again. Can I help you with something?~*/
END 
++ @29 /*~I think we should investigate the east together.~*/ + RiniyaJoined1.4
++ @30 /*~If you join my party, we might be able to find something for your migraine.~*/ + RiniyaJoined1.4
++ @31 /*~Never mind.~*/ EXIT 


BEGIN QI#RINP

CHAIN 
IF ~Global("QI#RiniyaJoined","GLOBAL",1)~ THEN QI#RINP RiniyaLeft1.0
@32 /*~Is it time for me to go?~*/
END
+ ~AreaCheck("AR2100")~ + @33 /*~For now, yes. You can wait here, until I need you again.~*/ + RiniyaLeft1.1
+ ~!AreaCheck("AR2100")~ + @33 /*~For now, yes. You can wait here, until I need you again.~*/ + RiniyaLeft1.2
++ @34 /*~No, sorry. Let's keep going.~*/ DO ~SetGlobal("QI#RiniyaJoined","GLOBAL",1) JoinParty()~ EXIT 

CHAIN QI#RINP RiniyaLeft1.1
@35 /*~Here?~*/
= @36 /*~Okay, I will wait here. Please don't take too long.~*/
DO ~SetGlobal("QI#RiniyaJoined","GLOBAL",0)~ EXIT 

CHAIN QI#RINP RiniyaLeft1.2
@35 /*~Here?~*/
= @37 /*~No, no... it's too cold here. I will be by the Great Oak.~*/
DO ~SetGlobal("QI#RiniyaJoined","GLOBAL",0) EscapeAreaMove("AR2100",740,1330,NE)~ EXIT 

CHAIN 
IF ~Global("QI#RiniyaJoined","GLOBAL",0)~ THEN QI#RINP RiniyaRejoin1.0
@38 /*~Hello, <CHARNAME>. Is it time?~*/
END
++ @39 /*~Yes, let's go.~*/ DO ~SetGlobal("QI#RiniyaJoined","GLOBAL",1) JoinParty()~ EXIT
++ @40 /*~No, not yet.~*/ EXIT 