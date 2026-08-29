   10 REM>AllTimeLib
   20 
   30 DEFFNalltimelib
   40 
   50 [OPTpass
   60 .dothealltimehiscore
   70 STMFD13!,{14}
   80 FNadr(10,"maxlevl",1):LDMIA10,{11}
   90  MOV0,#16:FNadr(1,"hisclo",1):FNadr(2,"hinos",1):MOV3,#0:SWI "XOS_File"
  100   MVN0,#0:MOV1,0:STMVSIB10,{0-1}
  110  STMFD13!,{10-12}:BL chekhiscores:LDMFD13!,{10-12}
  120  LDMIA10,{12}:CMP11,12:STMGTIA10,{11}
  130 FNwt:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
  131 MOV0,#0:SWI "XEnhancer_Clock"
  140  SWI 256+19:SWI 256+0:SWI 256+24:SWI 256+48:SWI 256+48:SWI 256+7*16:BL CLS1MY2
  150 FNwt:SWI "OS_Byte":MOV 0,#113:MOV 1,#1:SWI "OS_Byte":MOV 0,#112:MOV 1,#1:SWI "OS_Byte"
  160 MOV 0,#11:ADD 0,0,0,LSL #8:ADD 0,0,0,LSL #16:MOV 1,#&10C0:LDR 1,[1]:MOV 2,#163840/4/8/4:MOV 3,0:MOV 4,0:MOV 5,0:MOV 6,0:MOV 7,0:MOV 8,0:MOV 9,0:.foony
  170 STMIA 1!,{0,3-9}:STMIA 1!,{0,3-9}:STMIA 1!,{0,3-9}:STMIA 1!,{0,3-9}:SUBS 2,2,#1:BNE foony
  180 
  190 FNwt:SWI "OS_Byte"
  200 FNadr(3,"histr",1):.hibloo:LDR 1,[3],#4:MOVS 1,1:BEQ nohibloo:LDR 2,[3],#4:.hifloo:LDRB 0,[3],#1:MOVS 0,0:BEQ nohifloo:STMFD 13!,{1-3}:MOV 4,#196:BL printaletter:LDMFD 13!,{1-3}:ADD 1,1,#16:B hifloo:.nohifloo
  210 B hibloo:.nohibloo
  220 
  230 FNldr(0,"sc",1):BL adasc:BL printhis:BL printscs
  240 LDR 0,hibyt:MOVS 0,0:BEQ noname
  250  FNadr(0,"hinamtems",0):MOV1,#32:MOV2,#13:.clrtemslp:STRB1,[0],#1:SUBS2,2,#1:BNE clrtemslp
  260  LDR 0,hibyt2:MOV 1,#10:MUL 2,0,1:ADD 2,2,#20:MOV 1,#0:FNadr(3,"hinamtems",0):MOV 4,#0
  270  .enterloop:STMFD 13!,{0-5}:MOV 0,#128:MOV4,#0:BL printaletter:LDMFD 13!,{0-5}
  280   STMFD 13!,{1-4}:.klay5:FNwt:SWI "OS_Byte":MOV1,#1:MOV2,#0:MOV0,#&81:SWI "OS_Byte"
  290    CMP1,#255:BEQ klay5:MOV0,1:LDMFD 13!,{1-4}
  300   CMP 0,#13:BEQ dunent:CMP0,#8:MOVEQ0,#127:CMP 0,#32:BMI enterloop
  310   CMP 0,#128:BPL enterloop:CMP 0,#127:BNE notdel
  320   MOVS 4,4:BEQ enterloop:MOV 0,#32:SUB 4,4,#1:STRB 0,[3,4]
  330   STMFD 13!,{0-4}:BL printaletter:LDMFD 13!,{0-4}:SUB 1,1,#16:B enterloop
  340  .notdel:CMP 4,#13:BEQ enterloop
  350   STMFD 13!,{0-5}:MOV 0,#32:BL printaletter:LDMFD 13!,{0-5}
  360   STRB 0,[3,4]:ADD 4,4,#1:STMFD 13!,{0-4}:MOV4,#227:BL printaletter:LDMFD 13!,{0-4}
  370   ADD 1,1,#16:B enterloop
  380  .dunent
  390  STMFD 13!,{0-5}:MOV 0,#32:BL printaletter:LDMFD 13!,{0-5}
  400  MOV 0,#106:MOV 1,#1:SWI "OS_Byte"
  410 
  420 FNadr(10,"maxlevl",1):LDMIA10,{11}
  430  MOV0,#16:FNadr(1,"hisclo",1):FNadr(2,"hinos",1):MOV3,#0:SWI "XOS_File"
  440   MVN0,#0:MOV1,0:STMVSIB10,{0-1}
  450  STMFD13!,{10-12}:BL chekhiscores:LDMFD13!,{10-12}
  460  LDMIA10,{12}:CMP11,12:STMGTIA10,{11}
  470 FNldr(0,"sc",1):BL adasc:LDR 0,hibyt:MOVS 0,0:BEQ noname
  480 LDR 0,hibyt2:FNadr(1,"hinams",1):ADD1,1,0,LSL#4:FNadr(0,"hinamtems",0)
  490  LDMIA0,{2-5}:STMIA1,{2-5}
  500 
  510 FNadr(0,"hinos",1):MOV 1,#204/4:MOV 3,#0:MOV 4,#0
  520  .checksumloopS:LDMIA 0!,{5}:EOR 3,3,5:ADD 4,4,5:SUBS 1,1,#1:BNE checksumloopS
  530  EOR 5,3,4:ADD 6,3,4:STMIA 0!,{3-6}
  540 
  550 MOV0,#10:FNadr(1,"strangsavescors",1):FNmov(2,"&FFD"):FNadr(4,"hinos",1)
  560  ADD5,4,#endhiscores-hinos:SWI "XOS_File":SWIVS 256+7
  570 
  580 .noname
  590 
  600 MOV0,#356:LDMIA0,{0}:ADD1,0,#81920:MOV2,#81920/4/8
  610  .copscreenhiscore:LDMIA 0!,{4-11}:STMIA 1!,{4-11}:SUBS 2,2,#1:BNE copscreenhiscore
  620 
  630 FNwt:SWI "OS_Byte":MOV0,#113:MOV1,#2:SWI "OS_Byte"
  640 MOV0,#11:ADD0,0,0,LSL#8:ADD0,0,0,LSL#16:MOV1,#&10C0:LDMIA1,{1}:MOV2,#81920
  650  MOV 3,0:MOV 4,0:MOV 5,0:MOV 6,0:MOV 7,0:MOV 8,0:MOV 9,0
  660  .clrscreenhiscore:STMIA1!,{0,3-9}:SUBS2,2,#4*8:BNE clrscreenhiscore
  670 
  680 FNadr(3,"histr",1)
  690  .hiblooS:LDR 1,[3],#4:MOVS 1,1:BEQ nohiblooS:LDR 2,[3],#4
  700   .hiflooS:LDRB 0,[3],#1:MOVS 0,0:BEQ nohiflooS
  710    STMFD 13!,{1-3}:MOV 4,#196:BL printaletter:LDMFD 13!,{1-3}:ADD 1,1,#16
  720  B hiflooS:.nohiflooS:B hiblooS:.nohiblooS
  730  BL printhis:BL printscs
  740 FNwt:SWI "OS_Byte":MOV0,#113:MOV1,#1:SWI "OS_Byte"
  750 LDMFD13!,{15}
  760 .hibyt:DCD0
  770 .hibyt2:DCD0
  780 .hinamtems:DCD0:DCD0:DCD0:DCD0
  790 .tempsthi:EQUS"           ":ALIGN
  800 .printhis
  810 STMFD 13!,{14}
  820 MOV 12,#10
  830 FNadr(11,"hinams",1)
  840 MOV 9,#20
  850 .gloopy
  860 MOV 10,11
  870 MOV 6,#0:.p1t:LDRB 0,[10],#1:MOVS 0,0:BEQ nodo
  880 STMFD 13!,{0-12}:MOV 1,6:MOV 2,9:MOV 4,12,LSL #1:BL printaletter:LDMFD 13!,{0-12}:ADD 6,6,#16:B p1t
  890 .nodo
  900 ADD 11,11,#16
  910 ADD 9,9,#10
  920 SUBS 12,12,#1
  930 BNE gloopy
  940 LDMFD 13!,{15}
  950 
  960 .printscs
  970 STMFD 13!,{14}
  980 MOV 12,#10
  990 FNadr(11,"hinos",1)
 1000 MOV 9,#20
 1010 .gloopy2
 1020 LDR 0,[11],#4
 1030 ADR 1,tempsthi
 1040 MOV 2,#6:STMFD 13!,{0-1,3-12}
 1050 SWI "OS_BinaryToDecimal"
 1060 LDMFD 13!,{0-1,3-12}
 1070 MOV 6,#320-6*16:.p2t:LDRB 0,[1],#1:STMFD 13!,{0-12}:MOV 1,6:MOV 2,9:MOV 4,12,LSL #1:BL printaletter:LDMFD 13!,{0-12}:SUBS 2,2,#1:ADD 6,6,#16:BNE p2t
 1080 ADD 9,9,#10
 1090 SUBS 12,12,#1
 1100 BNE gloopy2
 1110 LDMFD 13!,{15}
 1120 .adasc
 1130 STMFD 13!,{14}
 1140 MOV 14,#0:STR 14,hibyt
 1150 FNadr(1,"hinos",1)
 1160 MOV 12,#0
 1170 .his
 1180 LDR 2,[1],#4
 1190 CMP 2,0:BLT yayaddaone
 1200 ADD 12,12,#1
 1210 CMP 12,#10
 1220 BNE his
 1230 LDMFD 13!,{15}
 1240 .yayaddaone
 1250 MOV 11,12
 1260 CMP 12,#9:BEQ nomove
 1270 .flloop
 1280 LDR 0,[1]
 1290 STR 2,[1],#4
 1300 MOV 2,0
 1310 ADD 12,12,#1
 1320 CMP 12,#9
 1330 BNE flloop
 1340 FNadr(12,"hinams",1):ADD 12,12,#16*10
 1350 SUB 12,12,#16
 1360 MOV 10,11
 1370 .voo
 1380 LDMDB 12,{0-3}:STMIA 12,{0-3}
 1390 SUB 12,12,#16
 1400 ADD 10,10,#1:CMP 10,#9:BNE voo
 1410 .nomove
 1420 FNldr(0,"sc",1):FNadr(1,"hinos",1):STR 0,[1,11,LSL #2]
 1430 FNadr(2,"hinams",1):ADD 2,2,11,LSL #4:MOV 0,#32:MOV 3,#13:.finglewop:STRB 0,[2],#1:SUBS 3,3,#1:BNE finglewop
 1440 MOV 14,#15:STR 14,hibyt
 1450 STR 11,hibyt2
 1460 LDMFD 13!,{15}
 1470 ]
 1480 =0
