   10 REM>Tetris4
   20 *Set Tertis$Dir adfs::Bananaland.$.Tetris.
   30 ONERRORONERROROFF:ERRORERR,REPORT$+" at line "+STR$ERL
   40 DIM ALLCODE 810000
   50 
   60 LIBRARY"%.LongUtils"
   70 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.StaFN"
   80 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.InitLib"
   90 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.InstrctLib"
  100 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.MusicLib"
  110 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.ScoreLib"
  120 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.TetrisLib"
  130 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.ThreeDLib"
  140 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.LZ77DecX"
  150 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.DeskWork"
  160 LIBRARY"adfs::Bananaland.$.Tetris.Libraries.AllTimeLib"
  170 
  180 BASECODE=&8100+124668:ALLCODE=BASECODE
  190 P%=BASECODE+600032
  200 [OPT2:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:.temlp:STMIA0!,{2-5}:SUBS1,1,#16:BGT temlp:MOVS15,14:]
  210 A%=BASECODE:B%=600000:CALLBASECODE+600032
  220 
  230 amazingeffect=0
  240 NOV2=12
  250 delay=8:rep=2
  260 BC=11
  270 textskip=1
  280 sineskip=1
  290 
  300 SYS "OS_File",17,"<Tertis$Dir>Compress.SpriteDatA"TO,,,,LEW%
  310 
  320 memcode=330000
  330 
  340 PROCINIT2
  350 DETAILS=FNdim(32*NOD+128):CODE2=FNdim(1168):code=FNdim(memcode):DATTHING=FNdim(4284):PNTRS=FNdim(8*18):VOLS=FNdim(8*18):CNTRS=FNdim(8*18):RETAD=FNdim(8*18):DIMADR%(255),STTHING(NOV2)
  360 PROCwigguswiggum
  370 PROCxzdkjhds
  380 FORpass=0TO2STEP2
  390 P%=code
  400 [OPTpass
  410 FNdecompress
  420 FNalltimelib
  430 
  440 .chekhiscores
  450 STMFD13!,{14}
  460  FNadr(0,"hinos",1):MOV 1,#204/4:MOV 3,#0:MOV 4,#0
  470  .checsl:LDMIA 0!,{5}:EOR 3,3,5:ADD 4,4,5:SUBS 1,1,#1:BNE checsl
  480  EOR 5,3,4:ADD 6,3,4:LDMIA 0!,{7-10}:CMP 3,7:CMPEQ 4,8:CMPEQ 5,9:CMPEQ 6,10:BEQ chok
  490   SWI 256+7:FNadr(0,"defaulthis",1):FNadr(1,"hinos",1):MOV2,#204
  500   .resethis:LDMIA0!,{3}:STMIA1!,{3}:SUBS2,2,#4:BNE resethis
  510   FNadr(0,"hinos",1):MOV 1,#204/4:MOV 3,#0:MOV 4,#0
  520   .checsl2:LDMIA 0!,{5}:EOR 3,3,5:ADD 4,4,5:SUBS 1,1,#1:BNE checsl2
  530   EOR 5,3,4:ADD 6,3,4:STMIA 0!,{3-6}
  540   MOV0,#10:FNadr(1,"strangsavescors",1):FNmov(2,"&FFD")
  550    FNadr(4,"hinos",1):ADD5,4,#endhiscores-hinos:SWI "XOS_File":SWIVS 256+7
  560  .chok
  570 LDMFD13!,{15}
  580 
  590 FNinitcode
  600 .printaletter15:STMFD 13!,{14}:SUB 0,0,#32:FNadr(3,"chardefs",1):ADD 0,3,0,LSL #8:MOV 3,#356:LDR 3,[3]:ADD 3,3,1:ADD 2,2,2,LSL #2:ADD 3,3,2,LSL #7:MOV 1,#16:.printletloop15:LDMIA 0!,{5-8}
  610 MOV 9,3:MOV 10,5:BL ballick13:ADD 9,3,#640*2:MOV 10,6:BL ballick13:ADD 9,3,#640*4:MOV 10,7:BL ballick13:ADD 9,3,#640*6:MOV 10,8:BL ballick13:ADD 3,3,#1:SUBS 1,1,#1:BNE printletloop15:LDMFD 13!,{15}
  620 .ballick13:ANDS12,10,#255:EORNE12,4,10:STRB 12,[9],#640:MOV 10,10,LSR #16:ANDS12,10,#255:EORNE12,4,10:STRB 12,[9],#640:MOVS 15,14
  630 .printingfidget:STMFD 13!,{14}:SUB 0,0,#32:FNadr(3,"smalchars",1):ADD0,0,0,LSL#1:ADD0,3,0,LSL#4:MOV 3,#356:LDMIA3,{3}:ADD3,3,#640:ADD3,3,#3:ADD 3,3,1:ADD 2,2,2,LSL #2:ADD 3,3,2,LSL #7:MOV 1,#6:.printletloop19
  640 MOV5,#7:.fanpransmanban:LDRB6,[0,5]:MOVS6,6:EORNE6,6,4:STRNEB6,[3,5]:SUBS5,5,#1:BPL fanpransmanban:ADD0,0,#8:ADD3,3,#640:SUBS1,1,#1:BNE printletloop19:LDMFD 13!,{15}
  650 .ballick:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10:STRB 12,[9,2]:STRB 12,[9],#320:ADD 11,11,#320:MOV 10,10,LSR #8:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10:STRB 12,[9,2]:STRB 12,[9],#320:ADD 11,11,#320
  660 MOV 10,10,LSR #8:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10:STRB 12,[9,2]:STRB 12,[9],#320:ADD 11,11,#320:MOV 10,10,LSR #8:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10:STRB 12,[9,2]:STRB 12,[9],#320:ADD 11,11,#320
  670 MOV 15,14
  680 .keybotable:FNalfi("<Tertis$Dir>Data.KeyTable")
  690 .pause
  700 STMFD 13!,{14}
  710 FNadr(1,"nexusedalways",1):STR0,[1]
  720 .pause1
  730 FNwt:SWI "OS_Byte"
  740 BL gauger
  750 MOV 0,#129
  760 MOV 2,#255
  770 MVN 1,#113
  780 SWI "OS_Byte"
  790 :AND 1,1,2
  800 CMP 1,#255
  810 BEQ pause1
  820 .pause2
  830 FNwt:SWI "OS_Byte"
  840 BL gauger
  850 MOV0,#129:MOV2,#255:MVN1,#29:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:LDMEQFD13!,{15}
  860 BL soufanornot
  870 MOV 0,#129
  880 MOV 2,#255
  890 MVN 1,#113
  900 SWI "OS_Byte"
  910 :AND 1,1,2
  920 CMP 1,#255
  930 BNE pause2
  940 .pause3
  950 FNwt:SWI "OS_Byte"
  960 BL gauger
  970 MOV 0,#129
  980 MOV 2,#255
  990 MVN 1,#113
 1000 SWI "OS_Byte"
 1010 :AND 1,1,2
 1020 CMP 1,#255
 1030 BEQ pause3
 1040 LDMFD 13!,{15}
 1050 .random
 1060 LDR1,BUFFER:EOR0,1,1,LSL#3:EOR0,0,0,ROR#17:STR0,BUFFER
 1070 MOV 15,14
 1080 .BUFFER
 1090 DCD TIME+RND OR&1482F
 1100 .shager:STMFD13!,{14}:FNwt:SWI "OS_Byte":BL startupin1:BL random:TST0,#16:AND0,0,#15:FNldr(2,"ogs",1):ADDEQ2,2,0:SUBNE2,2,0:MOVS2,2:RSBMI2,2,#0:CMP2,#162:RSBGT2,2,#324:FNadr(0,"ogs",1):STR2,[0]:ADD2,2,#452:MOV 0,#512:ADD0,0,#21
 1110 MOV 1,#166:MOV 3,#222:BL fgo
 1120 BL pointerspa
 1130 LDMFD13!,{15}^
 1140 .retgame:MOV 0,#15:SWI "OS_Byte":SWI 256+5:MOV 0,#1:MVN 1,#9:MOV 2,#&6100:ADD 2,2,#&3F:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":BL rwt:MOV 10,#476:MOV 11,#668:ADR 12,stnewlevel:BL printthan
 1150 MOV0,#15:SWI "OS_Byte"
 1160 .klaymore:BL shager:MOV1,#1:MOV2,#0:MOV0,#&81:SWI "OS_Byte":CMP1,#255:BEQ klaymore:CMP1,#13:BNE miffed
 1170 .atadmiffed:BL shager:MOV 0,#129:MOV 2,#255:MVN 1,#73:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:BEQ atadmiffed:B innewgame
 1180 .miffed:CMP1,#27:BEQ innewgame:MOV0,1:CMP 0,#ASC"0":BMI klaymore:CMP0,#58:BPL klaymore:STR0,bigbyt
 1190 STRB0,newstringpos:MOV 10,#476:MOV 11,#668-32:ADR12,newstringpos:BL printthan
 1200 BL rwt
 1210 .klaybeag:BL shager:MOV1,#1:MOV2,#0:MOV0,#&81:SWI "OS_Byte":CMP1,#255:BEQ klaybeag:MOV0,1:CMP 0,#13:BEQ smallklay:CMP0,#27:BEQ innewgame
 1220 CMP 0,#ASC"0":BMI klaybeag:CMP0,#58:BPL klaybeag:STR0,lilbyt:SUB0,0,#48:LDR1,bigbyt:SUB1,1,#48:ADD1,1,1,LSL#2
 1230 ADD0,0,1,LSL#1:FNadr(1,"newinlevl",1):STR0,[1]:B gambinopol:.smallklay:LDR0,bigbyt:SUB0,0,#48:FNadr(1,"newinlevl",1):STR0,[1]:.gambinopol
 1240 MOV 0,#1:MVN 1,#9:MOV 2,#&6100:ADD 2,2,#&3F:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control"
 1250 FNadr(0,"TUNE1",1):MOV 15,0:MOVNV 0,0:.stnewlevel:EQUS"WHAT LEVEL DO YOU WANT TO START ON?":DCB0:ALIGN
 1260 .bigbyt:DCD0:.lilbyt:DCD0:.newstringpos:EQUS"  ":DCB0:ALIGN
 1270 .redefks:STMFD 13!,{14}:MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control":FNredefinekeys:LDMFD 13!,{14}:B inhertostar
 1280 .butposexl:DCB1:DCB1:DCB1:DCB1:DCB1:DCB2:DCB3:DCB10:ALIGN:.newbuttdata:FNalfi("<Tertis$Dir>Data.NewButtDat")
 1290 .texter1:DCB208:DCB64:EQUS"CHOOSE OPTIONS":DCB255:.texter:DCB38:DCB82:EQUS"Choose new left key":DCB255:DCB38:DCB99:EQUS"Choose new right key":DCB255:DCB38:DCB116:EQUS"Choose new rotate key":DCB255:DCB38:DCB135
 1300 EQUS"Choose new drop key"
 1310 DCB255:DCB38:DCB150:EQUS"'Show next' on at start":DCB255:DCB72:DCB167:EQUS"Anticlockwise/Clockwise rotate":DCB255:DCB106:DCB184:EQUS"Skill level":DCB255:DCB0:DCB201:EQUS"Amazing effect":DCB255:DCB72:DCB218:EQUS"Save options"
 1320 DCB255:DCB164:DCB82:EQUS"Continuous":DCB255:DCB164:DCB99:EQUS"Alternative"
 1330 DCB255:DCB72:DCB235:EQUS"Done":DCB0:ALIGN:.texle:DCB38:DCB82:EQUS"CHOOSE NEW LEFT KEY":DCB255:ALIGN:.texri:DCB38:DCB99:EQUS"CHOOSE NEW RIGHT KEY":DCB255:ALIGN:.texro:DCB38:DCB116:EQUS"CHOOSE NEW ROTATE KEY":DCB255:ALIGN
 1340 .texdr:DCB38:DCB135:EQUS"CHOOSE NEW DROP KEY":DCB255:ALIGN:.posnleft:DCD0:DCD68:DCD255-(78+17*0)<<2:DCD255-(78+17*1)<<2:.posnright:DCD0:DCD68:DCD255-(78+17*1)<<2:DCD255-(78+17*2)<<2
 1350 .posnrot:DCD0:DCD68:DCD255-(78+17*2)<<2:DCD255-(78+17*3)<<2:.posndrop:DCD0:DCD68:DCD255-(78+17*3)<<2:DCD255-(78+17*4)<<2:.posn0:DCD0:DCD68:DCD255-(78+17*4)<<2:DCD255-(78+17*5)<<2:DCD defolnx:DCD 0:DCD -1:DCD78+4*17
 1360 .posn1:DCD0:DCD68:DCD255-(78+17*5)<<2:DCD255-(78+17*6)<<2:DCD direxn:DCD 1:DCD 34:DCD 78+5*17:.posn2:DCD68:DCD136:DCD255-(78+17*5)<<2:DCD255-(78+17*6)<<2:DCD direxn:DCD -1:DCD0:DCD78+5*17
 1370 .posn3:DCD0:DCD68:DCD255-(78+17*6)<<2:DCD255-(78+17*7)<<2:DCD skillev:DCD 1:DCD -1:DCD 78+6*17:.posn4:DCD68:DCD136:DCD255-(78+17*6)<<2:DCD255-(78+17*7)<<2:DCD skillev:DCD 2:DCD -1:DCD 78+6*17
 1380 .posn5:DCD136:DCD204:DCD255-(78+17*6)<<2:DCD255-(78+17*7)<<2:DCD skillev:DCD 3:DCD -1:DCD 78+6*17:.posn6:DCD0:DCD68:DCD255-(78+17*7)<<2:DCD255-(78+17*8)<<2:DCD amzangnefect:DCD 0:DCD -1:DCD 78+7*17
 1390 .posn7:DCD0:DCD136:DCD255-(78+17*8)<<2:DCD255-(78+17*9)<<2:.posn8:DCD0:DCD136:DCD255-(78+17*9)<<2:DCD255-(78+17*10)<<2
 1400 .posnco:DCD768:DCD904:DCD255-(78)<<2:DCD255-(78+17)<<2:.posnal:DCD768:DCD904:DCD255-(78+17)<<2:DCD255-(78+17*2)<<2
 1410 .prantredax:STMFD13!,{14}:FNadr(14,"texter",1):.loop1texter:LDRB1,[14],#1:MOVS1,1:MOVEQ1,#344:CMP1,#164:ADDEQ1,1,#300:LDRB2,[14],#1:.loop2texter:LDRB0,[14],#1:STMFD13!,{1-2,14}:MOV4,#76:BL printaletter15:LDMFD13!,{1-2,14}:ADD1,1,#16
 1420 LDRB0,[14]:MOVS0,0
 1430 BEQ fanished:CMP0,#255:ADDEQ14,14,#1:BNE loop2texter:B loop1texter:.fanished:LDMFD13!,{15}
 1440 .isitanewkey:TEQ3,#0:BNE inabitisitanewkey:LDR6,[10]:CMP0,6:BMI noynexk:LDR6,[10,#4]:CMP0,6:BPL noynexk:LDR6,[10,#8]:CMP1,6:BPL noynexk:LDR6,[10,#12]:CMP1,6:BMI noynexk
 1450 .inabitisitanewkey
 1460 STMFD13!,{0-12,14}:BL pratmanut:LDMFD13!,{0-12,14}
 1470 STMFD13!,{0-12,14}:MOV0,7:MOV1,8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt:MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control":LDMFD13!,{0-12,14}:.mollylives:SWI "OS_Mouse"
 1480 ANDS2,2,#4:BEQ imwatin:LDR6,[10]:CMP0,6:BMI imwatin:LDR6,[10,#4]:CMP0,6:BPL imwatin
 1490 LDR6,[10,#8]:CMP1,6:BPL imwatin:LDR6,[10,#12]:CMP1,6:BPL mollylives:.imwatin:MOV6,#8:STMFD13!,{0-12,14}:MOV0,7:MOV1,8:ORR8,6,6,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt:MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4
 1500 SWIEQ "Sound_Control":LDMFD13!,{0-12,14}:STMFD13!,{0-12,14}:BL pratmanut
 1510 LDMFD13!,{0-12,14}:STMFD13!,{0-11,14}
 1520 BL rwt2:.zoobyle:MOV 12,#0:.hoobyle:STMFD 13!,{12}:MOV 0,#129:MOV 2,#255:MVN 1,12:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:LDMFD 13!,{12}:BEQ gotleft:ADD 12,12,#1:CMP 12,#128:BNE hoobyle:B zoobyle:.gotleft:LDMFD13!,{0-11,14}:MVN 0,12
 1530 STMFD13!,{0-12,14}:STR0,[9]:MOV0,7:MOV1,8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt:MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control":BL rwt2:LDMFD13!,{0-12,14}:MOV0,7:MOV1,8
 1540 STMFD13!,{14}:MOV8,#0:BL prantnewbutt:MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control":BL prantredax:BL pingcrosby:SWI "OS_Mouse":LDMFD13!,{14}
 1550 MOV3,#1
 1560 .noynexk:MOVS15,14
 1570 .isthistheone:LDR9,[10]:CMP0,9:BMI noynex:LDR9,[10,#4]:CMP0,9:BPL noynex:LDR9,[10,#8]:CMP1,9:BPL noynex:LDR9,[10,#12]:CMP1,9:BMI noynex
 1580 STMFD13!,{0-12,14}:MOV8,#0:LDR0,[10,#24]:LDR1,[10,#28]:MOVS0,0:BLPL prantnewbutt:MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control":LDMFD13!,{0-12,14}:MOV0,7:MOV1,8:STMFD13!,{0-12,14}:MOV8,#119
 1590 ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
 1600 LDMFD13!,{0-12,14}:.mollymalone:SWI "OS_Mouse":ANDS2,2,#4:BEQ mollyisok:LDR9,[10]:CMP0,9:BMI mollydied:LDR9,[10,#4]:CMP0,9:BPL mollydied:LDR9,[10,#8]:CMP1,9:BPL mollydied:LDR9,[10,#12]:CMP1,9:BMI mollydied:B mollymalone:.mollydied
 1610 FNredeftem
 1620 .ogs:DCD100
 1630 .sa:MOV0,#10:FNadr(1,"saSTR",1):FNmov(2,"&FFD"):FNadr(4,"dropkey",1):ADD5,4,#endkes-dropkey:SWI "XOS_File":SWIVS 256+7:B bakfomsa
 1640 .rwt:STMFD 13!,{14}:.redlp
 1650 BL shager
 1660 MOV 12,#0:.hooby:STMFD 13!,{12}:MOV 0,#129:MOV 2,#255:MVN 1,12:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:LDMFD 13!,{12}:BEQ redlp:ADDNE 12,12,#1:CMP 12,#128:BNE hooby:LDMFD 13!,{15}
 1670 LDMFD 13!,{15}
 1680 .spacques:DCD 0
 1690 DCB0:DCB0:DCB0:.pognog:DCB3:.pognom:DCW 1180:DCW 962:DCD0:DCD0:.renom:DCW 1180:DCW 962
 1700 ALIGN:DCB0:DCB0:DCB0:.pognoy:DCB3:.pognomy:DCW 1180:DCW 962:DCD0:DCD0
 1710 ALIGN
 1720 .spacounter:DCD25
 1730 .op1op:DCD0:.op2op:DCD0
 1740 .pointerspa
 1750 SWI "OS_Mouse":MOVS2,2:MOVNE4,#25:STRNE4,spacounter:MOVNES15,14:LDR2,op1op:LDR3,op2op:LDR5,renom:MOV6,5,ASR#16:MOV5,5,LSL#16:MOV5,5,ASR#16
 1760 LDR4,spacounter:CMP0,5:CMPEQ1,6:MOVEQ4,#25:MOVS4,4:BLE winglebotle:CMP0,2:CMPEQ1,3:SUBEQ4,4,#1:MOVNE4,#25:CMP0,5:CMPEQ1,6:MOVEQ4,#25:STR4,spacounter:MOVS4,4:BGT mangleop:.winglebotle
 1770 SUB7,5,0:SUB8,6,1:ADD0,0,7,ASR#3:ADD1,1,8,ASR#3:CMP5,0:SUBMI0,0,#1:ADDGT0,0,#1:CMP6,1:SUBMI1,1,#1:ADDGT1,1,#1:.mangleop:STR0,op1op:STR1,op2op:ORR0,0,1,LSL#16:STR0,pognomy:MOV0,#21:ADR1,pognoy:SWI "OS_Word"
 1780 MOVS15,14
 1790 .startup
 1800 STMFD 13!,{14}
 1810 .inhertostar
 1820 MOV0,#356:LDMIA0,{0}:MOV1,#163840/4/8/4:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:MOV9,2:.mainclrlplplp:STMIA0!,{2-9}:STMIA0!,{2-9}:STMIA0!,{2-9}:STMIA0!,{2-9}:SUBS1,1,#1:BNE mainclrlplplp
 1830 SWI 256+22:SWI 256+15:SWI "OS_RemoveCursors"
 1840 MOV0,#0:SWI "XEnhancer_Clock"
 1841 MOV 0,#106
 1850 MOV 1,#1
 1860 SWI "OS_Byte"
 1870 LDR0,renom:STR0,pognom
 1880 MOV 0,#21:FNadr(1,"poyner",1):SWI "OS_Word"
 1890 MOV 0,#21:FNadr(1,"pognog",1):SWI "OS_Word"
 1900 SWI 256+19:SWI 256+1:SWI 256+25:SWI 256+15*16:SWI 256+3*16:SWI 256+3*16
 1910 SWI 256+19:SWI 256+2:SWI 256+25:SWI 256+13*16:SWI 256+13*16:SWI 256+13*16
 1920 SWI 256+19:SWI 256+3:SWI 256+25:SWI 256+9*16:SWI 256+9*16:SWI 256+9*16
 1930 FNadr(0,"numabb",1):MOV 2,#7:MOV 3,#32:.jhsdlkh:STRB 3,[1,2]:STRB 3,[0,2]:SUBS 2,2,#1:BNE jhsdlkh
 1940 FNadr(0,"numaa",1):FNadr(1,"numac",1):MOV 3,#32:STRB 3,[1,#1]:STRB 3,[0,#1]
 1950 MOV2,#356:LDMIA2,{2}:FNadr(0,"startscr",1):BL decompress
 1960 MOV1,#356:LDMIA1,{1}:ADD 1,1,#640*160:ADD1,1,#432:FNadr(0,"startbit",1):MOV 2,#68:.grintitloop2
 1970 LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:ADD 1,1,#640-5*4*10:SUBS 2,2,#1:BNE grintitloop2
 1980 MOV 0,#255:STR 0,spacques
 1990 MOV0,#&600:STR0,instcont
 2000 .mainlp
 2010 LDR0,instcont:SUBS0,0,#1:STR0,instcont:BMI instructo
 2020 FNwt:SWI "OS_Byte"
 2030 BL startupin1
 2040 BL random:TST0,#16:AND0,0,#15:LDR2,ogs:ADDEQ2,2,0:SUBNE2,2,0:MOVS2,2:RSBMI2,2,#0:CMP2,#162:RSBGT2,2,#324
 2050 STR2,ogs:ADD2,2,#452
 2060 MOV 0,#512:ADD0,0,#21:MOV 1,#166:MOV 3,#222:BL fgo
 2070 BL soufanornot
 2080 BL pointerspa
 2090 MOV 0,#129:MOV 2,#255:MVN 1,#98:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:MOVNE 0,#0:STRNE 0,spacques:BNE voguemul:LDR0,spacques:MOVS0,0:BEQ spacgam:.voguemul
 2100 MOV 0,#129:MOV 2,#255:MVN 1,#66:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:BNE huptyretgame:LDR0,contin:MOVS0,0:BNE retgame:.huptyretgame
 2110 MOV 0,#129:MOV 2,#255:MVN 1,#104:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:BNE huptyoptions:B redefks:.huptyoptions
 2120 MVN1,#9:MOV2,#255:MOV0,#129:SWI "OS_Byte":AND3,1,2
 2130 CMP3,#255
 2140 BNE closetomainlp
 2150 MOV0,#&600:STR0,instcont
 2160 MOV11,#50:.unbuffer:SWI "OS_Mouse":SUBS11,11,#1:BNE unbuffer
 2170 CMP1,#584:BMI shagthis:CMP 1,#736:BPL shagthis:CMP 0,#416:BPL shagthis:B spacgam:.shagthis
 2180 CMP1,#384:BMI shagthis2:CMP 1,#528:BPL shagthis2:CMP 0,#1136:BMI shagthis2:B redefks:B inhertostar:.shagthis2
 2190 CMP1,#584:BMI shagthis3:CMP 1,#736:BPL shagthis3:CMP 0,#1136:BMI shagthis3:LDR0,contin:MOVS0,0:BNE retgame:.shagthis3
 2200 CMP0,#568:BMI shagthis4:CMP 0,#720:BPL shagthis4:CMP 1,#150:BPL shagthis4:B quitgame:.shagthis4
 2210 .closetomainlp
 2220 MOV0,#129:MOV2,#255:MVN1,#16:SWI "OS_Byte":AND1,1,2:CMP1,#255:BNE mainlp
 2230 .qutegamelp:MOV0,#129:MOV2,#255:MVN1,#16:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ qutegamelp
 2240 .quitgame
 2250 MOV0,#13:MOV1,#4:SWI "OS_Byte"
 2260 MOV0,#&10:FNadr(1,"VIDDLEWIDDLE",1):MOV2,#123:SWI "XOS_Release"
 2270 FNldr(0,"intoconfigure",0):MOV1,#0:MOV2,1:MOV3,1:MOV4,1:MOV5,1:MOV6,1:SWI "Sound_Configure"
 2280 BL loadattatchedvoices
 2290 FNldr(0,"intoenable",0):SWI "Sound_Enable"
 2300 FNldr(0,"intotuning",0):SWI "Sound_Tuning"
 2340 MOV0,#19:MOV3,#10:.quitlpsd:SWI "OS_Byte":SUBS3,3,#1:BNE quitlpsd
 2350 MOV12,#&8100:MOV11,#0:.moduldenit:LDR R10,[R12,R11,LSL #2]:ADD R1,R10,R12:ADD1,1,#28:MOV R0,#4:SWI "OS_Module":ADD R11,R11,#1:CMP R11,#9:BNE moduldenit
 2360 FNldr(0,"intovolume",0):SWI "Sound_Volume"
 2370 MOV0,#200:FNldr(1,"intofx200",0):MOV2,#0:SWI "OS_Byte"
 2380 MOV0,#229:FNldr(1,"intofx229",0):MOV2,#0:SWI "OS_Byte"
 2390 MOV0,#4:FNldr(1,"intofx4",0):SWI "OS_Byte"
 2400 MOV0,#15:MOV1,#1:SWI "OS_Byte"
 2410 FNadr(0,"r13storeyworey",1):LDMIA0,{13,15}^
 2430 .spacgam
 2440 MOV0,#0:STR0,newinlevl
 2450 FNadr(0,"TUNE1",1)
 2460 MOV 15,0
 2470 MOV 0,0
 2480 .instcont:DCD0
 2490 .newinlevl:DCD0
 2500 .soufanornot:STMFD 13!,{14}:MOV 0,#129:MOV 2,#255:MVN 1,#114:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:MOVNE 0,#0:FNadr(1,"souques",1):STRNE 0,[1]:BNE nosoun3:LDR 0,[1]:MOVS 0,0:BNE nosoun3:MOV 0,#255:STR 0,[1]
 2510 FNadr(1,"sounob",1):LDR 0,[1]:EOR 0,0,#255:STR 0,[1]:.nosoun3
 2520 MOV 0,#129:MOV 2,#255:MVN 1,#115:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:MOVNE 0,#0:FNadr(1,"sou2ques",1):STRNE 0,[1]:BNE nosoun23:LDR 0,[1]:MOVS 0,0:BNE nosoun23:MOV 0,#255:STR 0,[1]
 2530 FNadr(1,"soun2ob",1):LDR 0,[1]:EOR 0,0,#255:STR 0,[1]:.nosoun23
 2540 MOV0,#129:MOV2,#255:MVN1,#22:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumedownone
 2550  FNadr(1,"tetrisvolume",1):LDMIA1,{0}:SUBS2,0,#4:BMI notvolumedownone:STMIA1,{2}
 2560  TST0,#15:MOV0,2,ASR#4:SWIEQ "Sound_Volume":.notvolumedownone
 2570 MOV0,#129:MOV2,#255:MVN1,#118:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumeupone
 2580  FNadr(1,"tetrisvolume",1):LDMIA1,{0}:ADD0,0,#4:CMP0,#128<<4:BPL notvolumeupone:STMIA1,{0}
 2590  TST0,#15:MOV0,0,ASR#4:SWIEQ "Sound_Volume":.notvolumeupone
 2600 LDMFD 13!,{15}^
 2610 .backfromTUNE2
 2620 LDMFD 13!,{15}
 2630 .toodl
 2640 STMFD 13!,{14}:LDR 0,sc:FNadr(1,"todasc",1):LDR 2,[1,#36]:CMP 2,0:BPL zong
 2650 MOV0,#0:FNadr(1,"screencopyright",1):STMIA1,{0}
 2660 FNadr(0,"charas",1):FNadr(2,"screencopy",1):BL decompress
 2670 MOV 0,#112:MOV 1,#1:SWI "OS_Byte"
 2680 
 2690 FNadr(3,"yogorastr",1)
 2700 .strbloo
 2710  LDR 1,[3],#4:CMP1,#123:BEQ nostrbloo
 2720  LDR 2,[3],#4
 2730  .strfloo
 2740   LDRB 0,[3],#1:CMP0,#123:ADDEQ 3,3,#3:BEQ nostrfloo
 2750   STMFD 13!,{1-3}
 2760    MOV2,2,LSL#1:BL prinatar
 2770   LDMFD 13!,{1-3}
 2780   ADD 1,1,#16
 2790  B strfloo
 2800  .nostrfloo
 2810 B strbloo
 2820 .nostrbloo
 2830 
 2840 MOV 0,#112:MOV 1,#2:SWI "OS_Byte"
 2850 FNadr(3,"yogorastr",1)
 2860 .strblooQ
 2870  LDR 1,[3],#4:CMP1,#123:BEQ nostrblooQ
 2880  LDR 2,[3],#4
 2890  .strflooQ
 2900   LDRB 0,[3],#1:CMP0,#123:ADDEQ 3,3,#3:BEQ nostrflooQ
 2910   STMFD 13!,{1-3}
 2920    MOV2,2,LSL#1:BL prinatar
 2930   LDMFD 13!,{1-3}
 2940   ADD 1,1,#16
 2950  B strflooQ
 2960  .nostrflooQ
 2970 B strblooQ
 2980 .nostrblooQ
 2990 
 3000 MOV 0,#113:MOV 1,#1:SWI "OS_Byte"
 3010 MOV 0,#112:MOV 1,#1:SWI "OS_Byte"
 3020 BL MYHISCORE
 3030 MOV 0,#9:FNadr(2,"todasc",1):LDR 3,sc:FNadr(6,"namtod",1):ADD 6,6,#3*9:STR 3,[2,0,LSL #2]:STRB 11,[6]:MOV 12,11,LSR #8:STRB 12,[6,#1]:MOV 12,11,LSR #16:STRB 12,[6,#2]
 3040 .hoppydoppyploppysir:SUBS 0,0,#1:BMI nomelroetihw:LDR 4,[2,0,LSL #2]:CMP 4,3:BPL nomelroetihw:ADD 5,0,#1:STR 4,[2,5,LSL #2]:STR 3,[2,0,LSL #2]:LDRB 12,[6,#-3]:LDRB 10,[6,#-2]:LDRB 9,[6,#-1]
 3050 STRB 12,[6]:STRB 10,[6,#1]:STRB 9,[6,#2]:SUB 6,6,#3:STRB 11,[6]:MOV 12,11,LSR #8:STRB 12,[6,#1]:MOV 12,11,LSR #16:STRB 12,[6,#2]:B hoppydoppyploppysir:.nomelroetihw
 3060 .zong
 3070 MOV 0,#113:MOV 1,#1:SWI "OS_Byte":MOV 0,#112:MOV 1,#1:SWI "OS_Byte"
 3080 MOV 0,#0:STR 0,offset2:STR 0,offset2ish:STR 0,idealoffset:MOV 0,#616:STR 0,base:STR 0,idealbase:MOV 0,#408
 3090 STR 0,top:STR 0,idealtop:ADR 10,masknam:MOV 0,#102:SUB 0,0,#512:STR 0,[10,#8]:STR 0,[10,#20]:STR 0,[10,#32]
 3100 MOV 0,#11:ADD 0,0,0,LSL #8:ADD 0,0,0,LSL #16:MOV 1,#&10C0:LDR 1,[1]:MOV 2,#163840/4/8/4:MOV 3,0:MOV 4,0:MOV 5,0:MOV 6,0:MOV 7,0:MOV 8,0:MOV 9,0:.foonyoo
 3110 STMIA 1!,{0,3-9}:STMIA 1!,{0,3-9}:STMIA 1!,{0,3-9}:STMIA 1!,{0,3-9}:SUBS 2,2,#1:BNE foonyoo
 3120 FNwt:SWI "OS_Byte"
 3130 BL vingle:FNadr(7,"todasc",1):MOV 8,#17:MOV 9,#10:.aprolificsongwriter:LDMIA 7!,{0}:FNadr(1,"tempst",1):MOV 2,#6:STMFD 13!,{1,7-9}:SWI "OS_BinaryToDecimal":LDMFD 13!,{1,7-9}:MOV 6,#220:.pX2t:LDRB 0,[1],#1
 3140 STMFD 13!,{1,2,6-9}:MOV 1,6:MOV 2,8,LSR #1:MOV 4,#256:ADD 4,4,9,LSL#3:BL printaletter:LDMFD 13!,{1,2,6,7-9}:SUBS 2,2,#1:ADD 6,6,#16:BNE pX2t
 3150 RSB 0,9,#11:FNadr(1,"tempst",1):MOV 2,#2:STMFD 13!,{1,7-9}:SWI "OS_BinaryToDecimal":LDMFD 13!,{1,7-9}:MOV 6,#84:SUB 6,6,2,LSL #4:.pX3t:LDRB 0,[1],#1:STMFD 13!,{1,2,6-9}
 3160 MOV 1,6:MOV 2,8,LSR #1:MOV 4,#256:ADD 4,4,9,LSL#3:BL printaletter:LDMFD 13!,{1,2,6,7-9}:SUBS 2,2,#1:ADD 6,6,#16:BNE pX3t:STMFD 13!,{1,2,6-9}:MOV 0,#ASC":":MOV 1,6:MOV 2,8,LSR #1:MOV 4,#256
 3170 ADD 4,4,9,LSL#3:BL printaletter:LDMFD 13!,{1,2,6,7-9}:ADD 8,8,#51:SUBS 9,9,#1:BNE aprolificsongwriter
 3180 ADR 10,masknam:FNadr(11,"namtod",1):MOV 12,#10:MOV 9,#104:.thersoafr
 3190 LDRB 0,[11],#1:LDRB 1,[11],#1:LDRB 2,[11],#1:SUB 0,0,#65:SUB 1,1,#65:SUB 2,2,#65:STR 0,[10]:STR 1,[10,#12]:STR 2,[10,#24]
 3200 ADR 0,masknam:FNadr(1,"PORDER",1):MOV 2,#12*10/4/3:.zkjsdlkfw:LDMIA 0!,{3-5}:STMIA 1!,{3-5}:SUBS 2,2,#1:BNE zkjsdlkfw
 3210 STR 9,scoff:ADD 9,9,#51*320:MOV 0,#65536*5:BL fandzoonain:MOVS 0,0:BNE gan
 3220 LDR 0,[10,#8]:LDR 1,[10,#20]:LDR 2,[10,#32]:ADD 0,0,#204:ADD 1,1,#204:ADD 2,2,#204:STR 0,[10,#8]:STR 1,[10,#20]:STR 2,[10,#32]
 3230 LDR 0,idealtop:SUBS 0,0,#102:STRPL 0,idealtop:LDR 0,idealbase:ADD 0,0,#102:STRPL 0,idealbase:LDR 0,idealoffset:MOV 1,#51*320:ADDPL 0,0,1,LSR #4:MOVMI 0,#81920:STR 0,idealoffset
 3240 SUBS 12,12,#1:BNE thersoafr:MOV 12,#25:.lkjhg:FNwt:SWI "OS_Byte":SUBS 12,12,#1:BNE lkjhg:.gan
 3250 LDMFD 13!,{15}^
 3260 .bindle1:EQUS "<Tertis$Dir>Data.BindleTwo":=0:ALIGN
 3270 .bindle2:EQUS "<Tertis$Dir>Data.BindleOne":=0:ALIGN
 3280 .masknam:DCD 26:DCD-73*2:DCD -512+102
 3290 DCD 26:DCD0:DCD -512+102
 3300 DCD 26:DCD73*2:DCD -512+102
 3310 DCD 26:DCD0:DCD0: DCD 26:DCD0:DCD0: DCD 26:DCD0:DCD0: DCD 26:DCD0:DCD0: DCD 26:DCD0:DCD0: DCD 26:DCD0:DCD0: DCD 26:DCD0:DCD0
 3320 
 3330 .fandzoonain
 3340 STMFD 13!,{1-12,14}
 3350  STMFD13!,{0-4}:BL losekeys:LDMFD13!,{0-4}
 3360  FNadr(1,"DYOKERNABIT",1):STR 0,[1]
 3370  BL SETUPBEGS:MOV 9,#1:BL STOREOLD
 3380 
 3390 .LOOPMK2nam
 3400  BL UPDATE
 3410  CMP 7,#0:MOVEQ 0,#0:LDMEQFD 13!,{1-12,15}^
 3420  STMFD13!,{0-4}
 3430  MOV0,#129:MOV1,#0:MOV2,1:SWI "OS_Byte":MOV4,1:SWI "OS_Mouse":TEQ4,#255:TEQEQ2,#0
 3440   LDMFD13!,{0-4}
 3450   MOVNE0,#255:LDMNEFD 13!,{1-12,15}^
 3460  FNwt:SWI "OS_Byte"
 3470   STMFD 13!,{0-12}:BL vingle:LDMFD 13!,{0-12}
 3480  BL zandelsc
 3490  BL STOREOLD
 3500  BL DONEWPLOTTING
 3510 B LOOPMK2nam
 3520 
 3530 FNvingl
 3540 .zandelsc:LDR 1,scoff:MOV 0,#356:LDR 0,[0]:ADD 0,0,1:MOV 1,#11:ORR 1,1,1,LSL #8:ORR 1,1,1,LSL #16:MOV 2,#51:MOV 3,1:MOV 4,1:MOV 5,1:MOV 6,1:MOV 7,1:MOV 8,1:MOV 9,1:MOV 10,1:MOV 11,1:MOV 12,1
 3550 .zandelscl:STMIA 0!,{1,3-12}:STMIA 0!,{1,3-12}:STMIA 0!,{1,3-7}:ADD 0,0,#320-28*4:SUBS 2,2,#1:BNE zandelscl
 3560 MOVS15,14
 3570 .scoff:DCD 0
 3580 .hiscores:STMFD 13!,{14}
 3590 SWI 256+19:SWI 256+0:SWI 256+24:SWI 256+48:SWI 256+48:SWI 256+7*16
 3600 BL losekeys
 3610 MOV 0,#11:MOV 1,#81920/1024:MOV 2,#81920:MOV 3,#256:ADD 3,3,#11:MOV 4,#0:MOV 5,#356:LDR 5,[5]:ADD 7,5,#81920:.hilp:MOV 6,#1024:.hilp2:STRB 0,[5,4]:STRB 0,[7,4]:ADD 4,4,3
 3620 CMP 4,2:SUBPL 4,4,2:SUBS 6,6,#1:BNE hilp2
 3630 STMFD 13!,{0-7}
 3640 FNldr(0,"dontdothebluefade",1):MOVS0,0:BNE owaithilp:FNwt:SWI "OS_Byte":.owaithilp
 3650  MOV0,#129:MOV1,#0:MOV2,1:SWI "OS_Byte":MOV4,1:SWI "OS_Mouse":TEQ4,#255:TEQEQ2,#0
 3660  MOVNE0,#1:FNadr(1,"dontdothebluefade",1):STMNEIA1,{0}:LDMFD 13!,{0-7}
 3670  SUBS 1,1,#1:BNE hilp:.ohilp
 3680 BL losekeys:BL toodl
 3690 B kay:.dropkey:DCD-107:.leftkey:DCD-123:.rightkey:DCD-27:.rotkey:DCD-124:.direxn:DCD1:.defolnx:DCD 255:.amzangnefect:DCDamazingeffect<<14:.skillev:DCD2:.contin:DCD1:.alternate:DCD0:.endkes:.exmax:DCD0:.kay
 3700 BL losekeys
 3710 BL dothealltimehiscore
 3720 BL CODE2
 3730 LDMFD 13!,{15}
 3740 .sc:DCD0
 3750 FNdeffgo
 3760 .tempst:EQUS"           ":ALIGN
 3770 
 3780 .nextonoroff:STMFD 13!,{14}:LDRB 0,nex:EORS 0,0,#&FF:STRB 0,nex:BNE switchiton
 3790 BL replaceandysyoke
 3800 LDR0,newbrick:MOV0,0,LSL#2:FNadr(3,"spritedata",1):LDR4,[3,0,LSL #2]:ADD 3,3,4:MOV4,#356:LDMIA4,{4}:ADD4,4,#(263+28*320)AND&FF00:ADD4,4,#(263+28*320)AND&FF
 3810 CMP 0,#8:ADDPL4,4,#4:CMP0,#12:SUBMI 4,4,#12*320:CMP 0,#4:ADDEQ 4,4,#320*6:MOV 2,#96:MOV 10,#48:BL inheretodeletenext
 3820 LDMFD 13!,{15}
 3830 .nex:DCD0
 3840 .switchiton
 3850 MOV0,#&10C0:LDMIA0,{0}:FNadr(1,"screencopy",1):SUB1,1,0:ADD0,0,#240:ADD0,0,#88*320:ADD1,1,0:MOV2,#96:.kennethfiggis:LDMIA1!,{3-10}:STMIA0!,{3-10}:LDMIA1!,{3-10}:STMIA0!,{3-10}:LDMIA1!,{3-6}:STMIA0!,{3-6}:ADD0,0,#240:ADD1,1,#240
 3860 SUBS2,2,#1:BNE kennethfiggis
 3870 LDR0,newbrick:MOV0,0,LSL #2:FNadr(3,"spritedata",1):LDR4,[3,0,LSL #2]:ADD 3,3,4:MOV4,#356:LDMIA4,{4}:ADD4,4,#(263+28*320)AND&FF00:ADD4,4,#(263+28*320)AND&FF
 3880 CMP 0,#8:ADDPL4,4,#4:CMP 0,#12:SUBMI 4,4,#12*320:CMP 0,#4:ADDEQ 4,4,#320*6:MOV 2,#96:MOV 10,#48:BL inheretoprintnext
 3890 LDMFD 13!,{15}
 3900 .mynamestrang:EQUS"Thunk":DCB0:ALIGN
 3910 .r13storeyworey:DCD0:DCD0
 3920 .thatsincredibleandmaa:EQUS"<Tertis$Dir>Data.AllMods":=0:ALIGN
 3930 .thatsincredibleandall:EQUS"<Tertis$Dir>Data.FootBall":=0:ALIGN
 3960 .screencopyright:DCD0
 3970 .intovolume:DCD0:.tetrisvolume:DCD0:.intofx200:DCD0:.intofx229:DCD0:.intofx4:DCD0
 3980 .intoenable:DCD0:.intoconfigure:DCD0:.intotuning:DCD0
 3990 .game:.tetcodest
 4000 ADR0,r13storeyworey:STMIA0,{13,14}:TEQP 15,#0:MOVNV0,0
 4010 MOV13,#&8100:SUB13,13,#4:STMFD 13!,{14}
 4020 MOV0,#200:MOV1,#3:MOV2,#0:SWI "OS_Byte":STR1,intofx200
 4030 MOV0,#0:SWI "Sound_Volume":STR0,intovolume:MOV0,0,LSL#4:STR0,tetrisvolume
 4040 MOV0,#1:SWI "Sound_Enable":STR0,intoenable:MOV0,#0:SWI "Sound_Tuning":STR0,intotuning
 4050 BL saveattatchedvoices
 4100 
 4110 MOV0,#16:ADR1,thatsincredibleandmaa:FNadr(2,"screencopy",1):MOV3,#0:SWI "XOS_File":SWIVS 256+7
 4120  FNadr(0,"screencopy",1):MOV2,#&8100:BL decompress
 4130 
 4140 MOV0,#8:MOV1,#0:MOV2,#0:MOV3,#0:MOV4,3:SWI "Sound_Configure":STR0,intoconfigure
 4150  MOV12,#&8100:MOV11,#0:.modulinit:LDR R10,[R12,R11,LSL #2]:ADD R1,R10,R12:MOV R0,#10
 4160  SWI "XOS_Module":ADD R11,R11,#1:CMP R11,#9:BNE modulinit
 4170 
 4180 MOV0,#&10:FNadr(1,"VIDDLEWIDDLE",1):MOV2,#123:SWI "OS_Claim"
 4190  MOV0,#2:SWI "Sound_Enable":BL TUNE2bkp:MOV0,#14:MOV1,#4:SWI "OS_Byte"
 4200 
 4210 MOV0,#&10C:LDMIA0,{0}:ADD0,0,#&14000000:ADD0,0,#&3A0000:ADD0,0,#&4800:ADD0,0,#&2F
 4220  FNadr(1,"BUFFER",1):STR0,[1]:MOV 0,#229:MOV 1,#1:MOV2,#0:SWI "OS_Byte":STR1,intofx229
 4230  MOV0,#4:MOV1,#1:SWI "OS_Byte":STR1,intofx4
 4240 
 4250 MOV0,#16:FNadr(1,"keyslo",1):FNadr(2,"dropkey",1):MOV3,#0:SWI "XOS_File":SWIVS 256+7
 4260 MOV0,#16:FNadr(1,"hisclo",1):FNadr(2,"hinos",1):MOV3,#0:SWI "XOS_File":SWIVS 256+7
 4270  BL chekhiscores
 4280 
 4290 LDR0,alternate:MOVS0,0:BNE munch:FNadr(0,"mangroves",1):MOV1,#0:STRB1,[0,#255]:MOV1,#1:STRB1,[0,#215]:MOV1,#2:STRB1,[0,#223]:MOV1,#3:STRB1,[0,#219]:MOV1,#4:STRB1,[0,#251]:MOV1,#5:STRB1,[0,#243]:MOV1,#6:STRB1,[0,#247]
 4300 FNadr(0,"bindle1",1):B nunch:.munch:FNadr(0,"mangroves",1):MOV1,#255:STRB1,[0,#255]:STRB1,[0,#215]:STRB1,[0,#223]:STRB1,[0,#219]:STRB1,[0,#251]:STRB1,[0,#243]:STRB1,[0,#247]:FNadr(0,"bindle2",1):.nunch:BL loadbindles
 4310 
 4320 MOV0,#19:SWI "OS_Byte":SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
 4321  MOV0,#0:SWI "XEnhancer_Clock"
 4330  MOV0,#16:ADR1,thatsincredibleandall:FNadr(2,"screencopy",1):MOV3,#0:SWI "XOS_File":SWIVS 256+7
 4340  FNadr(0,"screencopy",1):MOV2,#356:LDMIA2,{2}:ADD2,2,#81920:BL decompress
 4350  MOV0,#19:SWI "OS_Byte":SWI 256+19:SWI 256+0:SWI 256+24:SWI 256+48:SWI 256+48:SWI 256+7*16
 4360  MOV0,#356:LDMIA0,{0}:ADD1,0,#81920:MOV2,#81920/4/8
 4370   .zoodeccoplp:LDMIA1!,{3-10}:STMIA0!,{3-10}:SUBS2,2,#1:BNE zoodeccoplp
 4380  BL zootitel
 4390 
 4400 MOV 0,#1:FNadr(1,"mynamestrang",0):SWI "Sound_AttachNamedVoice"
 4410 MOV 0,#8:FNadr(1,"mynamestrang",0):SWI "Sound_AttachNamedVoice"
 4420 ADR14,innewgame:B thingi
 4430 
 4440 .Ni:DCD0
 4450 .Nj:DCD0
 4460 .timeps:DCD0:.timer:DCD0:.timel:DCD0:.speed:DCD8:.speedweed:DCD0:.level:DCD0:.colwordagin:DCD &0A0A0A0A
 4470 .ps:DCD0
 4480 .newbrick:DCD0
 4490 .brick:DCD0
 4500 .x:DCD0
 4510 .y:DCD0
 4520 .ox:DCD0:.oy:DCD0:.op:DCD0
 4530 .bricks:DCD0:DCD0:DCD0:DCD0:DCD0:DCD0:DCD0
 4540 .wagbot:DCD 0
 4550 .dskk:DCD0
 4560 .fadskil:DCD0
 4570 .ingamnall:DCD 0
 4580 .nexusednow:DCD0
 4590 .nexusedalways:DCD0
 4600 
 4610 .innewgame
 4620 FNldr(0,"defolnx",1):STR0,nex:MOV0,#1:STR0,dropusedalot:STR0,dropusedmuchly
 4630 BL startup
 4640 FNldr(0,"maxlevl",1):STR0,exmax
 4650 LDR0,screencopyright:MOVS0,0:BNE nodecompactscreencopy
 4660 FNadr(0,"gamescdat",1):FNadr(2,"screencopy",1):BL decompress:MOV0,#1:STR0,screencopyright
 4670 .nodecompactscreencopy
 4680 SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
 4681 MOV0,#0:SWI "XEnhancer_Clock"
 4690 MOV 0,#356:LDR 0,[0]:FNadr(1,"screencopy",1):MOV 2,#81920/40:.ziple:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:SUBS 2,2,#1:BNE ziple
 4700 MOV 0,#0:STR 0,sc
 4710 FNadr(1,"lines",1):STMIA1,{0}
 4720 STR 0,bricks:STR 0,bricks+4:STR 0,bricks+8
 4730  STR 0,bricks+12:STR 0,bricks+16:STR 0,bricks+20:STR 0,bricks+24
 4740 STR 0,speed
 4750 FNldr(1,"newinlevl",1):FNldr(2,"maxlevl",1):CMP1,2:MOVPL1,2:STR1,level
 4760 MOVS0,1:BEQ levelzeroman
 4770 FNadr(1,"varspeeds",1):FNldr(2,"level",1):LDRB1,[1,2]
 4780 FNldr(2,"skillev",1):CMP2,#1:MOVEQ1,1,ASR#1:CMP2,#3:MOVEQ1,1,LSL#1:STR1,speed
 4790 .levelzeroman
 4800 LDR1,level
 4810 FNadr(0,"nobrix",1):LDR 0,[0,1,LSL#2]
 4820 STR 0,nolinesleft
 4830 BL clearscreen
 4840 .alsk:BL random:AND0,0,#7:CMP 0,#7:BEQ alsk:STR0,newbrick:BL SNGBEGSETUP
 4850 MOV0,#1:STR0,ingamnall:LDR 0,nolinesleft:BL printnolinesleft
 4860 MOV 0,#0
 4870 STR 0,sc
 4880 .gameloop1
 4890 FNldr(0,"skillev",1):STR0,fadskil
 4900 BL scorer
 4910 LDRB 0,nex:MOVS 0,0:BEQ nnxasdf
 4920 LDR0,level:MOVS0,0:BEQ nnxasdf
 4930 LDR0,newbrick:MOV0,0,LSL #2:FNadr(3,"spritedata",1):LDR4,[3,0,LSL #2]:ADD 3,3,4:MOV4,#356:LDMIA4,{4}:ADD4,4,#(263+28*320)AND&FF00:ADD4,4,#(263+28*320)AND&FF
 4940 CMP 0,#8:ADDPL4,4,#4:CMP0,#12:SUBMI4,4,#12*320:CMP 0,#4:ADDEQ 4,4,#320*6:MOV 2,#96:MOV 10,#48:BL inheretoprintnext
 4950 .nnxasdf
 4960 FNwt:SWI "OS_Byte"
 4970 MOV 0,#106:MOV 1,#0:SWI "OS_Byte"
 4980 FNadr(0,"levelfills",1):LDR 1,level:LDR 1,[0,1,LSL #2]:MOVS 1,1:BEQ nolevelfills2:ADD 12,0,1:.levelfilllop2:LDMIA 12!,{0-2}:MOVS 0,0:BMI nolevelfills2
 4990 STMFD 13!,{0-2,12}:BL printblock:LDMFD 13!,{0-2,12}:STMFD 13!,{0-2,12}:BL printblockextra:BL wooter:LDMFD 13!,{0-2,12}
 5000 MVN 3,#0:.loopdivby122:SUBS 1,1,#12:ADD 3,3,#1:BPL loopdivby122:MOV 1,3:BL dead:BL gotopausornot:B levelfilllop2:.nolevelfills2
 5010 MOV0,#0:STR0,nexusedalways
 5020 .gameloop
 5030 MOV0,#0:STR0,nexusednow
 5040 FNldr(0,"contin",1):MOVS0,0:BNE ncontin
 5050 LDR0,speed:LDR1,speedweed:ADD1,1,#1:ADD0,0,1,ASR#3:AND1,1,#7:STR1,speedweed:STR0,speed
 5060 MOV0,#1:STR0,nolinesleft:MOV0,#0:STR0,level:.ncontin
 5070 LDR 0,nolinesleft:MOVS 0,0:BLE upalevel
 5080 LDR 0,lines
 5090 MOV 1,#54
 5100 MOV 2,#54
 5110 BL thouprint
 5120 FNwt:SWI "OS_Byte"
 5130 LDR 0,level
 5140 MOV 1,#54
 5150 MOV 2,#38
 5160 FNldr(3,"contin",1):MOVS3,3:BLNE thouprint
 5170 LDR 0,newbrick
 5180 STMFD 13!,{0}
 5190 STR 0,brick
 5200 .gink:BL random:AND 0,0,#7:CMP 0,#7:BEQ gink:STR 0,newbrick
 5210 FNwt:SWI "OS_Byte"
 5220 LDR 0,brick
 5230 LDR1,newbrick:CMP0,1:BEQ theyarethesane
 5240 MOV 0,0,LSL #2
 5250 FNadr(3,"spritedata",1)
 5260 LDR 4,[3,0,LSL #2]
 5270 ADD 3,3,4
 5280 MOV4,#356:LDMIA4,{4}:ADD4,4,#(263+28*320)AND&FF00:ADD4,4,#(263+28*320)AND&FF
 5290 CMP 0,#8:ADDPL4,4,#4:CMP 0,#12:SUBMI 4,4,#12*320
 5300 CMP 0,#4:ADDEQ 4,4,#320*6
 5310 MOV 2,#96
 5320 MOV 10,#48
 5330 BL inheretodeletenext
 5340 .theyarethesane
 5350 MOV 0,#12*16
 5360 STR 0,oy
 5370 STR 0,y
 5380 MOV 0,#0
 5390 STR 0,op
 5400 STR 0,ps
 5410 MOV 0,#6
 5420 STR 0,ox
 5430 STR 0,x
 5440 LDRB 0,nex:MOVS 0,0:BEQ nnx
 5450 FNldr(0,"bonusques",1):MOVS0,0:BEQ yyx
 5460 LDR0,level:CMP0,#10:BMI yyx:BL replaceandysyoke:B nnx
 5470 .yyx
 5480 MOV0,#1:STR0,nexusednow
 5490 MOV0,#1:STR0,nexusedalways
 5500 LDR 0,newbrick
 5510 MOV 0,0,LSL #2
 5520 FNadr(3,"spritedata",1)
 5530 LDR 4,[3,0,LSL #2]
 5540 ADD 3,3,4
 5550 MOV4,#356:LDMIA4,{4}:ADD4,4,#(263+28*320)AND&FF00:ADD4,4,#(263+28*320)AND&FF
 5560 CMP 0,#8:ADDPL4,4,#4:CMP 0,#12:SUBMI 4,4,#12*320
 5570 CMP 0,#4:ADDEQ 4,4,#320*6
 5580 MOV 2,#96
 5590 MOV 10,#48
 5600 BL inheretoprintnext
 5610 .nnx
 5620 LDMFD 13!,{1}
 5630 LDR 0,newbrick:CMP 0,1:BLNE SNGBEGSETUP
 5640 LDR 0,ps
 5650 LDR 3,brick
 5660 ADD 0,0,3,LSL #2
 5670 LDR 1,x
 5680 LDR 2,y
 5690 MOV 2,2,LSR #4
 5700 BL checkblock
 5710 MOVS 0,0
 5720 BNE donngon
 5730 .inloop
 5740 FNldr(0,"bonusques",1):MOVS0,0:BEQ exrots:FNadr(0,"bonustimer",1):LDMIA0,{1}:SUBS1,1,#1:STR1,[0]:BPL gauge:MOV 0,#1:MVN 1,#11:MOV 2,#&5200:MOV 3,#254:FNldr(4,"soun2ob",0):MOVS 4,4:SWIEQ "Sound_Control":MOV12,#25:.gagle:FNwt
 5750 SWI "OS_Byte":SUBS12,12,#1:BNE gagle:B upalevel:.gauge
 5760 MOV0,#&10C0:LDMIA0,{0}:FNadr(2,"screencopy",1):SUB2,2,0:ADD0,0,#81920:SUB0,0,#8*320:ADD0,0,#12
 5770 MOV3,1,LSR#3:AND3,3,#63:ADD3,3,3,LSL#2:SUB0,0,3,LSL#6:MOV3,1,LSR#9:ADD3,3,3,LSL#2:ADD0,0,3,LSL#2:ADD2,2,0:LDMIA 2,{3-6}:STMIA0,{3-6}:FNldr(0,"skillev",1):CMP0,#3:BMI noexrots
 5780 .exrots
 5790 LDR0,level:FNadr(1,"effex",1):LDRB12,[0,1]
 5800 BL random
 5810 TST12,#1:BEQ nopossibladdabl:CMP 0,#254<<16:BLS addablock:.bakfromsumwere:.nopossibladdabl
 5820 BL random
 5830 TST12,#2:BEQ nopossibldelabl:CMP 0,#254<<17:BLS delablock:.bakfromsumweretoo:.nopossibldelabl
 5840 BL random
 5850 TST12,#4:BEQ nopossiblror:CMP 0,#254<<15:BHI bakfromsumwerenew:ANDS0,0,#1:BEQ rotlrite:BNE rotlleft:.bakfromsumwerenew:.nopossiblror
 5860 BL random
 5870 TST12,#8:BEQ nopossiblroo:CMP 0,#254<<16:BHI bakfromsumwereneo:ANDS0,0,#1:BEQ rotorite:BNE rotoleft:.bakfromsumwereneo:.nopossiblroo
 5880 BL random
 5890 TST12,#16:BEQ nopossibladdaro:CMP 0,#254<<15:BLS addaro:.bakfromsumwereelse:.nopossibladdaro
 5900 BL random
 5910 TST12,#32:BEQ nopossiblshiftcol:CMP 0,#254<<16:BHI nopossiblshiftcol:ANDS0,0,#1:BEQ shiftcolup:BNE shiftcoldn:.bakfromsumwereelseagnnew:.nopossiblshiftcol
 5920 .noexrots
 5930 BL gotopausornot
 5940 MOV 0,#129:MOV 2,#255:MVN 1,#29:SWI "OS_Byte":AND 3,1,2
 5950 MOV 0,#129:MOV 2,#255:MVN 1,#112:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:TEQNE3,#255:BEQ iquatit
 5960 MOV 0,#129:MOV 2,#255:MVN 1,#117:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:LDR3,dskk:MOVNE3,#0:MOVEQS3,3:BNE notatalldskk:FNadr(1,"skillev",1):LDR0,[1]:SUBS0,0,#1:STRGT0,[1]
 5970 BLE notatalldskk
 5980 MOV 0,#1:MVN 1,#9:MOV 2,#&7400:MOV 3,#254:FNldr(4,"soun2ob",0):MOVS 4,4:SWIEQ "Sound_Control"
 5990 MOV3,#255:.notatalldskk:STR3,dskk
 6000 MOV 0,#129
 6010 MOV 2,#255
 6020 FNldr(1,"rotkey",1)
 6030 SWI "OS_Byte"
 6040 :AND 1,1,2
 6050 CMP 1,#255
 6060 BNE notrotate
 6070 LDR 0,ps
 6080 LDR 1,x
 6090 LDR 2,y
 6100 MOV 2,2,LSR #4
 6110 FNldr(3,"direxn",1):ADD0,0,3
 6120 :AND 0,0,#3
 6130 LDR 3,brick
 6140 ADD 0,0,3,LSL #2
 6150 BL checkblock
 6160 MOVS 0,0
 6170 BNE notrotate
 6180 LDR 2,ps
 6190 FNldr(0,"direxn",1)
 6200 ADD2,2,0
 6210 :AND 2,2,#3
 6220 LDR 0,timeps
 6230 MOVS 0,0
 6240 STREQ 2,ps
 6250 MOV 0,#25
 6260 STR 0,timeps
 6270 B donerotatin
 6280 .notrotate
 6290 MOV 0,#0
 6300 STR 0,timeps
 6310 .donerotatin
 6320 
 6330 MOV 0,#129:MOV 2,#255:FNldr(1,"rightkey",1):SWI "OS_Byte":AND 3,1,2
 6340 
 6350 MOV 2,#255:FNldr(1,"leftkey",1):SWI "OS_Byte":AND 1,1,2:AND 1,1,3:CMP 1,#255
 6360  BEQ doneleftin
 6370 
 6380 CMP 3,#255:BNE notright:LDR 0,timer:SUBS 0,0,#1:STR 0,timer:BGT donerightin
 6390  LDR 0,ps:LDR 1,x:LDR 2,y:MOV 2,2,LSR #4:ADD 1,1,#1:LDR 3,brick:ADD 0,0,3,LSL #2:BL checkblock
 6400   MOVS 0,0:BNE notright
 6410  LDR 2,x:ADD 2,2,#1:LDR 0,timer:MOVS 0,0:STR 2,x:MOVMI 0,#delay:MOVEQ 0,#rep:STR 0,timer
 6420  B donerightin
 6430 .notright:MOV 0,#0:STR 0,timer
 6440 .donerightin
 6450 
 6460 MOV 0,#129:MOV 2,#255:FNldr(1,"leftkey",1):SWI "OS_Byte":AND 1,1,2:CMP 1,#255:BNE notleft
 6470 LDR 0,timel:SUBS 0,0,#1:STR 0,timel:BGT doneleftin
 6480  LDR 0,ps:LDR 1,x:LDR 2,y:MOV 2,2,LSR #4:SUB 1,1,#1:LDR 3,brick:ADD 0,0,3,LSL #2:BL checkblock
 6490   MOVS 0,0:BNE notleft
 6500  LDR 2,x:SUB 2,2,#1:LDR 0,timel:MOVS 0,0:STR 2,x:MOVMI 0,#delay:MOVEQ 0,#rep:STR 0,timel
 6510  B doneleftin
 6520 .notleft:MOV 0,#0:STR 0,timel
 6530 .doneleftin
 6540 
 6550 LDR 0,ps:LDR 3,brick:ADD 0,0,3,LSL #2:LDR 1,x:ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:LDR 2,y:MOV 2,2,LSR #4:FNadr(6,"threeregs",1):STMIA6,{0-2}
 6560 LDR 0,op:LDR 1,ox:LDR 2,oy:LDR 3,x:LDR 4,ps:LDR 5,brick:ADD 0,0,5,LSL #2:ADD 4,4,5,LSL #2:FNadr(6,"fiveregs",1):STMIA6,{0-4}
 6570 LDR 10,y:MOV 10,10,LSR #4:LDR 11,oy:MOV 11,11,LSR #4:SUBS 10,10,11:LDR 0,ps:LDR 3,brick:ADD 0,0,3,LSL #2:LDR 1,x:ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:LDR 2,y:MOV 2,2,LSR #4:FNadr(6,"fourregs",1):STMIA6,{0-2,10}
 6580 FNadr(0,"maininloopthing",1):MOV1,#1:STR1,[0]
 6590 STMFD13!,{0-12,14}:BL ACTNEXT:LDMFD13!,{0-12,14}
 6600 FNwt:SWI "OS_Byte"
 6610 FNadr(6,"fourregs",1):LDMIA6,{0-2,10}:MOVS10,10:BLE nofandowy:SUB2,2,10
 6620 .gingawoogy:BL delblock2:ADD2,2,#1:SUBS 10,10,#1:BNE gingawoogy:.nofandowy
 6630 FNadr(6,"fiveregs",0):LDMIA6,{0-4}:BL del3
 6640 FNadr(6,"threeregs",0):LDMIA6,{0-2}
 6650 BL printblock
 6660 FNldr(0,"nex",1):MOVS0,0:BNE noglscolN:BL backinrepyoke:B noglscolM:.noglscolN:BL trireality:.noglscolM
 6670 BL starerer
 6680 MOV1,#0:STR1,maininloopthing
 6690 LDR 1,x
 6700 STR 1,ox
 6710 LDR 2,y
 6720 STR 2,oy
 6730 ADD 2,2,#8:STR 2,y
 6740 LDR 0,ps
 6750 STR 0,op
 6760 LDR 3,brick
 6770 ADD 0,0,3,LSL #2
 6780 LDR1,x:LDR2,y:LDR3,speed:AND 3,3,#15
 6790 ADD 2,2,3
 6800 MOV 2,2,LSR #4
 6810 BL checkblock
 6820 MOVS 0,0
 6830 BNE nomore
 6840 FNldr(12,"speed",1)
 6850 FNadr(4,"y",1):LDMIA4,{2}
 6860 :AND 3,12,#15
 6870 ADD 2,2,3
 6880 STMIA4,{2}
 6890 MOVS 12,12,LSR #4
 6900 BEQ nomore
 6910 .loopspeed
 6920 FNldr(0,"ps",1)
 6930 FNldr(3,"brick",1)
 6940 ADD 0,0,3,LSL #2
 6950 FNldr(1,"x",1)
 6960 FNldr(2,"y",1)
 6970 ADD 2,2,#16
 6980 MOV 2,2,LSR #4
 6990 BL checkblock
 7000 MOVS 0,0
 7010 BNE nomore
 7020 FNadr(3,"y",1):LDMIA3,{2}
 7030 ADD 2,2,#16
 7040 STMIA3,{2}
 7050 SUBS 12,12,#1
 7060 BNE loopspeed
 7070 .nomore
 7080 MOV 0,#129
 7090 FNldr(1,"dropkey",1)
 7100 MOV 2,#255
 7110 SWI "OS_Byte"
 7120 :AND 1,1,2
 7130 CMP 1,#255
 7140 MOVNE1,#0:STRNE1,droppaus:STRNE1,dropusedalot:STRNE1,dropusedmuchly
 7150 BNE notdrop
 7160 LDR1,droppaus:SUBS1,1,#1:STRPL1,droppaus:BGT notdrop
 7170 FNadr(11,"sc",1):LDMIA11,{0}
 7180  FNldr(3,"nexusednow",1):MOVS3,3:MOV3,#1:MOVEQ3,#2
 7190  FNldr(12,"skillev",1):CMP12,#1:MOVEQ3,3,ASR#1:CMP12,#3:MOVEQ3,3,LSL#1
 7200 ADD0,0,3:STMIA11,{0}
 7210 MOV 12,#8
 7220 .droploop
 7230 FNldr(0,"ps",1)
 7240 FNldr(3,"brick",1)
 7250 ADD 0,0,3,LSL #2
 7260 FNldr(1,"x",1)
 7270 FNldr(2,"y",1)
 7280 ADD 2,2,#16
 7290 MOV 2,2,LSR #4
 7300 BL checkblock
 7310 MOVS 0,0
 7320 BNE notdrop
 7330 FNadr(3,"y",1):LDMIA3,{2}
 7340 ADD 2,2,#16
 7350 STMIA3,{2}
 7360 SUBS 12,12,#1
 7370 BNE droploop
 7380 .notdrop
 7390 FNldr(0,"ps",1):FNldr(3,"brick",1):FNldr(1,"x",1):FNldr(2,"y",1):ADD 0,0,3,LSL #2:MOV 2,2,LSR #4:BL checkblock:MOVS 0,0
 7400 LDR0,lasm:SUB0,0,#1:STR0,lasm
 7410 BEQ inloop
 7420 .nomoreinloop
 7430 LDR0,lasm:MOVS0,0:MOVMI0,#4:STRMI0,lasm:MOVMI0,#0:STRMI0,lasso
 7440 MOV 0,#1:MVN 1,#10:MOV 2,#&7B00:MOV 3,#254:FNldr(4,"soun2ob",0):MOVS 4,4:LDR4,lasso:MOVEQS4,4:BNE inigleyu:SWI "Sound_Control":.inigleyu:MOV0,#1:STR0,lasso
 7450 FNadr(2,"lasminmo",0):LDMIA2,{0}:SUBS0,0,#1:STMIA2,{0}:FNadr(1,"y",1):LDMPLIA1,{0}:SUBPL0,0,#16:STMPLIA1,{0}:BPL inloop:MOV0,#2:STMIA2,{0}
 7460 MOV0,#0:STR0,lasso
 7470 FNwt:SWI "OS_Byte"
 7480 BL gauger
 7490 FNldr(0,"ps",1)
 7500 FNldr(3,"brick",1)
 7510 FNadr(4,"bricks",1)
 7520 LDR 5,[4,3,LSL #2]
 7530 ADD 5,5,#1
 7540 STR 5,[4,3,LSL #2]
 7550 STMFD13!,{0-12,14}:BL printbricknos:LDMFD13!,{0-12,14}
 7560 ADD 0,0,3,LSL #2
 7570 FNldr(1,"x",1)
 7580 FNldr(2,"y",1)
 7590 SUB 2,2,#16
 7600 MOV 2,2,LSR #4
 7610 
 7620 ADD4,2,#24:FNadr(5,"sc",1):LDMIA5,{3}
 7630  MOV12,4,ASR#3:ADD12,12,#2:FNldr(4,"level",1):ADD12,12,4,ASR#1
 7640   FNldr(4,"nexusednow",1):MOVS4,4:SUBNE12,12,12,ASR#2
 7650  FNldr(4,"skillev",1):CMP4,#1:MOVEQ12,12,ASR#1:CMP4,#3:MOVEQ12,12,LSL#1
 7660 ADD3,3,12:STMIA5,{3}
 7670 
 7680 BL dead
 7690 FNldr(0,"ps",1):FNldr(3,"brick",1):ADD 0,0,3,LSL #2:FNldr(1,"x",1):ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:FNldr(2,"y",1):MOV 2,2,LSR #4:SUB 2,2,#1:BL printblockextra
 7700 FNwt:SWI "OS_Byte"
 7710 BL scorer
 7720 BL gauger
 7730 .inerdoodedoo
 7740 BL testlines
 7750 .trytodroplines
 7760 FNadr(0,"linefin",1):LDRB0,[0]
 7770 MOVS 0,0
 7780 BLNE movelines
 7790 .noextraline
 7800 FNwt:SWI "OS_Byte"
 7810 FNldr(0,"y",1)
 7820 CMP 0,#32
 7830 MOV 12,#&4
 7840 STR12,droppaus
 7850 B gameloop
 7860 .maininloopthing:DCD0
 7870 .threeregs:FNalsp(3*4):.fourregs:FNalsp(4*4):.fiveregs:FNalsp(5*4)
 7880 .droppaus:DCD0:.dropusedalot:DCD0:.dropusedmuchly:DCD0
 7890 .lasso:DCD0
 7900 .lasminmo:DCD2
 7910 .lasm:DCD0
 7920 .donngon
 7930 FNldr(0,"bonusques",1):MOVS0,0:BNE upalevel
 7940 .iquatit
 7950 MOV0,#0:FNadr(1,"bonusques",1):STMIA1,{0}:FNadr(1,"afterbon",1):STMIA1,{0}
 7960 BL scorer
 7970 FNldr(0,"fadskil",1):FNadr(1,"skillev",1):STR0,[1]
 7980 FNadr(0,"TUNE2",1)
 7990 MOV 15,0
 8000 MOV 0,0
 8010 .uvewun
 8020 MOV0,#0:FNadr(2,"ingamnall",1):STMIA2,{0}
 8030 MOV0,#16384*2:FNldr(2,"skillev",1):MOV0,0,LSL2:FNadr(5,"sc",1):LDR 3,[5]:ADD3,3,0:STR3,[5]:BL scorer
 8040 BL powerstove
 8050 BL CODE2:MOV0,#113:MOV1,#1:SWI "OS_Byte":MOV0,#112:MOV1,#1:SWI "OS_Byte"
 8060 FNadr(0,"gamescdat",1):FNadr(2,"screencopy",1):BL decompress
 8070 MOV0,#1:FNadr(1,"screencopyright",1):STMIA1,{0}
 8080 FNadr(0,"TUNE2",1)
 8090 MOV15,0
 8100 MOVNV0,0
 8110 .souques:DCD0:.sounob:DCD0
 8120 .sou2ques:DCD0:.soun2ob:DCD0
 8130 .sa2:FNadr(0,"hinos",1):MOV 1,#204/4:MOV 3,#0:MOV 4,#0:.checsl2O:LDMIA 0!,{5}:EOR 3,3,5:ADD 4,4,5:SUBS 1,1,#1:BNE checsl2O:EOR 5,3,4:ADD 6,3,4:STMIA 0!,{3-6}
 8140 MOV0,#10:FNadr(1,"strangsavescors",1):FNmov(2,"&FFD"):FNadr(4,"hinos",1):ADD5,4,#endhiscores-hinos:SWI "XOS_File":SWIVS 256+7
 8150 MOVS15,14
 8160 
 8170 .dontdothebluefade:DCD0
 8180 
 8190 .backfromTUNE1
 8200 FNldr(0,"maxlevl",1):FNldr(1,"exmax",1):CMP0,1:BLNE sa2
 8210 MOV0,#0:STR0,dontdothebluefade
 8220 MOV 0,#356:LDR 0,[0]:ADD 0,0,#112:ADD 0,0,#8*320:FNadr(1,"screencopy",1):ADD 1,1,#112:ADD 1,1,#8*320:MOV2,#15:ADD3,0,#116:ADD4,1,#116:.ohmygoditsajohnny:STMFD13!,{0-4,14}:MOV14,#240:.thatsnotmetal
 8230 LDR5,[1],#320:STR5,[0],#320:LDR5,[4],#320:STR5,[3],#320:SUBS14,14,#1:BNE thatsnotmetal:LDMFD13!,{0-4,14}:ADD0,0,#4:ADD1,1,#4:SUB3,3,#4:SUB4,4,#4
 8240 STMFD13!,{0-12,14}:FNwt:SWI "OS_Byte":LDMFD13!,{0-12,14}:SUBS2,2,#1:BNE ohmygoditsajohnny
 8250 BL wooter
 8260 FNldr(0,"sc",1):FNadr(1,"numabb",1):MOV 2,#7:SWI "OS_BinaryToDecimal":ADD 1,1,2,LSR #1:SUB 1,1,#3:FNadr(0,"numad",0):MOV 2,#6:.askjhaDb:LDRB 3,[1],#1:STRB 3,[0],#1:SUBS 2,2,#1:BPL askjhaDb
 8270 SWI 256+5
 8280 MOV 10,#448:MOV 11,#620:ADR 12,stB:BL printthan
 8290 BL wooter
 8300 MOV 10,#448:MOV 11,#620-108:ADR 12,stC:BL printthan
 8310 BL wooter
 8320 MOV 10,#448:MOV 11,#620-108-64:ADR 12,stD:BL printthan
 8330 BL wooter
 8340 BL losekeys
 8350 MOV12,#100
 8360 .ononotogon
 8370  STMFD13!,{12,14}
 8380   FNwt:SWI "OS_Byte"
 8390   MOV0,#129:MOV1,#0:MOV2,1:SWI "OS_Byte":MOV4,1:SWI "OS_Mouse":TEQ4,#255:TEQEQ2,#0
 8400  LDMFD13!,{12,14}
 8410  MOVNE0,#1:STRNE0,dontdothebluefade:BNE stopthisstupidpause
 8420  SUBS12,12,#1
 8430 BNE ononotogon
 8440 .stopthisstupidpause
 8450 MOV 0,#113:MOV 1,#1:SWI "OS_Byte"
 8460 MOV0,#0:FNadr(1,"ingamnall",1):STR0,[1]
 8470 BL hiscores
 8480 B innewgame
 8490 .fingol:DCD 0
 8500 .stB:EQUS"    Game Over":DCB0:ALIGN
 8510 .stC:EQUS" Your score is":DCB0:ALIGN
 8520 .stD:EQUS"    ":.numad:EQUS"0          ":DCB0:ALIGN
 8530 .lines:DCD0
 8540 .nolinesleft:DCD0
 8550 .gauger:STMFD13!,{0-12,14}:FNldr(0,"bonusques",1):MOVS0,0:LDMEQFD 13!,{0-12,15}
 8560  FNldr(0,"threednostop",1):MOVS0,0:LDMNEFD 13!,{0-12,15}
 8570  FNadr(0,"bonustimer",1):LDR1,[0]:SUBS1,1,#1:STR1,[0]:BMI noopgog:MOV0,#&10C0:LDMIA0,{0}
 8580  FNadr(2,"screencopy",1):SUB2,2,0:ADD0,0,#81920
 8590  SUB0,0,#8*320:ADD0,0,#12:MOV3,1,LSR#3:AND3,3,#63:ADD3,3,3,LSL#2:SUB0,0,3,LSL#6:MOV3,1,LSR#9
 8600  ADD3,3,3,LSL#2:ADD0,0,3,LSL#2:ADD2,2,0:LDMIA2,{3-6}:STMIA0,{3-6}:.noopgog
 8610 LDMFD13!,{0-12,15}
 8620 .gotopausornot:STMFD 13!,{0-12,14}
 8630 MOV 0,#129:MOV 2,#255:MVN 1,#113:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:BLEQ pause
 8640 MOV 0,#129:MOV 2,#255:MVN 1,#114:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:MOVNE 0,#0:STRNE 0,souques:BNE nosoun2:LDR 0,souques:MOVS 0,0:BNE nosoun2:MOV 0,#255:STR 0,souques:LDR 0,sounob:EOR 0,0,#255:STR 0,sounob:.nosoun2
 8650 MOV 0,#129:MOV 2,#255:MVN 1,#115:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:MOVNE 0,#0:FNadr(1,"sou2ques",0):STRNE 0,[1]:BNE nosoun22:LDR 0,[1]:MOVS 0,0:BNE nosoun22:MOV 0,#255:STR 0,[1]
 8660 FNadr(1,"soun2ob",0):LDR 0,[1]:EOR 0,0,#255:STR 0,[1]:.nosoun22
 8670 MOV0,#129:MOV2,#255:MVN1,#22:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumedowntwo
 8680  FNadr(1,"tetrisvolume",1):LDMIA1,{0}:SUBS2,0,#4:BMI notvolumedowntwo:STMIA1,{2}
 8690  TST0,#15:MOV0,2,ASR#4:SWIEQ "Sound_Volume":.notvolumedowntwo
 8700 MOV0,#129:MOV2,#255:MVN1,#118:SWI "OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumeuptwo
 8710  FNadr(1,"tetrisvolume",1):LDMIA1,{0}:ADD0,0,#4:CMP0,#128<<4:BPL notvolumeuptwo:STMIA1,{0}
 8720  TST0,#15:MOV0,0,ASR#4:SWIEQ "Sound_Volume":.notvolumeuptwo
 8730 FNldr(0,"bonusques",1):MOVS0,0:BEQ loveou
 8740 FNldr(0,"level",1):CMP0,#10:BPL hatrou
 8750 .loveou
 8760 MOV 0,#129:MOV 2,#255:MVN 1,#20:SWI "OS_Byte":AND 1,1,2:CMP 1,#255:LDR 12,fingol:MOVNE 12,#0:BNE zinbol:MOVS 12,12:BNE zinbol:BL nextonoroff:MOV 12,#255
 8770 .zinbol:STR 12,fingol
 8780 .hatrou
 8790 LDMFD 13!,{0-12,15}^
 8800 FNscorecode
 8810 FNdeskwork
 8820 .endcode
 8830 ]NEXT
 8840 PRINT"Code ";endcode-code;" of ";memcode
 8850 FORA%=hinams TOeorchecksum-1:?A%=RND(255):NEXT
 8860 PROCGO
 8870 FORA%=0TO255:IF(A%AND127)<>64 !(tantab+A%*4)=TAN(A%*PI/128)*65536+.5
 8880 NEXT
 8890 PRINTALLCODE-BASECODE
 8900 OSCLI("SAVE <Tertis$Dir>Code.TetrisCode "+STR$~BASECODE+" "+STR$~ALLCODE+" "+STR$~desktopy)
 8910 
 8920 END
