   10 REM>Tetris6
   20 IFQUIT:*OpenWin Make Tertis
   30 ONERRORONERROROFF:ERRORERR,REPORT$+" at line "+STR$ERL
   40 
   50 LIBRARY"<Tetris$Dir>Libraries.Boot":PROCboot
   60 FORpass=0TO2STEP2
   70 P%=code
   80 [OPTpass
   90 
  100 FNPlainDecompress:.dectstr:&0:.dectsrc:&0:.dectdst:&0:FNalsp(256):.dectstk
  110 .decompress:STMFD13!,{0-12,14}:STR0,dectsrc:STR2,dectdst
  120  ADR0,dectsrc:ADR1,dectstk:MVN2,#1<<31:MOV3,2:ADR4,dectdst
  130  BL Decompress:.dectlp:ADR14,dectlp:LDMNEIA1!,{15}:LDMFD13!,{0-12,15}
  140 
  150 FNalltimelib
  160 
  170 .chekhiscores
  180 STMFD13!,{14}
  190  FNadr(0,"hinos",1):MOV1,#204/4:MOV3,#0:MOV4,#0
  200  .checsl:LDMIA 0!,{5}:EOR 3,3,5:ADD4,4,5:SUBS 1,1,#1:BNE checsl
  210  EOR 5,3,4:ADD6,3,4:LDMIA 0!,{7-10}:CMP 3,7:CMPEQ 4,8:CMPEQ 5,9:CMPEQ 6,10:BEQ chok
  220   SWI 256+7:FNadr(0,"defaulthis",1):FNadr(1,"hinos",1):MOV2,#204
  230   .resethis:LDMIA0!,{3}:STMIA1!,{3}:SUBS2,2,#4:BNE resethis
  240   FNadr(0,"hinos",1):MOV1,#204/4:MOV3,#0:MOV4,#0
  250   .checsl2:LDMIA 0!,{5}:EOR 3,3,5:ADD4,4,5:SUBS 1,1,#1:BNE checsl2
  260   EOR 5,3,4:ADD6,3,4:STMIA 0!,{3-6}
  270   MOV0,#10:FNadr(1,"strangsavescors",1):FNmov(2,"&FFD")
  280    FNadr(4,"hinos",1):ADD5,4,#endhiscores-hinos:SWI"XOS_File":SWIVS 256+7
  290  .chok
  300 LDMFD13!,{15}
  310 
  320 FNinitcode
  330 
  340 .printaletter15
  350 STMFD13!,{14}
  360  SUB0,0,#32:FNadr(3,"chardefs",1):ADD0,3,0,LSL #8
  370  MOV3,#356:LDR3,[3]:ADD3,3,1:ADD2,2,2,LSL #2:ADD3,3,2,LSL #7:MOV1,#16
  380  .printletloop15:LDMIA 0!,{5-8}:MOV9,3:MOV10,5:BL ballick13
  390   ADD9,3,#640*2:MOV10,6:BL ballick13:ADD9,3,#640*4:MOV10,7:BL ballick13
  400   ADD9,3,#640*6:MOV10,8:BL ballick13:ADD3,3,#1:SUBS 1,1,#1:BNE printletloop15
  410 LDMFD13!,{15}
  420 
  430 .ballick13
  440  ANDS12,10,#255:EORNE12,4,10:STRB 12,[9],#640
  450  MOV10,10,LSR #16:ANDS12,10,#255:EORNE12,4,10:STRB 12,[9],#640
  460 MOVS 15,14
  470 
  480 .printingfidget
  490 STMFD13!,{14}
  500  SUB0,0,#32:FNadr(3,"smalchars",1):ADD0,0,0,LSL#1:ADD0,3,0,LSL#4:MOV3,#356:LDMIA3,{3}
  510  ADD3,3,#640:ADD3,3,#3:ADD3,3,1:ADD2,2,2,LSL #2:ADD3,3,2,LSL #7:MOV1,#6
  520  .printletloop19:MOV5,#7
  530   .fanpransmanban:LDRB6,[0,5]:MOVS6,6:EORNE6,6,4:STRNEB6,[3,5]:SUBS5,5,#1:BPL fanpransmanban
  540   ADD0,0,#8:ADD3,3,#640:SUBS1,1,#1:BNE printletloop19
  550 LDMFD13!,{15}
  560 
  570 .ballick
  580  TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10:STRB 12,[9,2]:STRB 12,[9],#320:ADD11,11,#320
  590  MOV10,10,LSR #8:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10
  600   STRB 12,[9,2]:STRB 12,[9],#320:ADD11,11,#320
  610  MOV10,10,LSR #8:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10
  620   STRB 12,[9,2]:STRB 12,[9],#320:ADD11,11,#320
  630  MOV10,10,LSR #8:TST 10,#255:MOVEQ 12,#11:EORNE 12,4,10
  640   STRB 12,[9,2]:STRB 12,[9],#320:ADD11,11,#320
  650 MOVS15,14
  660 
  670 .keybotable:FNalfi("<Tetris$Dir>Data.KeyTable")
  680 
  690 .pause
  700 STMFD13!,{14}
  710  MOV0,#1:FNadr(1,"nexusedalways",1):STMIA1,{0}
  720  .pause1:FNwt:SWI"OS_Byte":BL gauger
  730   MOV0,#129:MOV2,#255:MVN1,#113:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ pause1
  740  .pause2:FNwt:SWI"OS_Byte":BL gauger
  750   MOV0,#129:MOV2,#255:MVN1,#29:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:LDMEQFD13!,{15}
  760   BL soufanornot
  770   MOV0,#129:MOV2,#255:MVN1,#113:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE pause2
  780  .pause3:FNwt:SWI"OS_Byte":BL gauger
  790   MOV0,#129:MOV2,#255:MVN1,#113:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ pause3
  800 LDMFD13!,{15}
  810 
  820 .random
  830  LDR0,rnd_buffer:EOR0,0,0,LSL#3:EOR0,0,0,ROR#17:STR0,rnd_buffer
  840 MOV15,14
  850 
  860 .rnd_buffer:&0
  870 
  880 .shager
  890 STMFD13!,{14}
  900  FNwt:SWI"OS_Byte":BL startupin1
  910  BL random:TST0,#16:AND0,0,#15:FNlad(2,1,"ogs",1):ADDEQ2,2,0:SUBNE2,2,0
  920   CMP2,#0:RSBMI2,2,#0:CMP2,#162:RSBGT2,2,#324:STMIA1,{2}
  930  FNmov(0,"533"):MOV1,#166:ADD2,2,#452:MOV3,#222:BL fgo
  940  BL pointerspa
  950 LDMFD13!,{15}^
  960 
  970 .retgame
  980  MOV0,#15:SWI"OS_Byte":SWI 256+5
  990   MOV0,#1:MVN1,#9:FNmov(2,"&613F"):MOV3,#254
 1000    FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control":BL rwt
 1010   MOV10,#476:MOV11,#668:ADR12,stnewlevel:BL printthan
 1020  MOV0,#15:SWI"OS_Byte"
 1030  .klaymore:BL shager:MOV1,#1:MOV2,#0:MOV0,#&81:SWI"OS_Byte":TEQ1,#255:BEQ klaymore
 1040   CMP1,#13:BNE miffed
 1050  .atadmiffed:BL shager:MOV0,#129:MOV2,#255:MVN1,#73:SWI"OS_Byte"
 1060   TEQ1,#255:TEQEQ2,#255:BEQ atadmiffed:B innewgame
 1070 .miffed:CMP1,#27:BEQ innewgame:MOV0,1:CMP0,#ASC"0":BLT klaymore:CMP0,#58:BGE klaymore
 1080  STMFD13!,{0}:STRB0,newstringpos:MOV10,#476:MOV11,#636:ADR12,newstringpos:BL printthan:BL rwt
 1090  .klaybeag:BL shager:MOV1,#1:MOV2,#0:MOV0,#&81:SWI"OS_Byte":TEQ1,#255:BEQ klaybeag
 1100   LDMFD13!,{0}:CMP1,#13:BEQ smallklay:CMP1,#27:BEQ innewgame
 1110   CMP1,#ASC"0":BLT klaybeag:CMP1,#58:BGE klaybeag
 1120  SUB1,1,#48:SUB0,0,#48:ADD0,0,0,LSL#2:ADD0,1,0,LSL#1:B gambinopol
 1130 .smallklay:SUB0,0,#48:.gambinopol:FNstr(0,1,"newinlevl",1)
 1140  MOV0,#1:MVN1,#9:FNmov(2,"&613F"):MOV3,#254
 1150   FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
 1160  BL TUNE1
 1170 LDMFD13!,{15}
 1180 
 1190 .stnewlevel:="WHAT LEVEL DO YOU WANT TO START ON?":=0:ALIGN
 1200 
 1210 .newstringpos:="  ":=0:ALIGN
 1220 
 1230 .redefks
 1240  MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
 1250  FNredefinekeys
 1260 B inhertostar
 1270 
 1280 .butposexl:=1:=1:=1:=1:=1:=2:=3:=10:ALIGN
 1290 
 1300 .newbuttdata:FNalfi("<Tetris$Dir>Data.NewButtDat")
 1310 
 1320 .texter1
 1330  =208:=64:="CHOOSE OPTIONS":=255
 1340 
 1350 .texter
 1360  =38:=82:="Choose new left key":=255
 1370  =38:=99:="Choose new right key":=255
 1380  =38:=116:="Choose new rotate key":=255
 1390  =38:=135:="Choose new drop key":=255
 1400  =38:=150:="'Show next' on at start":=255
 1410  =72:=167:="Anticlockwise/Clockwise rotate":=255
 1420  =106:=184:="Skill level":=255
 1430  =0:=201:="Amazing effect":=255
 1440  =72:=218:="Save options":=255
 1450  =164:=82:="Continuous":=255
 1460  =164:=99:="Alternative":=255
 1470  =72:=235:="Done":=0:ALIGN
 1480 
 1490 .texle:=38:=82:="CHOOSE NEW LEFT KEY":=255:ALIGN
 1500 .texri:=38:=99:="CHOOSE NEW RIGHT KEY":=255:ALIGN
 1510 .texro:=38:=116:="CHOOSE NEW ROTATE KEY":=255:ALIGN
 1520 .texdr:=38:=135:="CHOOSE NEW DROP KEY":=255:ALIGN
 1530 
 1540 .posnleft:&0:&68:&255-(78+17*0)<<2:&255-(78+17*1)<<2
 1550 .posnright:&0:&68:&255-(78+17*1)<<2:&255-(78+17*2)<<2
 1560 .posnrot:&0:&68:&255-(78+17*2)<<2:&255-(78+17*3)<<2
 1570 .posndrop:&0:&68:&255-(78+17*3)<<2:&255-(78+17*4)<<2
 1580 .posn0:&0:&68:&255-(78+17*4)<<2:&255-(78+17*5)<<2:&defolnx:&0:&-1:&78+4*17
 1590 .posn1:&0:&68:&255-(78+17*5)<<2:&255-(78+17*6)<<2:&direxn:&1:&34:&78+5*17
 1600 .posn2:&68:&136:&255-(78+17*5)<<2:&255-(78+17*6)<<2:&direxn:&-1:&0:&78+5*17
 1610 .posn3:&0:&68:&255-(78+17*6)<<2:&255-(78+17*7)<<2:&skillev:&1:&-1:&78+6*17
 1620 .posn4:&68:&136:&255-(78+17*6)<<2:&255-(78+17*7)<<2:&skillev:&2:&-1:&78+6*17
 1630 .posn5:&136:&204:&255-(78+17*6)<<2:&255-(78+17*7)<<2:&skillev:&3:&-1:&78+6*17
 1640 .posn6:&0:&68:&255-(78+17*7)<<2:&255-(78+17*8)<<2:&amzangnefect:&0:&-1:&78+7*17
 1650 .posn7:&0:&136:&255-(78+17*8)<<2:&255-(78+17*9)<<2
 1660 .posn8:&0:&136:&255-(78+17*9)<<2:&255-(78+17*10)<<2
 1670 .posnco:&768:&904:&255-(78)<<2:&255-(78+17)<<2
 1680 .posnal:&768:&904:&255-(78+17)<<2:&255-(78+17*2)<<2
 1690 
 1700 .prantredax
 1710 STMFD13!,{14}
 1720  FNadr(14,"texter",1)
 1730  .loop1texter:LDRB1,[14],#1:MOVS1,1:MOVEQ1,#344:CMP1,#164:ADDEQ1,1,#300:LDRB2,[14],#1
 1740   .loop2texter:LDRB0,[14],#1:STMFD13!,{1-2,14}:MOV4,#76:BL printaletter15:LDMFD13!,{1-2,14}
 1750    ADD1,1,#16:LDRB0,[14]:TEQ0,#0:BEQ fanished:TEQ0,#255:ADDEQ14,14,#1:BNE loop2texter
 1760   B loop1texter
 1770  .fanished
 1780 LDMFD13!,{15}
 1790 
 1800 .isitanewkey
 1810  TEQ3,#0:BNE inabitisitanewkey
 1820   LDR6,[10]:CMP0,6:BMI noynexk
 1830   LDR6,[10,#4]:CMP0,6:BPL noynexk
 1840   LDR6,[10,#8]:CMP1,6:BPL noynexk
 1850   LDR6,[10,#12]:CMP1,6:BMI noynexk
 1860  .inabitisitanewkey
 1861   STMFD13!,{0,14}
 1870   STMFD13!,{0-12}:BL pratmanut:LDMFD13,{0-12}
 1880    MOV0,7:MOV1,8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
 1890    MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
 1900   LDMFD13!,{0-12}
 1910  .mollylives
 1920   SWI"OS_Mouse":TST2,#7:BEQ imwatin
 1930    LDR6,[10]:CMP0,6:BMI imwatin
 1940    LDR6,[10,#4]:CMP0,6:BPL imwatin
 1950    LDR6,[10,#8]:CMP1,6:BPL imwatin
 1960    LDR6,[10,#12]:CMP1,6:BPL mollylives
 1970  .imwatin:MOV6,#8
 1980   STMFD13!,{0-12}:MOV0,7:MOV1,8:ORR8,6,6,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
 1990    MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
 2000    LDMFD13,{0-12}:BL pratmanut:LDMFD13,{0-12,14}:BL rwt2
 2010    .zoobyle:MOV12,#0
 2020     .hoobyle:TEQ12,#9:ADDEQ12,12,#3
 2030      MOV0,#129:MOV2,#255:MVN1,12:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ gotleft
 2040      ADD12,12,#1:CMP12,#128:BLT hoobyle
 2050     B zoobyle
 2060    .gotleft:TEQ12,#112:LDREQ0,[9]:MVNNE0,12:STR12,[13,#52]
 2070    STR0,[9]:MOV0,7:MOV1,8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
 2080    MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ"Sound_Control"
 2090   BL rwt2:LDMFD13!,{0-12}:MOV0,7:MOV1,8:MOV8,#0:BL prantnewbutt
 2100   MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
 2101 \ silence this if non-last key
 2110   BL prantredax:BL pingcrosby:SWI"OS_Mouse"
 2120  LDMFD13!,{0,14}:TEQ0,#112:MOVEQ3,#0:MOVNE3,#1
 2130  .noynexk
 2140 MOVS15,14
 2150 
 2160 .isthistheone
 2170  LDR9,[10]:CMP0,9:BMI noynex
 2180  LDR9,[10,#4]:CMP0,9:BPL noynex
 2190  LDR9,[10,#8]:CMP1,9:BPL noynex
 2200  LDR9,[10,#12]:CMP1,9:BMI noynex
 2210  STMFD13!,{3-12,14}
 2220   MOV8,#0:LDR0,[10,#24]:LDR1,[10,#28]:MOVS0,0:BLPL prantnewbutt
 2230   MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
 2240   LDMIA13,{3-8}:MOV0,7:MOV1,8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
 2250  LDMFD13!,{3-12,14}
 2260  .mollymalone
 2270   SWI"OS_Mouse":TST2,#7:BEQ mollyisok
 2280    LDR9,[10]:CMP0,9:BMI mollydied
 2290    LDR9,[10,#4]:CMP0,9:BPL mollydied
 2300    LDR9,[10,#8]:CMP1,9:BPL mollydied
 2310    LDR9,[10,#12]:CMP1,9:BMI mollydied
 2320   B mollymalone
 2330  .mollydied
 2340  FNredeftem
 2350 
 2360 .sa:MOV0,#10:FNadr(1,"saSTR",1):FNmov(2,"&FFD"):FNadr(4,"stkes",1)
 2370  ADD5,4,#endkes-stkes:SWI"XOS_File":SWIVS 256+7:B bakfomsa
 2380   
 2390 .rwt
 2400 STMFD13!,{14}
 2410  .redlp:BL shager:MOV12,#0:.hooby:MOV0,#129:MOV2,#255:MVN1,12:SWI"OS_Byte"
 2420   TEQ1,#255:TEQEQ2,#255:BEQ redlp:ADD12,12,#1:CMP12,#128:BNE hooby
 2430 LDMFD13!,{15}
 2440 
 2450 =0:=0:=0:.pognog:=3:.pognom:DCW 1180:DCW 962:&0:&0
 2460 =0:=0:=0:.pognoy:=3:.pognomy:DCW 1180:DCW 962:&0:&0
 2470 .renom:DCW 1180:DCW 962:.spacounter:&25:.op1op:&0:.op2op:&0
 2480 
 2490 .pointerspa
 2500  SWI"OS_Mouse":MOVS2,2:MOVNE4,#50:STRNE4,spacounter:MOVNES15,14
 2510  LDR2,op1op:LDR3,op2op:LDR5,renom:MOV6,5,ASR#16:MOV5,5,LSL#16:MOV5,5,ASR#16:LDR4,spacounter
 2520   CMP0,5:CMPEQ1,6:MOVEQ4,#25:MOVS4,4:BLE winglebotle
 2530    CMP0,2:CMPEQ1,3:SUBEQ4,4,#1:MOVNE4,#50:STR4,spacounter:MOVS4,4:BGT mangleop
 2540   .winglebotle:SUB7,5,0:SUB8,6,1:ADD0,0,7,ASR#3:ADD1,1,8,ASR#3
 2550    CMP5,0:SUBMI0,0,#1:ADDGT0,0,#1:CMP6,1:SUBMI1,1,#1:ADDGT1,1,#1
 2560   .mangleop:STR0,op1op:STR1,op2op:ORR0,0,1,LSL#16:STR0,pognomy
 2570  MOV0,#21:ADR1,pognoy:SWI"OS_Word"
 2580 MOVS15,14
 2590 
 2600 .ogs:&100:.spacques:&0:.instcont:&0
 2610 
 2620 .startup
 2630 STMFD13!,{14}
 2640 .inhertostar
 2650  MOV0,#356:LDMIA0,{0}:MOV1,#163840/4/8/4
 2660   MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:MOV9,2
 2670   .mainclrlplplp:]FORA%=1TO4:[OPTpass:STMIA0!,{2-9}:]NEXT:[OPTpass
 2680    SUBS1,1,#1:BNE mainclrlplplp
 2690  SWI 256+22:SWI 256+15:SWI"OS_RemoveCursors":MOV0,#0:SWI"XEnhancer_Clock"
 2700  MOV0,#106:MOV1,#1:SWI"OS_Byte"
 2710  LDR0,renom:STR0,pognom
 2720   MOV0,#21:FNadr(1,"poyner",1):SWI"OS_Word"
 2730   MOV0,#21:FNadr(1,"pognog",1):SWI"OS_Word"
 2740  SWI"OS_WriteS":=19:=1:=25:=15*16:=3*16:=3*16
 2750   =19:=2:=25:=13*16:=13*16:=13*16:=19:=3:=25:=9*16:=9*16:=9*16:=0:ALIGN
 2760  FNadr(0,"numabb",1):MOV2,#7:MOV3,#32
 2770   .jhsdlkh:STRB3,[1,2]:STRB3,[0,2]:SUBS 2,2,#1:BNE jhsdlkh
 2780  FNadr(0,"numaa",1):FNadr(1,"numac",1):STRB 3,[1,#1]:STRB 3,[0,#1]
 2790  MOV2,#356:LDMIA2,{2}:FNadr(0,"startscr",1):BL decompress
 2800  MOV1,#356:LDMIA1,{1}:FNadd(1,1,"640*160+432"):FNadr(0,"startbit",1):MOV2,#68
 2810  .grintitloop2:]FORA%=1TO5:[OPTpass:LDMIA1!,{3-12}:STMIA0!,{3-12}:]NEXT:[OPTpass
 2820   ADD1,1,#640-5*4*10:SUBS2,2,#1:BNE grintitloop2
 2830  MOV0,#255:STR0,spacques:MOV0,#&600:STR0,instcont:MOV0,#50:STR0,spacounter
 2840  .mainlp
 2850   LDR0,instcont:SUBS0,0,#1:BLT instructo:STR0,instcont
 2860   FNwt:SWI"OS_Byte":BL startupin1
 2870   BL random:TST0,#16:AND0,0,#15:LDR2,ogs:ADDEQ2,2,0:SUBNE2,2,0
 2880    MOVS2,2:RSBMI2,2,#0:CMP2,#162:RSBGT2,2,#324:STR2,ogs
 2890   FNmov(0,"533"):MOV1,#166:ADD2,2,#452:MOV3,#222:BL fgo
 2900   BL soufanornot:BL pointerspa
 2910   MOV0,#129:MOV2,#255:MVN1,#98:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255
 2920    MOVNE0,#0:STRNE0,spacques:LDREQ0,spacques:TEQEQ0,#0:BEQ spacgam
 2930   MOV0,#129:MOV2,#255:MVN1,#66:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE huptyretgame
 2940    LDR0,contin:TEQ0,#0:BNE retgame:.huptyretgame
 2950   MOV0,#129:MOV2,#255:MVN1,#104:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ redefks
 2960   MVN1,#9:MOV2,#255:MOV0,#129:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE closetomainlp
 2970    MOV0,#&600:STR0,instcont:MOV11,#50:.unbuffer:SWI"OS_Mouse":SUBS11,11,#1:BNE unbuffer
 2980    CMP1,#584:RSBGES2,1,#736:RSBGES2,0,#416:BGE spacgam
 2990    CMP1,#384:RSBGES2,1,#528:CMPGE0,#1136:BGE redefks
 3000    CMP1,#584:RSBGES2,1,#736:CMPGE0,#1136:BLT shagthis3
 3010     LDR0,contin:TEQ0,#0:BNE retgame:.shagthis3
 3020    CMP0,#568:RSBGES2,0,#720:RSBGES2,1,#150:BGE quitgame
 3030   .closetomainlp
 3040  MOV0,#129:MOV2,#255:MVN1,#16:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE mainlp
 3050  .qutegamelp:MOV0,#129:MOV2,#255:MVN1,#16:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ qutegamelp
 3060 .quitgame
 3070   MOV0,#13:MOV1,#4:SWI"OS_Byte":MOV0,#&10:FNadr(1,"VIDDLEWIDDLE",1):MOV2,#123:SWI"XOS_Release"
 3080   FNldr(0,"intoconfigure",0):MOV1,#0:MOV2,1:MOV3,1:MOV4,1:MOV5,1:MOV6,1:SWI"Sound_Configure"
 3090   BL loadattatchedvoices
 3100   FNldr(0,"intoenable",0):SWI"Sound_Enable":FNldr(0,"intotuning",0):SWI"Sound_Tuning"
 3110   MOV0,#19:MOV3,#10:.quitlpsd:SWI"OS_Byte":SUBS3,3,#1:BNE quitlpsd:MOV12,#&8100:MOV11,#0
 3120   .moduldenit:LDR10,[12,11,LSL #2]:ADD1,10,12:ADD1,1,#28:MOV0,#4:SWI"OS_Module"
 3130    ADD11,11,#1:CMP11,#9:BLT moduldenit
 3140   FNldr(0,"intovolume",0):SWI"Sound_Volume"
 3150   MOV0,#200:FNldr(1,"intofx200",0):MOV2,#0:SWI"OS_Byte"
 3160   MOV0,#229:FNldr(1,"intofx229",0):MOV2,#0:SWI"OS_Byte"
 3170   MOV0,#4:FNldr(1,"intofx4",0):SWI"OS_Byte"
 3180   MOV0,#15:MOV1,#1:SWI"OS_Byte"
 3190  FNadr(0,"r13storeyworey",1):LDMIA0,{13,15}^
 3200 .spacgam
 3210  MOV0,#0:STR0,newinlevl:BL TUNE1
 3220 LDMFD13!,{15}
 3230 
 3240 .newinlevl:&0
 3250 
 3260 .soufanornot
 3270 STMFD13!,{14}
 3280  MOV0,#129:MOV2,#255:MVN1,#114:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:MOVNE0,#0
 3290   FNadr(1,"souques",1):STMNEIA1,{0}:BNE nosoun3:LDMIA1,{0}:TEQ0,#0:BNE nosoun3
 3300   MOV0,#255:STMIA1,{0}:FNlad(0,1,"sounob",1):EOR0,0,#255:STMIA1,{0}:.nosoun3
 3310  MOV0,#129:MOV2,#255:MVN1,#115:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:MOVNE0,#0
 3320   FNadr(1,"sou2ques",1):STMNEIA1,{0}:BNE nosoun23:LDMIA1,{0}:TEQ0,#0:BNE nosoun23
 3330   MOV0,#255:STMIA1,{0}:FNlad(0,1,"soun2ob",1):EOR0,0,#255:STMIA1,{0}:.nosoun23
 3340  MOV0,#129:MOV2,#255:MVN1,#22:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumedownone
 3350   FNlad(0,1,"tetrisvolume",1):SUBS2,0,#4:BMI notvolumedownone
 3360   STMIA1,{2}:TST0,#15:MOV0,2,ASR#4:SWIEQ "Sound_Volume":.notvolumedownone
 3370  MOV0,#129:MOV2,#255:MVN1,#118:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumeupone
 3380   FNlad(0,1,"tetrisvolume",1):ADD0,0,#4:CMP0,#128<<4:BPL notvolumeupone
 3390   STMIA1,{0}:TST0,#15:MOV0,0,ASR#4:SWIEQ "Sound_Volume":.notvolumeupone
 3400 LDMFD13!,{15}^
 3410 
 3420 .toodl
 3430 STMFD13!,{14}
 3440  LDR0,sc:FNadr(1,"todasc",1):LDR2,[1,#36]:CMP2,0:BGE zong
 3450   MOV0,#0:FNstr(0,1,"screencopyright",1)
 3460   FNadr(0,"charas",1):FNadr(2,"screencopy",1):BL decompress
 3470   MOV0,#112:MOV1,#1:SWI"OS_Byte":FNadr(3,"yogorastr",1)
 3480   .strbloo:LDMIA3!,{1}:TEQ1,#123:BEQ nostrbloo:LDMIA3!,{2}
 3490    .strfloo:LDRB0,[3],#1:TEQ0,#123:ADDEQ3,3,#3:BEQ nostrfloo
 3500     STMFD13!,{1-3}:MOV2,2,LSL#1:BL prinatar:LDMFD13!,{1-3}:ADD1,1,#16
 3510    B strfloo:.nostrfloo
 3520   B strbloo:.nostrbloo
 3530   MOV0,#112:MOV1,#2:SWI"OS_Byte":FNadr(3,"yogorastr",1)
 3540   .strblooQ:LDMIA3!,{1}:TEQ1,#123:BEQ nostrblooQ:LDMIA3!,{2}
 3550    .strflooQ:LDRB0,[3],#1:TEQ0,#123:ADDEQ3,3,#3:BEQ nostrflooQ
 3560     STMFD13!,{1-3}:MOV2,2,LSL#1:BL prinatar:LDMFD13!,{1-3}:ADD1,1,#16
 3570    B strflooQ:.nostrflooQ
 3580   B strblooQ:.nostrblooQ
 3590   MOV0,#113:MOV1,#1:SWI"OS_Byte":MOV0,#112:MOV1,#1:SWI"OS_Byte":BL MYHISCORE
 3600   MOV0,#9:FNadr(2,"todasc",1):LDR3,sc:FNadr(6,"namtod",1):ADD6,6,#3*9
 3610    STR3,[2,0,LSL#2]:STRB11,[6]:MOV12,11,LSR#8:STRB12,[6,#1]:MOV12,11,LSR#16:STRB 12,[6,#2]
 3620    .hoppydoppyploppysir:SUBS 0,0,#1:BLT nomelroetihw:LDR4,[2,0,LSL#2]:CMP4,3:BPL nomelroetihw
 3630     ADD5,0,#1:STR4,[2,5,LSL#2]:STR3,[2,0,LSL#2]
 3640     LDRB12,[6,#-3]:LDRB10,[6,#-2]:LDRB9,[6,#-1]:STRB12,[6]:STRB10,[6,#1]:STRB9,[6,#2]
 3650     SUB6,6,#3:STRB11,[6]:MOV12,11,LSR#8:STRB12,[6,#1]:MOV12,11,LSR#16:STRB12,[6,#2]
 3660    B hoppydoppyploppysir:.nomelroetihw
 3670  .zong:MOV0,#113:MOV1,#1:SWI"OS_Byte":MOV0,#112:MOV1,#1:SWI"OS_Byte"
 3680   MOV0,#0:STR0,offset2:STR0,offset2ish:STR0,idealoffset
 3690   MOV0,#616:STR0,base:STR0,idealbase:MOV0,#408:STR0,top:STR0,idealtop
 3700   ADR10,masknam:FNmov(0,"102-512"):STR0,[10,#8]:STR0,[10,#20]:STR0,[10,#32]
 3710   MOV0,#11:ADD0,0,0,LSL #8:ADD0,0,0,LSL #16:MOV1,#&10C0:LDMIA1,{1}:MOV2,#163840/4/8/4
 3720    MOV3,0:MOV4,0:MOV5,0:MOV6,0:MOV7,0:MOV8,0:MOV9,0
 3730    .foonyoo:]FORA%=1TO4:[OPTpass:STMIA 1!,{0,3-9}:]NEXT:[OPTpass:SUBS 2,2,#1:BGT foonyoo
 3740   FNwt:SWI"OS_Byte":BL vingle:FNadr(7,"todasc",1):MOV8,#17:MOV9,#10
 3750   .aprolificsongwriter:LDMIA 7!,{0}
 3760    FNadr(1,"tempst",1):MOV2,#6:SWI"OS_BinaryToDecimal":MOV6,#220
 3770    .pX2t:LDRB0,[1],#1:STMFD13!,{1,2,6-9}
 3780     MOV1,6:MOV2,8,LSR#1:MOV4,#256:ADD4,4,9,LSL#3:BL printaletter
 3790     LDMFD13!,{1,2,6,7-9}:ADD6,6,#16:SUBS2,2,#1:BGT pX2t
 3800    RSB0,9,#11:FNadr(1,"tempst",1):MOV2,#2:SWI"OS_BinaryToDecimal":MOV6,#84:SUB6,6,2,LSL#4
 3810    .pX3t:LDRB 0,[1],#1:STMFD13!,{1,2,6-9}
 3820     MOV1,6:MOV2,8,LSR#1:MOV4,#256:ADD4,4,9,LSL#3:BL printaletter
 3830     LDMFD13!,{1,2,6,7-9}:SUBS 2,2,#1:ADD6,6,#16:BNE pX3t
 3840    STMFD13!,{1,2,6-9}
 3850     MOV0,#ASC":":MOV1,6:MOV2,8,LSR#1:MOV4,#256:ADD4,4,9,LSL#3:BL printaletter
 3860    LDMFD13!,{1,2,6,7-9}:ADD8,8,#51
 3870    SUBS9,9,#1:BNE aprolificsongwriter
 3880   ADR10,masknam:FNadr(11,"namtod",1):MOV12,#10:MOV9,#104
 3890   .thersoafr:LDRB0,[11],#1:LDRB1,[11],#1:LDRB2,[11],#1
 3900    SUB0,0,#65:SUB1,1,#65:SUB2,2,#65:STR0,[10]:STR1,[10,#12]:STR2,[10,#24]
 3910    ADR0,masknam:FNadr(1,"PORDER",1):MOV2,#120/4/3
 3920    .zkjsdlkfw:LDMIA0!,{3-5}:STMIA1!,{3-5}:SUBS2,2,#1:BNE zkjsdlkfw
 3930    STR9,scoff:ADD9,9,#51*320:MOV0,#65536*5:BL fandzoonain:TEQ0,#0:BNE gan
 3940    LDR0,[10,#8]:LDR1,[10,#20]:LDR2,[10,#32]
 3950    ADD0,0,#204:ADD1,1,#204:ADD2,2,#204:STR0,[10,#8]:STR1,[10,#20]:STR2,[10,#32]
 3960    LDR0,idealtop:SUBS0,0,#102:STRPL0,idealtop
 3970    LDR0,idealbase:ADD0,0,#102:STRPL0,idealbase
 3980    LDR0,idealoffset:MOV1,#51*320:ADDPL0,0,1,LSR#4:MOVMI0,#81920:STR0,idealoffset
 3990   SUBS 12,12,#1:BNE thersoafr
 4000   MOV12,#25:.lkjhg:FNwt:SWI"OS_Byte":SUBS 12,12,#1:BNE lkjhg:.gan
 4010 LDMFD13!,{15}
 4020 
 4030 .masknam:&26:&-73*2:&-512+102:&26:&0:&-512+102:&26:&73*2:&-512+102
 4040  &26:&0:&0:&26:&0:&0:&26:&0:&0:&26:&0:&0:&26:&0:&0:&26:&0:&0:&26:&0:&0
 4050 
 4060 .tempst:="           ":=0:ALIGN
 4070 
 4080 .fandzoonain
 4090 STMFD13!,{1-12,14}
 4100  STMFD13!,{0-4}:BL losekeys:LDMFD13!,{0-4}
 4110  FNadr(1,"DYOKERNABIT",1):STMIA1,{0}:BL SETUPBEGS:MOV9,#1:BL STOREOLD
 4120  .LOOPMK2nam
 4130   BL UPDATE:CMP7,#0:MOVEQ0,#0:LDMEQFD13!,{1-12,15}^
 4140   STMFD13!,{0-4}:MOV0,#129:MOV1,#0:MOV2,1:SWI"OS_Byte":MOV4,1
 4150    SWI"OS_Mouse":TEQ4,#255:TEQEQ2,#0:LDMFD13!,{0-4}:MOVNE0,#255:LDMNEFD13!,{1-12,15}
 4160   FNwt:SWI"OS_Byte":STMFD13!,{0-12}:BL vingle:LDMFD13!,{0-12}
 4170   BL zandelsc:BL STOREOLD:BL DONEWPLOTTING
 4180  B LOOPMK2nam
 4190 
 4200 FNvingl
 4210 
 4220 .zandelsc
 4230  LDR1,scoff:MOV0,#356:LDMIA0,{0}:ADD0,0,1:MOV1,#11:ORR1,1,1,LSL #8:ORR1,1,1,LSL #16:MOV2,#51
 4240  MOV3,1:MOV4,1:MOV5,1:MOV6,1:MOV7,1:MOV8,1:MOV9,1:MOV10,1:MOV11,1:MOV12,1:.zandelscl
 4250   STMIA0!,{1,3-12}:STMIA0!,{1,3-12}:STMIA0!,{1,3-7}:ADD0,0,#320-28*4:SUBS2,2,#1:BNE zandelscl
 4260 MOVS15,14
 4270 
 4280 .scoff:&0
 4290 
 4300 .hiscores
 4310 STMFD13!,{14}
 4320  SWI 256+19:SWI 256:SWI 256+24:SWI 256+48:SWI 256+48:SWI 256+7*16:BL losekeys
 4330  MOV0,#11:MOV1,#81920/1024:MOV2,#81920:FNmov(3,"267"):MOV4,#0:MOV5,#356:LDMIA5,{5}:ADD7,5,2
 4340  .hilp:MOV6,#1024
 4350   .hilp2:STRB0,[5,4]:STRB0,[7,4]:ADD4,4,3:CMP4,2:SUBPL4,4,2:SUBS6,6,#1:BNE hilp2
 4360   STMFD13!,{0-7}
 4370    FNldr(0,"dontdothebluefade",1):MOVS0,0:BNE owaithilp:FNwt:SWI"OS_Byte":.owaithilp
 4380    MOV0,#129:MOV1,#0:MOV2,1:SWI"OS_Byte":MOV4,1:SWI"OS_Mouse"
 4390     TEQ4,#255:TEQEQ2,#0:MOVNE0,#1:FNadr(1,"dontdothebluefade",1):STMNEIA1,{0}
 4400   LDMFD13!,{0-7}
 4410  SUBS 1,1,#1:BNE hilp
 4420  BL losekeys:BL toodl:BL losekeys:BL dothealltimehiscore:BL CODE2
 4430 LDMFD13!,{15}
 4440 
 4450 .stkes
 4460  .dropkey:&-107:.leftkey:&-123:.rightkey:&-27:.rotkey:&-124
 4470  .direxn:&1:.defolnx:&255:.amzangnefect:&amazingeffect<<14:.skillev:&2
 4480  .contin:&1:.alternate:&0
 4490 .endkes
 4500 
 4510 .exmax:&0:.sc:&0
 4520 
 4530 FNdeffgo
 4540 
 4550 .nextonoroff
 4560 STMFD13!,{14}
 4570  LDRB0,nex:TEQ0,#0:MOVEQ0,#&FF:MOVNE0,#0:STRB0,nex:BEQ switchiton
 4580   BL replaceandysyoke:LDR0,newbrick:MOV0,0,LSL#2:FNadr(3,"spritedata",1)
 4590    LDR4,[3,0,LSL#2]:ADD3,3,4:MOV4,#356:LDMIA4,{4}:FNadd(4,4,"263+28*320")
 4600    CMP0,#8:ADDPL4,4,#4:CMP0,#12:SUBMI4,4,#12*320:CMP0,#4:ADDEQ4,4,#320*6
 4610    MOV2,#96:MOV10,#48:BL inheretodeletenext
 4620   LDMFD13!,{15}
 4630  .switchiton:MOV0,#&10C0:LDMIA0,{0}:FNadr(1,"screencopy",1)
 4640   FNadd(0,0,"240+88*320"):FNadd(1,1,"240+88*320"):MOV2,#96
 4650   .kennethfiggis:]FORA%=1TO2:[OPTpass:LDMIA1!,{3-10}:STMIA0!,{3-10}:]NEXT:[OPTpass
 4660    LDMIA1!,{3-6}:STMIA0!,{3-6}:ADD0,0,#240:ADD1,1,#240:SUBS2,2,#1:BNE kennethfiggis
 4670   LDR0,newbrick:MOV0,0,LSL#2:FNadr(3,"spritedata",1)
 4680    LDR4,[3,0,LSL#2]:ADD3,3,4:MOV4,#356:LDMIA4,{4}:FNadd(4,4,"263+28*320")
 4690    CMP0,#8:ADDPL4,4,#4:CMP0,#12:SUBMI4,4,#12*320:CMP0,#4:ADDEQ4,4,#320*6
 4700    MOV2,#96:MOV10,#48:BL inheretoprintnext
 4710   LDMFD13!,{15}
 4720 
 4730 .nex:&0
 4740 
 4750 .bindle1:="<Tertis$Dir>Data.BindleTwo":=0:ALIGN
 4760 .bindle2:="<Tertis$Dir>Data.BindleOne":=0:ALIGN
 4770 .thatsincredibleandmaa:="<Tertis$Dir>Data.AllMods":=0:ALIGN
 4780 .thatsincredibleandall:="<Tertis$Dir>Data.FootBall":=0:ALIGN
 4790 
 4800 .mynamestrang:="Thunk":=0:ALIGN
 4810 
 4820 .r13storeyworey:&0:&0
 4830 
 4840 .screencopyright:&0
 4850 
 4860 .intovolume:&0:.tetrisvolume:&0:.intofx200:&0:.intofx229:&0:.intofx4:&0
 4870 .intoenable:&0:.intoconfigure:&0:.intotuning:&0
 4880 
 4890 .game:.tetcodest
 4900 ADR0,r13storeyworey:STMIA0,{13,14}:MOV13,#&8100:SUB13,13,#4:STMFD13!,{14}
 4910  MOV0,#200:MOV1,#3:MOV2,#0:SWI"OS_Byte":STR1,intofx200
 4920  MOV0,#0:SWI"Sound_Volume":STR0,intovolume:MOV0,0,LSL#4:STR0,tetrisvolume
 4930  MOV0,#1:SWI"Sound_Enable":STR0,intoenable
 4940  MOV0,#0:SWI"Sound_Tuning":STR0,intotuning
 4950  BL saveattatchedvoices
 4960 
 4970  MOV0,#16:ADR1,thatsincredibleandmaa:FNadr(2,"screencopy",1):MOV3,#0:SWI"XOS_File":SWIVS 256+7
 4980   FNadr(0,"screencopy",1):MOV2,#&8100:BL decompress
 4990 
 5000  MOV0,#8:MOV1,#0:MOV2,1:MOV3,2:MOV4,3:SWI"Sound_Configure":STR0,intoconfigure
 5010   MOV12,#&8100:MOV11,#0:.modulinit
 5020    LDR10,[12,11,LSL#2]:ADD1,10,12:MOV0,#10:SWI"XOS_Module":ADD11,11,#1:CMP11,#9:BNE modulinit
 5030 
 5040  MOV0,#&10:FNadr(1,"VIDDLEWIDDLE",1):MOV2,#123:SWI"OS_Claim"
 5050   MOV0,#2:SWI"Sound_Enable":BL TUNE2bkp:MOV0,#14:MOV1,#4:SWI"OS_Byte"
 5060 
 5070  MOV0,#&10C:LDMIA0,{0}:ADD0,0,#&A4000:FNstr(0,1,"rnd_buffer",1)
 5080  MOV0,#229:MOV1,#1:MOV2,#0:SWI"OS_Byte":STR1,intofx229
 5090  MOV0,#4:MOV1,#1:SWI"OS_Byte":STR1,intofx4
 5100 
 5110  MOV0,#16:FNadr(1,"keyslo",1):FNadr(2,"dropkey",1):MOV3,#0:SWI"XOS_File":SWIVS 256+7
 5120  MOV0,#16:FNadr(1,"hisclo",1):FNadr(2,"hinos",1):MOV3,#0:SWI"XOS_File":SWIVS 256+7
 5130 
 5140  BL chekhiscores
 5150 
 5160  LDR0,alternate:TEQ0,#0:BNE munch
 5170   FNadr(0,"mangroves",1):MOV1,#0:STRB1,[0,#255]:MOV1,#1:STRB1,[0,#215]:MOV1,#2:STRB1,[0,#223]
 5180   MOV1,#3:STRB1,[0,#219]:MOV1,#4:STRB1,[0,#251]:MOV1,#5:STRB1,[0,#243]:MOV1,#6:STRB1,[0,#247]
 5190   FNadr(0,"bindle1",1):B nunch
 5200  .munch
 5210   FNadr(0,"mangroves",1):MOV1,#255:STRB1,[0,#255]:STRB1,[0,#215]:STRB1,[0,#223]:STRB1,[0,#219]
 5220   STRB1,[0,#251]:STRB1,[0,#243]:STRB1,[0,#247]:FNadr(0,"bindle2",1)
 5230  .nunch:BL loadbindles
 5240 
 5250  MOV0,#19:SWI"OS_Byte":SWI 278:SWI 256+13:SWI"OS_RemoveCursors":MOV0,#0:SWI"XEnhancer_Clock"
 5260 
 5270  MOV0,#16:ADR1,thatsincredibleandall:FNadr(2,"screencopy",1):MOV3,#0:SWI"XOS_File":SWIVS 256+7
 5280   FNadr(0,"screencopy",1):MOV2,#356:LDMIA2,{2}:ADD2,2,#81920:BL decompress
 5290 
 5300  MOV0,#19:SWI"OS_Byte":SWI 256+19:SWI 256+0:SWI 256+24:SWI 256+48:SWI 256+48:SWI 256+7*16
 5310   MOV0,#356:LDMIA0,{0}:ADD1,0,#81920:MOV2,#81920/4/8
 5320   .zoodeccoplp:LDMIA1!,{3-10}:STMIA0!,{3-10}:SUBS2,2,#1:BNE zoodeccoplp
 5330 
 5340  BL zootitel
 5350 
 5360  MOV0,#1:FNadr(1,"mynamestrang",0):SWI"Sound_AttachNamedVoice"
 5370  MOV0,#8:FNadr(1,"mynamestrang",0):SWI"Sound_AttachNamedVoice"
 5380  ADR14,innewgame:B thingi
 5390 
 5400  FNuserdata
 5410 
 5420 .innewgame
 5430  FNldr(0,"defolnx",1):STR0,nex:FNldr(0,"maxlevl",1):STR0,exmax
 5440   MOV0,#1:STR0,dropusedalot:STR0,dropusedmuchly
 5450 
 5460  BL startup
 5470 
 5480  LDR0,screencopyright:TEQ0,#0:BNE nodecompactscreencopy
 5490   FNadr(0,"gamescdat",1):FNadr(2,"screencopy",1):BL decompress:MOV0,#1:STR0,screencopyright
 5500  .nodecompactscreencopy
 5510  
 5520  SWI 256+22:SWI 256+13:SWI"OS_RemoveCursors":MOV0,#0:SWI"XEnhancer_Clock"
 5530   MOV0,#356:LDR0,[0]:FNadr(1,"screencopy",1):MOV2,#81920/40
 5540   .ziple:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:SUBS 2,2,#1:BNE ziple
 5550 
 5560  MOV0,#0:STR0,sc:FNstr(0,1,"lines",1):STR0,speed
 5570   ADR2,bricks:MOV3,0:STMIA2!,{0,3}:STMIA2!,{0,3}:STMIA2!,{0,3}:STMIA2,{0}
 5580 
 5590  FNldr(1,"newinlevl",1):FNldr(2,"maxlevl",1):CMP1,2:MOVGE1,2:STR1,level
 5600  TEQ1,#0:BEQ levelzeroman
 5610   FNadr(2,"varspeeds",1):LDRB2,[2,1]
 5620   FNldr(3,"skillev",1):CMP3,#2:MOVLT2,2,ASR#1:MOVGT2,2,LSL#1:STR2,speed
 5630  .levelzeroman
 5640  FNadr(0,"nobrix",1):LDR0,[0,1,LSL#2]:STR0,nolinesleft
 5650 
 5660  BL clearscreen
 5670 
 5680  .alsk:BL random:AND0,0,#7:TEQ0,#7:BEQ alsk:STR0,newbrick:BL SNGBEGSETUP
 5690 
 5700  MOV0,#1:STR0,ingamnall:LDR0,nolinesleft:BL printnolinesleft
 5710 
 5720 .gameloop1
 5730  FNldr(0,"skillev",1):STR0,fadskil:BL scorer
 5740  LDRB0,nex:MOVS 0,0:BEQ nnxasdf:LDR0,level:MOVS0,0:BEQ nnxasdf
 5750   LDR0,newbrick:MOV0,0,LSL#2:FNadr(3,"spritedata",1):LDR4,[3,0,LSL#2]:ADD3,3,4
 5760   MOV4,#356:LDMIA4,{4}:FNadd(4,4,"263+28*320"):CMP0,#8:ADDPL4,4,#4
 5770   CMP0,#12:SUBMI4,4,#12*320:CMP0,#4:ADDEQ4,4,#320*6:MOV2,#96:MOV10,#48:BL inheretoprintnext
 5780  .nnxasdf
 5790  FNwt:SWI"OS_Byte":MOV0,#106:MOV1,#0:SWI"OS_Byte"
 5800  FNadr(0,"levelfills",1):LDR1,level:LDR1,[0,1,LSL#2]:TEQ1,#0:BEQ nolevelfills2:ADD12,0,1
 5810  .levelfilllop2:LDMIA 12!,{0-2}:CMP0,#0:BMI nolevelfills2
 5820   STMFD13!,{0-2,12}:BL printblock:LDMFD13,{0-2}:BL printblockextra:BL wooter:LDMFD13!,{0-2,12}
 5830   MVN3,#0:.loopdivby122:SUBS 1,1,#12:ADD3,3,#1:BPL loopdivby122
 5840   MOV1,3:BL dead:BL gotopausornot:B levelfilllop2
 5850  .nolevelfills2
 5860  MOV0,#0:STR0,nexusedalways
 5870  .gameloop
 5880   MOV0,#0:STR0,nexusednow
 5890   FNldr(0,"contin",1):TEQ0,#0:BNE ncontin
 5900    LDR0,speed:LDR1,speedweed:ADD1,1,#1:ADD0,0,1,ASR#3:AND1,1,#7:STR1,speedweed:STR0,speed
 5910    MOV0,#1:STR0,nolinesleft:MOV0,#0:STR0,level
 5920   .ncontin
 5930   LDR0,nolinesleft:TEQ0,#0:BLE upalevel
 5940   LDR0,lines:MOV1,#54:MOV2,#54:BL thouprint:FNwt:SWI"OS_Byte"
 5950   LDR0,level:MOV1,#54:MOV2,#38:FNldr(3,"contin",1):MOVS3,3:BLNE thouprint:FNwt:SWI"OS_Byte"
 5960   LDR0,newbrick:STR0,exnewbrick:STR0,brick
 5970   .gink:BL random:AND 0,0,#7:CMP 0,#7:BEQ gink:STR0,newbrick
 5980   LDR0,brick:LDR1,newbrick:CMP0,1:BEQ theyarethesane
 5990    MOV0,0,LSL#2:FNadr(3,"spritedata",1):LDR4,[3,0,LSL#2]:ADD3,3,4
 6000    MOV4,#356:LDMIA4,{4}:FNadd(4,4,"263+28*320"):CMP0,#8:ADDPL4,4,#4
 6010    CMP0,#12:SUBMI4,4,#12*320:CMP0,#4:ADDEQ4,4,#320*6:MOV2,#96:MOV10,#48:BL inheretodeletenext
 6020   .theyarethesane
 6030   MOV0,#12*16:STR0,oy:STR0,y
 6040   MOV0,#0:STR0,op:STR0,ps
 6050   MOV0,#6:STR0,ox:STR0,x
 6060   LDRB0,nex:MOVS 0,0:BEQ nnx
 6070    FNldr(0,"bonusques",1):TEQ0,#0:BEQ yyx
 6080     LDR0,level:CMP0,#10:BLT yyx:BL replaceandysyoke:B nnx
 6090     .yyx:MOV0,#1:STR0,nexusednow:MOV0,#1:STR0,nexusedalways
 6100      LDR0,newbrick:MOV0,0,LSL#2:FNadr(3,"spritedata",1):LDR4,[3,0,LSL#2]:ADD3,3,4
 6110      MOV4,#356:LDMIA4,{4}:FNadd(4,4,"263+28*320"):CMP0,#8:ADDPL4,4,#4
 6120      CMP0,#12:SUBMI4,4,#12*320:CMP0,#4:ADDEQ4,4,#320*6:MOV2,#96:MOV10,#48:BL inheretoprintnext
 6130   .nnx
 6140   LDR1,exnewbrick:LDR0,newbrick:TEQ0,1:BLNE SNGBEGSETUP
 6150   LDR0,ps:LDR3,brick:ADD0,0,3,LSL#2:LDR1,x:LDR2,y:MOV2,2,LSR#4
 6160    BL checkblock:TEQ0,#0:BNE donngon
 6170   .inloop
 6180    FNldr(0,"bonusques",1):TEQ0,#0:BEQ exrots
 6190     FNadr(0,"bonustimer",1):LDMIA0,{1}:SUBS1,1,#1:STR1,[0]:BGE gauge
 6200      MOV0,#1:MVN1,#11:MOV2,#&5200:MOV3,#254:FNldr(4,"soun2ob",0):TEQ4,#0:SWIEQ "Sound_Control"
 6210      MOV12,#25:.gagle:FNwt:SWI"OS_Byte":SUBS12,12,#1:BNE gagle:B upalevel
 6220     .gauge:MOV0,#&10C0:LDMIA0,{0}:FNadr(2,"screencopy",1):SUB2,2,0:FNadd(0,0,"81920-8*320+12")
 6230      MOV3,1,LSR#3:AND3,3,#63:ADD3,3,3,LSL#2:SUB0,0,3,LSL#6:MOV3,1,LSR#9:ADD3,3,3,LSL#2
 6240      ADD0,0,3,LSL#2:ADD2,2,0:LDMIA 2,{3-6}:STMIA0,{3-6}
 6250      FNldr(0,"skillev",1):CMP0,#3:BLT noexrots
 6260    .exrots
 6270     LDR0,level:FNadr(1,"effex",1):LDRB12,[0,1]
 6280      BL random:TST12,#1:BEQ bakfromsumwere:CMP 0,#254<<16:BLS addablock:.bakfromsumwere
 6290      BL random:TST12,#2:BEQ bakfromsumweretoo:CMP 0,#254<<17:BLS delablock:.bakfromsumweretoo
 6300      BL random:TST12,#4:BEQ nopossiblror:CMP0,#254<<15:BHI nopossiblror
 6310       ANDS0,0,#1:BEQ rotlrite:BNE rotlleft:.bakfromsumwerenew:.nopossiblror
 6320      BL random:TST12,#8:BEQ nopossiblroo:CMP0,#254<<16:BHI nopossiblroo
 6330       ANDS0,0,#1:BEQ rotorite:BNE rotoleft:.bakfromsumwereneo:.nopossiblroo
 6340      BL random:TST12,#16:BEQ bakfromsumwereelse:CMP 0,#254<<15:BLS addaro:.bakfromsumwereelse
 6350      BL random:TST12,#32:BEQ nopossiblshiftcol:CMP 0,#254<<16:BHI nopossiblshiftcol
 6360       ANDS0,0,#1:BEQ shiftcolup:BNE shiftcoldn:.bakfromsumwereelseagnnew:.nopossiblshiftcol
 6370    .noexrots
 6380    BL gotopausornot
 6390    MOV0,#129:MOV2,#255:MVN1,#29:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ iquatit
 6400    MOV0,#129:MOV2,#255:MVN1,#112:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BEQ iquatit
 6410    MOV0,#129:MOV2,#255:MVN1,#117:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255
 6420     LDR3,dskk:MOVNE3,#0:MOVEQS3,3:BNE notatalldskk
 6430      FNadr(1,"skillev",1):LDR0,[1]:SUBS0,0,#1:BLE notatalldskk:STR0,[1]
 6440      MOV0,#1:MVN1,#9:MOV2,#&7400:MOV3,#254:FNldr(4,"soun2ob",0):TEQ4,#0:SWIEQ "Sound_Control"
 6450     MOV3,#255:.notatalldskk:STR3,dskk
 6460    MOV0,#129:MOV2,#255:FNldr(1,"rotkey",1):SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notrotate
 6470     LDR0,ps:LDR1,x:LDR2,y:MOV2,2,LSR #4:FNldr(3,"direxn",1):ADD0,0,3:AND0,0,#3
 6480      LDR3,brick:ADD0,0,3,LSL#2:BL checkblock:TEQ0,#0:BNE notrotate
 6490       LDR2,ps:FNldr(0,"direxn",1):ADD2,2,0:AND2,2,#3:LDR0,timeps:TEQ0,#0:STREQ2,ps
 6500       MOV0,#25:STR0,timeps:B donerotatin
 6510    .notrotate:MOV0,#0:STR0,timeps:.donerotatin
 6520    MOV0,#129:MOV2,#255:FNldr(1,"rightkey",1):SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:AND3,2,#255
 6530     FNldr(1,"leftkey",1):SWIEQ"OS_Byte":TEQEQ1,#255:TEQEQ2,#255:BEQ doneleftin
 6540     TEQ3,#255:BNE notright
 6550      LDR0,timer:SUBS 0,0,#1:STR0,timer:BGT donerightin
 6560      LDR0,ps:LDR1,x:LDR2,y:MOV2,2,LSR#4:ADD1,1,#1:LDR3,brick:ADD0,0,3,LSL #2
 6570       BL checkblock:TEQ0,#0:BNE notright
 6580      LDR2,x:ADD2,2,#1:LDR0,timer:STR2,x:CMP0,#0:MOVMI0,#delay:MOVEQ0,#rep:STR0,timer
 6590     B donerightin
 6600    .notright:MOV0,#0:STR0,timer:.donerightin
 6610     MOV0,#129:MOV2,#255:FNldr(1,"leftkey",1):SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notleft
 6620      LDR0,timel:SUBS0,0,#1:STR0,timel:BGT doneleftin
 6630      LDR0,ps:LDR1,x:LDR2,y:MOV2,2,LSR#4:SUB1,1,#1:LDR3,brick:ADD0,0,3,LSL#2
 6640       BL checkblock:TEQ0,#0:BNE notleft
 6650      LDR2,x:SUB2,2,#1:LDR0,timel:STR2,x:CMP0,#0:MOVMI0,#delay:MOVEQ0,#rep:STR0,timel
 6660     B doneleftin
 6670    .notleft:MOV0,#0:STR0,timel:.doneleftin
 6680    LDR0,ps:LDR3,brick:ADD0,0,3,LSL#2:LDR1,x:ADD1,1,1,LSL #1:MOV1,1,LSL#2:LDR2,y:MOV2,2,LSR#4
 6690     FNadr(6,"threeregs",1):STMIA6,{0-2}
 6700    LDR0,op:LDR1,ox:LDR2,oy:LDR3,x:LDR4,ps:LDR5,brick:ADD0,0,5,LSL#2:ADD4,4,5,LSL#2
 6710     FNadr(6,"fiveregs",1):STMIA6,{0-4}
 6720    LDR10,y:MOV10,10,LSR#4:LDR11,oy:MOV11,11,LSR#4:SUBS10,10,11
 6730     LDR0,ps:LDR3,brick:ADD0,0,3,LSL #2:LDR1,x:ADD1,1,1,LSL#1:MOV1,1,LSL#2:LDR2,y:MOV2,2,LSR#4
 6740     FNadr(6,"fourregs",1):STMIA6,{0-2,10}
 6750    MOV1,#1:FNstr(1,0,"maininloopthing",1)
 6760     BL ACTNEXT:FNwt:SWI"OS_Byte"
 6770     FNadr(6,"fourregs",1):LDMIA6,{0-2,10}:MOVS10,10:BLE nofandowy:SUB2,2,10
 6780      .gingawoogy:BL delblock2:ADD2,2,#1:SUBS 10,10,#1:BNE gingawoogy:.nofandowy
 6790     FNadr(6,"fiveregs",0):LDMIA6,{0-4}:BL del3
 6800     FNadr(6,"threeregs",0):LDMIA6,{0-2}:BL printblock
 6810     FNldr(0,"nex",1):MOVS0,0:BNE noglscolN
 6820      BL backinrepyoke:B noglscolM:.noglscolN
 6830      BL trireality:.noglscolM
 6840     BL starerer
 6850    MOV1,#0:STR1,maininloopthing
 6860    LDR1,x:STR1,ox:LDR2,y:STR2,oy:ADD2,2,#8:STR2,y:LDR0,ps:STR0,op
 6870    LDR3,brick:ADD0,0,3,LSL#2:LDR3,speed:AND3,3,#15:ADD2,2,3:MOV2,2,LSR#4
 6880     BL checkblock:TEQ0,#0:BNE nomore
 6890      FNldr(12,"speed",1):FNadr(4,"y",1):LDMIA4,{2}:AND3,12,#15:ADD2,2,3:STMIA4,{2}
 6900      MOVS12,12,LSR #4:BEQ nomore
 6910      .loopspeed
 6920       FNldr(0,"ps",1):FNldr(3,"brick",1):ADD0,0,3,LSL#2:FNldr(1,"x",1):FNldr(2,"y",1)
 6930        ADD2,2,#16:MOV2,2,LSR #4:BL checkblock:TEQ0,#0:BNE nomore
 6940       FNlad(2,3,"y",1):ADD2,2,#16:STMIA3,{2}
 6950      SUBS 12,12,#1:BNE loopspeed
 6960    .nomore
 6970    MOV0,#129:FNldr(1,"dropkey",1):MOV2,#255:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255
 6980     MOVNE1,#0:STRNE1,droppaus:STRNE1,dropusedalot:STRNE1,dropusedmuchly:BNE notdrop
 6990     LDR1,droppaus:SUBS1,1,#1:STRPL1,droppaus:BGT notdrop
 7000     FNlad(0,11,"sc",1):FNldr(3,"nexusednow",1):TEQ3,#0:MOVNE3,#1:MOVEQ3,#2
 7010      FNldr(12,"skillev",1):CMP12,#2:MOVLT3,3,ASR#1:MOVGT3,3,LSL#1:ADD0,0,3:STMIA11,{0}
 7020     MOV12,#8:.droploop
 7030      FNldr(0,"ps",1):FNldr(3,"brick",1):ADD0,0,3,LSL #2:FNldr(1,"x",1):FNldr(2,"y",1)
 7040       ADD2,2,#16:MOV2,2,LSR #4:BL checkblock:TEQ0,#0:BNE notdrop
 7050      FNlad(2,3,"y",1):ADD2,2,#16:STMIA3,{2}
 7060     SUBS 12,12,#1:BNE droploop
 7070    .notdrop
 7080    FNldr(0,"ps",1):FNldr(3,"brick",1):FNldr(1,"x",1):FNldr(2,"y",1):ADD0,0,3,LSL#2
 7090     MOV2,2,LSR #4:BL checkblock:TEQ0,#0:LDR0,lasm:SUB0,0,#1:STR0,lasm:BEQ inloop
 7100   .nomoreinloop
 7110    LDR0,lasm:MOVS0,0:MOVMI0,#4:STRMI0,lasm:MOVMI0,#0:STRMI0,lasso
 7120    MOV0,#1:MVN1,#10:MOV2,#&7B00:MOV3,#254:FNldr(4,"soun2ob",0)
 7130     TEQ4,#0:LDREQ4,lasso:TEQEQ4,#0:SWIEQ"Sound_Control":MOV0,#1:STR0,lasso
 7140    FNadr(2,"lasminmo",0):LDMIA2,{0}:SUBS0,0,#1:STMIA2,{0}
 7150     FNadr(1,"y",1):LDMPLIA1,{0}:SUBPL0,0,#16:STMPLIA1,{0}:BPL inloop
 7160    MOV0,#2:STMIA2,{0}:MOV0,#0:STR0,lasso
 7170    FNwt:SWI"OS_Byte":BL gauger
 7180    FNldr(3,"brick",1):FNadr(4,"bricks",1):LDR5,[4,3,LSL#2]!
 7190     ADD5,5,#1:STMIA4,{5}:BL printbricknos
 7200    FNlad(3,5,"sc",1):FNldr(2,"y",1):MOV12,2,ASR#7:ADD12,12,#2:FNldr(4,"level",1)
 7210     ADD12,12,4,ASR#1:FNldr(4,"nexusednow",1):TEQ4,#0:SUBNE12,12,12,ASR#2
 7220     FNldr(4,"skillev",1):CMP4,#2:MOVLT12,12,ASR#1:MOVGT12,12,LSL#1:ADD3,3,12:STMIA5,{3}
 7230    FNldr(0,"ps",1):FNldr(3,"brick",1):ADD0,0,3,LSL #2
 7240     FNldr(1,"x",1):FNldr(2,"y",1):SUB2,2,#16:MOV2,2,LSR #4:BL dead
 7250    FNldr(0,"ps",1):FNldr(3,"brick",1):ADD0,0,3,LSL #2:FNldr(1,"x",1)
 7260     ADD1,1,1,LSL#1:MOV1,1,LSL#2:FNldr(2,"y",1):MOV2,2,LSR#4:SUB2,2,#1:BL printblockextra
 7270   FNwt:SWI"OS_Byte":BL scorer:BL gauger
 7280   BL testlines:FNldrb(0,"linefin",1):TEQ0,#0:BLNE movelines
 7290   FNwt:SWI"OS_Byte":MOV12,#4:STR12,droppaus
 7300  B gameloop
 7310 
 7320 .maininloopthing:&0
 7330 .threeregs:FNalsp(3*4):.fourregs:FNalsp(4*4):.fiveregs:FNalsp(5*4)
 7340 .droppaus:&0:.dropusedalot:&0:.dropusedmuchly:&0
 7350 .lasso:&0:.lasminmo:&2:.lasm:&0
 7360 
 7370 .donngon
 7380  FNldr(0,"bonusques",1):TEQ0,#0:BNE upalevel
 7390 .iquatit
 7400  MOV0,#0:FNstr(0,1,"bonusques",1):FNstr(0,1,"afterbon",1)
 7410  FNldr(0,"fadskil",1):FNstr(0,1,"skillev",1)
 7420  BL scorer
 7430 ADR14,backfromTUNE2:B TUNE2
 7440 
 7450 .uvewun
 7460  MOV0,#0:FNadr(2,"ingamnall",1):STMIA2,{0}
 7470  MOV0,#16384*2:FNldr(2,"skillev",1):MOV0,0,LSL2:FNlad(3,5,"sc",1):ADD3,3,0:STMIA5,{3}
 7480  BL scorer:BL powerstove
 7490  BL CODE2:MOV0,#113:MOV1,#1:SWI"OS_Byte":MOV0,#112:MOV1,#1:SWI"OS_Byte"
 7500  FNadr(0,"gamescdat",1):FNadr(2,"screencopy",1):BL decompress
 7510  MOV0,#1:FNadr(1,"screencopyright",1):STMIA1,{0}
 7520 ADR14,backfromTUNE2:B TUNE2
 7530 
 7540 .souques:&0:.sounob:&0
 7550 .sou2ques:&0:.soun2ob:&0
 7560 
 7570 .sa2
 7580  FNadr(0,"hinos",1):MOV1,#204/4:MOV3,#0:MOV4,#0
 7590  .checsl2O:LDMIA 0!,{5}:EOR 3,3,5:ADD4,4,5:SUBS1,1,#1:BNE checsl2O
 7600  EOR5,3,4:ADD6,3,4:STMIA0!,{3-6}
 7610  MOV0,#10:FNadr(1,"strangsavescors",1):FNmov(2,"&FFD")
 7620   FNadr(4,"hinos",1):ADD5,4,#endhiscores-hinos:SWI"XOS_File":SWIVS 256+7
 7630 MOVS15,14
 7640 
 7650 .dontdothebluefade:&0
 7660 
 7670 .backfromTUNE2
 7680  FNldr(0,"maxlevl",1):FNldr(1,"exmax",1):CMP0,1:BLNE sa2
 7690  MOV0,#0:STR0,dontdothebluefade
 7700  MOV0,#356:LDMIA0,{0}:FNadd(0,0,"112+8*320"):FNadr(1,"screencopy",1):FNadd(1,1,"112+8*320")
 7710   MOV2,#15:ADD3,0,#116:ADD4,1,#116
 7720  .ohmygoditsajohnny:STMFD13!,{0-4,14}:MOV14,#240:.thatsnotmetal
 7730   LDR5,[1],#320:STR5,[0],#320:LDR5,[4],#320:STR5,[3],#320:SUBS14,14,#1:BNE thatsnotmetal
 7740   LDMFD13!,{0-4,14}:ADD0,0,#4:ADD1,1,#4:SUB3,3,#4:SUB4,4,#4
 7750   STMFD13!,{0-2}:FNwt:SWI"OS_Byte":LDMFD13!,{0-2}
 7760  SUBS2,2,#1:BNE ohmygoditsajohnny
 7770  BL wooter:FNldr(0,"sc",1):FNadr(1,"numabb",1):MOV2,#7:SWI"OS_BinaryToDecimal"
 7780   ADD1,1,2,LSR#1:SUB1,1,#3:FNadr(0,"numad",0):MOV2,#6
 7790   .askjhaDb:LDRB3,[1],#1:STRB3,[0],#1:SUBS2,2,#1:BPL askjhaDb
 7800  SWI 256+5:MOV10,#448:MOV11,#620:ADR12,stB:BL printthan:BL wooter
 7810  MOV10,#448:MOV11,#620-108:ADR12,stC:BL printthan:BL wooter
 7820  MOV10,#448:MOV11,#620-108-64:ADR12,stD:BL printthan:BL wooter
 7830  BL losekeys:MOV12,#100
 7840  .ononotogon
 7850   FNwt:SWI"OS_Byte":MOV0,#129:MOV1,#0:MOV2,1:SWI"OS_Byte":MOV4,1:SWI"OS_Mouse"
 7860    TEQ4,#255:TEQEQ2,#0:MOVNE0,#1:STRNE0,dontdothebluefade:BNE stopthisstupidpause
 7870  SUBS12,12,#1:BNE ononotogon:.stopthisstupidpause
 7880  MOV0,#113:MOV1,#1:SWI"OS_Byte"
 7890  MOV0,#0:FNadr(1,"ingamnall",1):STR0,[1]
 7900  BL hiscores
 7910 B innewgame
 7920 
 7930 .fingol:&0
 7940 
 7950 .stB:="    Game Over":=0:ALIGN
 7960 .stC:=" Your score is":=0:ALIGN
 7970 .stD:="    ":.numad:="0          ":=0:ALIGN
 7980 
 7990 .lines:&0:.nolinesleft:&0
 8000 
 8010 .gauger:FNldr(0,"bonusques",1):TEQ0,#0:MOVEQS15,14
 8011  FNldr(0,"threednostop",1):TEQ0,#0:MOVNES15,14
 8050  FNlad(1,0,"bonustimer",1):SUBS1,1,#1:STMIA0,{1}:BMI noopgog
 8051   MOV0,#&10C0:LDMIA0,{0}:FNadr(2,"screencopy",1):SUB2,2,0:FNadd(0,0,"81920-8*320+12")
 8070    MOV3,1,LSR#3:AND3,3,#63:ADD3,3,3,LSL#2:SUB0,0,3,LSL#6:MOV3,1,LSR#9
 8080   ADD3,3,3,LSL#2:ADD0,0,3,LSL#2:ADD2,2,0:LDMIA2,{3-6}:STMIA0,{3-6}
 8081  .noopgog
 8090 MOVS15,14
 8100 
 8101 .gotopausornot
 8102 STMFD13!,{0-12,14}
 8110  MOV0,#129:MOV2,#255:MVN1,#113:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BLEQ pause
 8120  MOV0,#129:MOV2,#255:MVN1,#114:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255
 8121   MOVNE0,#0:STRNE0,souques:BNE nosoun2:LDR0,souques:TEQ0,#0:BNE nosoun2
 8122    MOV0,#255:STR0,souques:LDR0,sounob:EOR0,0,#255:STR0,sounob:.nosoun2
 8130  MOV0,#129:MOV2,#255:MVN1,#115:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255
 8131   MOVNE0,#0:STRNE0,sou2ques:BNE nosoun22:LDR0,sou2ques:TEQ0,#0:BNE nosoun22
 8132    MOV0,#255:STR0,sou2ques:LDR0,soun2ob:EOR0,0,#255:STR0,soun2ob:.nosoun22
 8150  MOV0,#129:MOV2,#255:MVN1,#22:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumedowntwo
 8160   FNlad(0,1,"tetrisvolume",1):SUBS2,0,#4:BMI notvolumedowntwo
 8161    STMIA1,{2}:TST0,#15:MOV0,2,ASR#4:SWIEQ"Sound_Volume":.notvolumedowntwo
 8180  MOV0,#129:MOV2,#255:MVN1,#118:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:BNE notvolumeuptwo
 8190   FNlad(0,1,"tetrisvolume",1):ADD0,0,#4:CMP0,#128<<4:BPL notvolumeuptwo
 8191    STMIA1,{0}:TST0,#15:MOV0,0,ASR#4:SWIEQ"Sound_Volume":.notvolumeuptwo
 8210  FNldr(0,"bonusques",1):TEQ0,#0:BEQ loveou:FNldr(0,"level",1):CMP0,#10:BPL hatrou:.loveou
 8240   MOV0,#129:MOV2,#255:MVN1,#20:SWI"OS_Byte":TEQ1,#255:TEQEQ2,#255:LDR12,fingol
 8241    MOVNE12,#0:BNE zinbol:TEQ12,#0:BNE zinbol:BL nextonoroff:MOV12,#255:.zinbol:STR12,fingol
 8260  .hatrou
 8270 LDMFD13!,{0-12,15}^
 8280 
 8281  FNscorecode
 8290  FNdeskwork
 8291 
 8300 .endcode
 8310 ]NEXT
 8320 
 8321  PRINT"Code ";endcode-code;" of ";memcode
 8330  FORA%=hinams TOeorchecksum-1:?A%=RND(255):NEXT
 8340  PROCGO
 8350  FORA%=0TO255:IF(A%AND127)<>64:!(tantab+A%*4)=TAN(A%*PI/128)*65536+.5
 8360   NEXT
 8370  PRINTALLCODE-BASECODE
 8380  SYS"OS_File",0,"<Tetris$Dir>Code.TetrisCode",BASECODE,desktopy,BASECODE,ALLCODE
 8390  IFQUIT:*CloseWin
 8391 
 8400 END
