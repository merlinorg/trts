   10 REM>InstrctLib
   20 DEFFNinstruct:[OPTpass
   30 .instructo:STMFD13!,{0-12,14}:BL initer:BL scroler:LDMFD13!,{0-12,14}:B inhertostar
   40 .melano:SWI 22:MOVNV0,0:MOV7,#&3400000:MOV0,#79<<14:MOV1,#79+128<<14:MOV2,#36<<14:MOV3,#36+256<<14:ADD0,0,#(%10001100)<<24:ADD1,1,#(%10010000)<<24:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{0-3}:TEQP15,#0:DCD0:MOVS15,14
   50 
   60 .initer
   70 STMFD13!,{14}:MOV0,#0:FNadr(2,"screencopyright",1):STMIA2,{0}
   80 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
   81 MOV0,#0:SWI "XEnhancer_Clock":BL melano
   90 MOV1,#0:MOV2,#0:.redl1:SWI 256+19:MOV0,2:SWI "OS_WriteC":SWI 256+16:SWI 256:SWI 256:MOV0,1,LSL#4:SWI "OS_WriteC":ADD 2,2,#1:ADD1,1,#1:CMP1,#8:BNE redl1
  100 MOV1,#0:.redl2:SWI 256+19:MOV0,2:SWI "OS_WriteC":SWI 256+16:MOV0,1,LSL#4:SWI "OS_WriteC":SWI 256:SWI 256:ADD 2,2,#1:ADD1,1,#1:CMP1,#8:BNE redl2
  110 FNadr(0,"screncopy",1):FNadr(2,"screencopy",1):BL decompress:MOV0,#19:SWI "OS_Byte"
  120 MOV0,#356:LDMIA0,{0}:ADD0,0,#81920:FNadr(1,"screencopy",1):MOV2,#256*256/4/8
  130  .fopq:LDMIA1!,{3-10}:STMIA0!,{3-10}:SUBS2,2,#1:BNE fopq
  140 MOV0,#19:SWI "OS_Byte":MOV0,#113:MOV1,#2:SWI "OS_Byte":MOV0,#112:MOV1,#1:SWI "OS_Byte"
  150 MOV0,#&10C0:LDMIA0,{0}:FNadr(1,"screencopy",1):MOV2,#256*256/4/8
  160  .fopq2:LDMIA1!,{3-10}:STMIA0!,{3-10}:SUBS2,2,#1:BNE fopq2
  170 FNadr(0,"charas",1):FNadr(2,"screencopy+65536",1):BL decompress
  180  MOV0,#1:STR0,scrolerposn:LDMFD13!,{15}^
  190 .prinat
  200 CMP0,#127:CMPNE0,#8:MOVEQ0,#32:SUBS0,0,#32:BEQ prinatsp:FNadr(3,"screencopy+65536",1):ADD0,3,0,LSL#8
  210  FNadr(3,"screencopy",1):MOV11,#&10C0:LDMIA11,{11}:ADD11,11,1:ADD1,3,1:ADD1,1,2,LSL#8
  220  ADD11,11,2,LSL#8:.prontl
  230  ]FORA%=1TO16:[OPTpass
  240   LDMIA1!,{3-6}:LDMIA0!,{7-10}:ORR3,3,7:ORR4,4,8:ORR5,5,9:ORR6,6,10:STMIA11!,{3-6}:ADD1,1,#256-16:ADD11,11,#256-16
  250  ]NEXT:[OPTpass
  260  MOVS15,14
  270 .prinatsp
  280  FNadr(3,"screencopy",1):MOV11,#&10C0:LDMIA11,{11}:ADD11,11,1:ADD1,3,1:ADD1,1,2,LSL#8
  290  ADD11,11,2,LSL#8
  300   LDMIA1!,{3-6}:STMIA11!,{3-6}:ADD1,1,#256-16:ADD11,11,#256-16:LDMIA1!,{3-6}:STMIA11!,{3-6}
  310  MOVS15,14
  320 .prinatoftop
  330 CMP0,#127:CMPNE0,#8:MOVEQ0,#32:SUBs0,0,#32:BEQ printoftopspin:FNadr(3,"screencopy+65536",1)
  340  ADD0,3,0,LSL#8:FNadr(3,"screencopy",1):MOV11,#&10C0:LDMIA11,{11}:ADD11,11,1:ADD1,3,1
  350  RSB2,2,#0:ADD0,0,2,LSL#4:FNadr(5,"prontl",0):ADD2,2,2,LSL#3:ADD15,5,2,LSL#2:DCD0
  360 .printoftopspin
  370  CMP2,#2:MOVGES15,14
  380  FNadr(3,"screencopy",1):MOV11,#&10C0:LDMIA11,{11}:ADD11,11,1:ADD1,3,1
  390   LDMIA1!,{3-6}:STMIA11!,{3-6}:ADD1,1,#256-16:ADD11,11,#256-16:LDMIA1!,{3-6}:STMIA11!,{3-6}
  400  MOVS15,14
  410 .prinatofbot
  420 CMP0,#127:CMPNE0,#8:MOVEQ0,#32:SUBS0,0,#32:BEQ prinatofbotsp
  430 FNadr(3,"screencopy+65536",1):ADD0,3,0,LSL#8:FNadr(3,"screencopy",1):MOV11,#&10C0:LDMIA11,{11}:ADD11,11,1:ADD1,3,1:SUB6,2,#240:ADD1,1,2,LSL#8:ADD11,11,2,LSL#8:ADD6,6,6,LSL#3:FNadr(5,"prontl",0):ADD15,5,6,LSL#2:DCD0
  440 .prinatofbotsp:CMP2,#256:MOVEQ15,14:FNadr(3,"screencopy",1):MOV11,#&10C0:LDMIA11,{11}
  450  ADD11,11,1:ADD1,3,1:CMP2,#255:BNE prinatspin
  460   ADD1,1,#255<<8:ADD11,11,#255<<8:LDMIA1!,{3-6}:STMIA11!,{3-6}:MOVS15,14
  470   .prinatspin:ADD1,1,2,LSL#8:ADD11,11,2,LSL#8:LDMIA1!,{3-6}:STMIA11!,{3-6}:ADD1,1,#256-16
  480    ADD11,11,#256-16:LDMIA1!,{3-6}:STMIA11!,{3-6}:MOVS15,14
  490 .scrolerposn:DCD1
  500 .scroler:STMFD 13!,{14}:FNadr(12,"texat",1):.manl:MOV11,#16:.pormatlp
  510 STMFD 13!,{12}:MOV1,#16:SUB2,11,#16:MOV10,#14:.toplap:LDRB0,[12],#1:STMFD 13!,{0-2,10-12}:BL prinatoftop:LDMFD 13!,{0-2,10-12}:CMP0,#127:SUBEQ1,1,#8:ADD1,1,#16:SUBS 10,10,#1:BNE toplap
  520 MOV9,#15:MOV2,11:.midlapa:MOV1,#16:MOV10,#14:.midlap:LDRB0,[12],#1:STMFD 13!,{0-2,9-12}:BL prinat:LDMFD 13!,{0-2,9-12}:CMP0,#127:SUBEQ1,1,#8:ADD1,1,#16:SUBS 10,10,#1:BNE midlap:ADD2,2,#16:SUBS9,9,#1:BNE midlapa
  530 MOV1,#16:ADD2,11,#240:MOV10,#14:.botlap:LDRB0,[12],#1:STMFD 13!,{0-2,10-12}:BL prinatofbot:LDMFD 13!,{0-2,10-12}:CMP0,#127:SUBEQ1,1,#8:ADD1,1,#16:SUBS 10,10,#1:BNE botlap
  540 LDMFD13!,{12}:STMFD13!,{0-12}:MOV0,#19:SWI "OS_Byte":MOV0,#113:LDR1,scrolerposn:SWI "OS_Byte":MOV0,#112:LDR1,scrolerposn:EOR1,1,#3:STR1,scrolerposn:SWI "OS_Byte":LDMFD 13!,{0-12}
  550 STMFD13!,{0-12,14}:MOV0,#129:MVN1,#98:MOV2,#255:SWI "OS_Byte":AND3,1,2
  560 MOV0,#129:MVN1,#73:MOV2,#255:SWI "OS_Byte":AND2,1,2:CMP3,#255:CMPNE2,#255:LDMEQFD13!,{0-12,14}:BEQ finainst
  570 MOV0,#129:MVN1,#9:MOV2,#255:SWI "OS_Byte":AND3,1,2:CMP3,#255:LDMFD13!,{0-12,14}:BEQ finainst
  580 SUBS11,11,#1:BNE pormatlp:ADD12,12,#14:LDRB0,[12,#14*16]:MOVS0,0:BNE manl:.finainst
  590 LDMFD 13!,{15}^
  600 
  610 .charas:FNalfi("<Tetris$Dir>Data.Chars")
  620 .screncopy:FNalfi("<Tetris$Dir>Data.Agl")
  630 
  640 .texat:EQUS STRING$(16*14," ")
  650 ]RESTORE +2:REPEATREAD A$:C$=STRING$((LENA$)MOD2,CHR$127):B$=STRING$((14-LENA$)/2," ")+C$+A$+STRING$((14-LENA$)/2," "):[OPTpass:EQUS B$:]UNTILA$="":[OPTpass
  660 EQUS STRING$(16*14," "):DCD0
  670 ]=0
  680 DATASICK," ",present," ","TERTIS."," "," ",SICK are the,Slightly,Intelligent,Crazy,"Rosebi;"," ",Rosebi being,the plural of,"Rosebush."," "," "
  690 DATASICK are," ",Merlin Hughes,Andrew Block,Conrad Hughes," "," "," ",Slide pieces,left and right,and use drop,to complete a,horizontal,"line."," "," ",Drop several,lines to go,"up a level."," "," ",Progressive,levels are,faster and,harder.
  700 DATA" "," ",Watch out for,bonus levi and,certain extras,on later,"levels..."," "," ",Click on the,question mark,to choose,"the options."," "," ",Press SPACE,on the title,screen to ,play the game.," "," "
  710 DATAPress 'X',on the title,screen to,start on,a later,level.," "," "
  720 DATA***,f1 - Pause,f2 - Music,f3 - Sound,"f4 - Next ","f6 - Skill"," f7 - Vol <<"," f8 - Vol >>","f12 - Quit  ","Esc - Quit  ",***," "," "," "
  730 DATA"Mega-Ta-Muchly","to"," ","Simon Rooney","&","Sonia Murphy"," ","for all their","help."
  740 DATA" "," ","Have fun."," "," "
  750 DATA"SICK.","We came.","We saw.",We went away,"again.",""
