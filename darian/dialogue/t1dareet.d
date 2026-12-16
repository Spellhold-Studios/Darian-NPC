// The EET helper supplies the standard reply and handles the actual summon.
EXTEND_TOP FATESP 6 #3
  + ~!Dead("T1Dar") !InMyArea("T1Dar")
      Global("T1DarSummoned","GLOBAL",0)
      Global("T1DarPartyBG2","GLOBAL",1)
      OR(3)
        Race(Player1,ELF)
        Race(Player1,HALF_ELF)
        Race(Player1,HUMAN)
      Gender(Player1,FEMALE)
      !Global("AerieRomanceActive","GLOBAL",2)
      !Global("AnomenRomanceActive","GLOBAL",2)
      !Global("JaheiraRomanceActive","GLOBAL",2)
      !Global("ViconiaRomanceActive","GLOBAL",2)~ + @1
  DO ~SetGlobal("T1DarRomanceActive","GLOBAL",2)
      SetGlobal("T1DarSummoned","GLOBAL",1)~ GOTO 9
END
