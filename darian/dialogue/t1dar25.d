BEGIN T1DAR25

APPEND T1DAR25

IF ~NumTimesTalkedTo(0) !Global("T1DarRomanceActive","GLOBAL",2)~ join1
  SAY @2
  ++ @3 + T1DarHelp
  ++ @4 + T1DarJoin
  ++ @5 + T1DarWait
END

IF ~~ T1DarHelp
  SAY @6
  IF ~~ DO ~SetGlobal("T1DarJoined","LOCALS",1) JoinParty()~ EXIT
END

IF ~~ T1DarJoin
  SAY @7
  IF ~~ DO ~SetGlobal("T1DarJoined","LOCALS",1) JoinParty()~ EXIT
END

IF ~~ T1DarWait
  SAY @8
  IF ~~ DO ~MoveToPoint([2449.1514])~ EXIT
END


IF ~NumTimesTalkedTo(0) Global("T1DarRomanceActive","GLOBAL",2)~ join2
  SAY @9
  ++ @10 + T1DarReturn
  ++ @11 + T1DarPause
END

IF ~~ T1DarReturn
  SAY @12
  IF ~~ DO ~SetGlobal("T1DarJoined","LOCALS",1) JoinParty()~ EXIT
END

IF ~~ T1DarPause
  SAY @13
  IF ~~ DO ~MoveToPoint([2449.1514])~ EXIT
END


IF ~NumTimesTalkedToGT(0)~ join3
  SAY @14
  ++ @15 + T1DarRejoin
  ++ @16 + T1DarHope
END

IF ~~ T1DarRejoin
  SAY @17
  IF ~~ DO ~SetGlobal("T1DarJoined","LOCALS",1) JoinParty()~ EXIT
END

IF ~~ T1DarHope
  SAY @18
  IF ~~ EXIT
END


END