   10 REM>Cech
   20 ONERRORONERROROFF:CLOSE#FI%:ERRORERR,REPORT$+" at line "+STR$ERL
   30 DIMdata%131072:SYS"OS_File",16,"!Help",data%,0TO,,,,le%
   40 ptr%=data%:DIMR%(64),S%(64):FI%=OPENOUT("^.!Help"):*SetType ^.!Help FFF
   50 REPEAT
   60  S$="":WHILE(?ptr%>31)AND(LENS$<100):S$+=CHR$?ptr%:ptr%+=1:ENDWHILE
   70  WHILE(?(ptr%-1)=32)AND(?ptr%>31):S$+=CHR$?ptr%:ptr%+=1:ENDWHILE
   80  IF?ptr%<32:ptr%+=1
   90  WHILELEFT$(S$,1)=" ":S$=MID$(S$,2):ENDWHILE
  100  T$=LEFT$(S$,1):R$=FNstrip(MID$(S$,2))
  110 
  120  proc%=FALSE
  130  CASE T$ OF
  140   WHEN""
  150    BPUT#FI%,""
  160   WHEN"."
  170    B$=". ":proc%=TRUE:centre%=FALSE
  180   WHEN"_"
  190    B$="..":proc%=TRUE:centre%=FALSE
  200   WHEN"#"
  210    B$="  ":proc%=TRUE:centre%=TRUE
  220   WHEN"-"
  230    B$="  ":proc%=TRUE:centre%=FALSE
  240   WHEN"+"
  250    BPUT#FI%,"  "+FNcentre(R$)
  260   WHEN":"
  270    BPUT#FI%,"  "+MID$(S$,2)
  280   OTHERWISE
  290    R$=FNstrip(S$):B$="  ":proc%=TRUE:centre%=FALSE
  300  ENDCASE
  310 
  320  IFproc%THEN
  330   WHILELENR$>64
  340    Q$=LEFT$(R$,65)
  350    IFLENQ$=65THEN
  360     WHILERIGHT$(Q$,1)<>" ":Q$=LEFT$(Q$):ENDWHILE
  370     WHILERIGHT$(Q$,1)=" ":Q$=LEFT$(Q$):ENDWHILE
  380    ENDIF
  390    BPUT#FI%,B$+FNspc(Q$)
  400    R$=MID$(R$,LENQ$+1)
  410    B$="  "
  420    IF?(ptr%-1)>31THEN
  430     WHILE(?ptr%>31)AND(LENR$<100):R$+=CHR$?ptr%:ptr%+=1:ENDWHILE
  440     WHILE(?(ptr%-1)=32)AND(?ptr%>31):R$+=CHR$?ptr%:ptr%+=1:ENDWHILE
  450     IF?ptr%<32:ptr%+=1
  460    ENDIF
  470    R$=FNstrip(R$)
  480   ENDWHILE
  490   IFcentre%:BPUT#FI%,B$+FNcentre(R$):ELSEBPUT#FI%,B$+R$
  500  ENDIF
  510  
  520 UNTILptr%>=data%+le%
  530 CLOSE#FI%
  540 END
  550 
  560 DEFFNcentre(A$):=STRING$(32-LEN(A$)/2," ")+A$
  570 
  580 DEFFNstrip(R$)
  590  WHILELEFT$(R$,1)=" ":R$=MID$(R$,2):P%+=1:ENDWHILE
  600  F%=INSTR(R$,"  ")
  610  WHILEF%
  620   R$=LEFT$(R$,F%)+MID$(R$,F%+2)
  630   F%=INSTR(R$,"  ")
  640  ENDWHILE
  650  K%=0:F%=INSTR(R$,".",K%)
  660  WHILEF%
  670   IFMID$(R$,F%+1,1)=" "THEN
  680    R$=LEFT$(R$,F%)+" "+MID$(R$,F%+1)
  690   ENDIF
  700   K%=F%+1:F%=INSTR(R$,".",K%)
  710  ENDWHILE
  720  K%=0:F%=INSTR(R$,"?",K%)
  730  WHILEF%
  740   IFMID$(R$,F%+1,1)=" "THEN
  750    R$=LEFT$(R$,F%)+" "+MID$(R$,F%+1)
  760   ENDIF
  770   K%=F%+1:F%=INSTR(R$,"?",K%)
  780  ENDWHILE
  790  K%=0:F%=INSTR(R$,"!",K%)
  800  WHILEF%
  810   IFMID$(R$,F%+1,1)=" "THEN
  820    R$=LEFT$(R$,F%)+" "+MID$(R$,F%+1)
  830   ENDIF
  840   K%=F%+1:F%=INSTR(R$,"!",K%)
  850  ENDWHILE
  860  WHILERIGHT$(R$)=" ":R$=LEFT$(R$):ENDWHILE
  870 =R$
  880 
  890 DEFFNspc(Q$)
  900  S%()=0:R%()=-1:RP%=0:RT%=0
  910  RF%=INSTR(Q$," ",RT%)
  920  WHILERF%
  930   R%(RP%)=RF%:RT%=RF%+1:RP%+=1
  940   IFMID$(Q$,RT%,1)=" ":RT%+=1:S%(RP%-1)=1
  950   RF%=INSTR(Q$," ",RT%)
  960  ENDWHILE
  970  WHILE(LENQ$<64)AND(RP%)
  980   IFSUM(S%())=RP%:S%()=0
  990   REPEAT
 1000    R%=RND(RP%)-1
 1010   UNTILS%(R%)=0:S%(R%)=1
 1020   Q$=LEFT$(Q$,R%(R%))+MID$(Q$,R%(R%))
 1030   WHILER%<RP%-1
 1040    R%+=1:R%(R%)+=1
 1050   ENDWHILE
 1060  ENDWHILE
 1070 =Q$
