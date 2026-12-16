EXTEND_TOP FATESP 6 #3
  + ~!Dead("T1Dar") !InMyArea("T1Dar") Global("T1DarSummoned","GLOBAL",0)~ + @0
  DO ~CreateVisualEffect("SPPORTAL",[1999.1228])
      Wait(2)
      CreateCreature("t1dar25",[1999.1228],1)
      SetGlobal("T1DarSummoned","GLOBAL",1)~ GOTO 8
  + ~!Dead("T1Dar") !InMyArea("T1Dar")
      Global("T1DarSummoned","GLOBAL",0)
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
      CreateVisualEffect("SPPORTAL",[1999.1228])
      Wait(2)
      CreateCreature("t1dar25",[1999.1228],1)
      SetGlobal("T1DarSummoned","GLOBAL",1)~ GOTO 8
END
