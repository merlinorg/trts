   10 REM>TetrisLib
   20 DEFFNredefinekeys
   30 [OPTpass
   40  MOV0,#356:LDMIA0,{0}:ADD0,0,#64*640:MOV1,#256-64
   41   MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:MOV9,2
   42   .rearbnlp:]FORA%=1TO640/32:[OPTpass:STMIA0!,{2-9}:]NEXT:[OPTpass:SUBS1,1,#1:BNE rearbnlp
   50  MOV10,#0:MOV11,#78:FNadr(12,"butposexl",1)
   51  .vplooll:LDRB9,[12,10]:MOV7,#0
   52   .hplooll:MOV0,7:MOV1,11:MOV8,#0:BL prantnewbutt:ADD7,7,#34:SUBS9,9,#1:BNE hplooll
   53   ADD11,11,#17:ADD10,10,#1:CMP10,#8:BNE vplooll
   60  MOV0,#392:MOV1,#78:FNldr(8,"contin",1):EOR8,8,#1:MOV8,8,LSL#3
   61   ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
   70  MOV0,#392:MOV1,#78+17:FNldr(8,"alternate",1):MOV8,8,LSL#3
   71   ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
   80  MOV0,#0:MOV1,11:MOV8,#0:BL prantnewlongbutt:MOV0,#0:ADD1,11,#17
   81   MOV8,#0:BL prantnewlongbutt
   90  FNldr(0,"defolnx",1):TEQ0,#0:MOV0,#0:MOV1,#78+4*17:MOV8,#8
   91   ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BLNE prantnewbutt
  100  FNldr(0,"direxn",1):RSB0,0,#1:MOV1,#17:MUL 0,1,0:MOV1,#78+5*17:MOV8,#8
  101   ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  110  FNldr(0,"skillev",1):SUB0,0,#1:MOV1,#34:MUL 0,1,0:MOV1,#78+6*17:MOV8,#8
  111   ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  120  FNldr(0,"amzangnefect",1):MOV0,0,ASR#14:MOV1,#34:MUL 0,1,0:MOV1,#78+7*17:MOV8,#8
  121   ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  130  FNadr(12,"texter1",1):BL pratmanut
  140  BL prantredax:BL pingcrosby:BL pingcrosby2
  170  MOV12,#50:.lpmousof:SWI "OS_Mouse":SUBS12,12,#1:BPL lpmousof:MOVS 2,2:BNE lpmousof
  180  .manoylp
  190   .lpwoteformse:SWI "OS_Mouse":TST2,#7:BEQ lpwoteformse
  200   MOV3,#0:STMFD13!,{0-2}
  220   FNadr(10,"posnleft",1):FNadr(9,"leftkey",1):MOV7,#0:MOV8,#78
  221    FNadr(12,"texle",1):BL isitanewkey:LDMFD13,{0-2}
  240   FNadr(10,"posnright",1):FNadr(9,"rightkey",1):MOV7,#0:MOV8,#78+17
  241    FNadr(12,"texri",1):BL isitanewkey:LDMFD13,{0-2}
  250   FNadr(10,"posnrot",1):FNadr(9,"rotkey",1):MOV7,#0:MOV8,#78+17*2
  251    FNadr(12,"texro",1):BL isitanewkey:LDMFD13,{0-2}
  260   FNadr(10,"posndrop",1):FNadr(9,"dropkey",1):MOV7,#0:MOV8,#78+17*3
  261    FNadr(12,"texdr",1):BL isitanewkey:LDMFD13,{0-2}
  270   FNadr(10,"posn0",1):FNldr(2,"defolnx",1):TEQ2,#0:MOVNE2,#0:MOVEQ2,#255:STR2,[10,#20]
  271    MVNEQ2,#0:STR2,[10,#24]:MOVEQ6,#8:MOVNE6,#0:MOV7,#0:MOV8,#78+4*17:BL isthistheone
  280    FNldr(2,"defolnx",1):FNstr(2,1,"nex",1):LDMFD13,{0-2}
  300   FNadr(10,"posn1",1):FNldr(2,"direxn",1):CMP2,#1:MOVEQ6,#8:MOVNE6,#0:MOV7,#0:MOV8,#78+5*17
  301    BL isthistheone:LDMFD13,{0-2}
  320   FNadr(10,"posn2",1):FNldr(2,"direxn",1):CMP2,#1:MOVEQ6,#0:MOVNE6,#8:MOV7,#34:MOV8,#78+5*17
  321    BL isthistheone:LDMFD13,{0-2}
  340   FNadr(10,"posn3",1):FNldr(2,"skillev",1):CMP2,#2:MOVLT6,#8:MOVGE6,#0:MVNLT7,#0:MOVGE7,#34
  341    ADDGT7,7,#34:STR7,[10,#24]:MOV7,#0:MOV8,#78+6*17:BL isthistheone:LDMFD13,{0-2}
  360   FNadr(10,"posn4",1):FNldr(2,"skillev",1):CMP2,#2:MOVEQ6,#8:MOVNE6,#0:MVNEQ7,#0:MOVNE7,#0
  361    ADDGT7,7,#68:STR7,[10,#24]:MOV7,#34:MOV8,#78+6*17:BL isthistheone:LDMFD13,{0-2}
  380   FNadr(10,"posn5",1):FNldr(2,"skillev",1):CMP2,#2:MOVGT6,#8:MOVLE6,#0:MVNGT7,#0:MOVLE7,#0
  381    ADDEQ7,7,#34:STR7,[10,#24]:MOV7,#68:MOV8,#78+6*17:BL isthistheone
  390   LDMFD13!,{0-2}
  400  MOV7,#0:.marybluebird
  401   FNadr(10,"posn6",1):MOV6,#68:MUL 6,7,6:STR6,[10]:ADD6,6,#68:STR6,[10,#4]
  402    MOV6,7,LSL#14:STR6,[10,#20]:FNldr(5,"amzangnefect",1):MOV5,5,LSR#14
  403    MOV6,#34:CMP5,7:MVNEQ6,#0:MULNE 6,5,6:STR6,[10,#24]:MOVEQ6,#8:MOVNE6,#0
  404    STMFD13!,{7,1,2}:MOV5,#34:MUL 7,5,7:MOV8,#78+7*17:BL isthistheone:LDMFD13!,{7,1,2}
  405   ADD7,7,#1:CMP7,#10:BNE marybluebird
  420  STMFD13!,{0-2}:BL pingcrosby2:LDMFD13,{0-2}
  421  FNadr(10,"posn7",1):LDR9,[10]:CMP0,9:BMI robinreadbrest
  422   LDR9,[10,#4]:CMP0,9:BPL robinreadbrest:LDR9,[10,#8]:CMP1,9:BPL robinreadbrest
  423   LDR9,[10,#12]:CMP1,9:BMI robinreadbrest
  450   MOV0,#0:MOV1,#78+17*8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  460   MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
  470   .sushi:SWI "OS_Mouse":TST2,#7:BEQ robindied
  471    FNadr(10,"posn7",1):LDR9,[10]:CMP0,9:BMI robindied:LDR9,[10,#4]:CMP0,9:BPL robindied
  472    LDR9,[10,#8]:CMP1,9:BPL robindied:LDR9,[10,#12]:CMP1,9:BPL sushi:.robindied
  480   MOV0,#0:MOV1,#78+17*8:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  490   MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  500   B sa
  501 
  510 .pingcrosby:STMFD13!,{14}
  520 FNadr(0,"keybotable",1):FNldr(1,"leftkey",1):LDRB0,[0,-1]:MOV1,#9:MOV2,#82:MOV4,#&1C:BL printingfidget
  530 FNadr(0,"keybotable",1):FNldr(1,"rightkey",1):LDRB0,[0,-1]:MOV1,#9:MOV2,#99:MOV4,#&1C:BL printingfidget
  540 FNadr(0,"keybotable",1):FNldr(1,"rotkey",1):LDRB0,[0,-1]:MOV1,#9:MOV2,#99+17:MOV4,#&1C:BL printingfidget
  550 FNadr(0,"keybotable",1):FNldr(1,"dropkey",1):LDRB0,[0,-1]:MOV1,#9:MOV2,#99+17*2:MOV4,#&1C:BL printingfidget
  560 LDMFD13!,{15}^
  570 .pingcrosby2:STMFD13!,{14}:FNldr(2,"defolnx",1):MOVS2,2:BNE onkyo:MOV0,#ASC"N":MOV1,#9:MOV2,#99+17*3:MOV4,#&1C:BL printingfidget:.onkyo
  580 FNldr(2,"defolnx",1):MOVS2,2:BEQ ogopoloko:MOV0,#ASC"Y":MOV1,#9:MOV2,#99+17*3:MOV4,#&1C:BL printingfidget:.ogopoloko:FNldr(2,"direxn",1):CMP2,#1:BNE ogopoloko2:MOV0,#ASC"A":MOV1,#9:MOV2,#99+17*4:MOV4,#&1C:BL printingfidget
  590 .ogopoloko2:FNldr(2,"direxn",1):CMN2,#1:BNE ogopoloko3:MOV0,#ASC"C":MOV1,#9+34:MOV2,#99+17*4:MOV4,#&1C:BL printingfidget:.ogopoloko3:FNldr(2,"skillev",1):CMP2,#1:BNE ogopoloko4:MOV0,#ASC"0":MOV1,#9:MOV2,#99+17*5:MOV4,#&1C
  600 BL printingfidget:.ogopoloko4:FNldr(2,"skillev",1):CMP2,#2:BNE ogopoloko5:MOV0,#ASC"1":MOV1,#9+34:MOV2,#99+17*5:MOV4,#&1C:BL printingfidget:.ogopoloko5:FNldr(2,"skillev",1):CMP2,#3:BNE ogopoloko6:MOV0,#ASC"2":MOV1,#9+34*2
  610 MOV2,#99+17*5:MOV4,#&1C:BL printingfidget:.ogopoloko6:MOV0,#48:FNldr(5,"amzangnefect",1):MOV5,5,LSR#14:ADD0,0,5:MOV1,#9:MOV2,#34:MLA 1,2,5,1:MOV2,#99+17*6:MOV4,#&1C:BL printingfidget
  620 LDMFD13!,{15}^
  621 
  630 .bakfomsa
  640 MOV0,#0:MOV1,#78+17*8:MOV8,#0:BL prantnewlongbutt:.robinreadbrest:LDMFD13!,{0-2}
  650 STMFD13!,{0-2}:FNadr(10,"posnco",1):LDR9,[10]:CMP0,9:BMI nslco:LDR9,[10,#4]:CMP0,9:BPL nslco:LDR9,[10,#8]:CMP1,9:BPL nslco:LDR9,[10,#12]:CMP1,9:BMI nslco
  660 MOV0,#392:MOV1,#78:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  670 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  680 .sushco:SWI "OS_Mouse":TST2,#7:BEQ robindiedco:FNadr(10,"posnco",1):LDR9,[10]:CMP0,9:BMI robindiedco:LDR9,[10,#4]:CMP0,9:BPL robindiedco:LDR9,[10,#8]:CMP1,9:BPL robindiedco:LDR9,[10,#12]:CMP1,9:BPL sushco:.robindiedco
  690 FNadr(0,"contin",1):LDR8,[0]:EOR8,8,#1:STR8,[0]:EOR8,8,#1:MOV8,8,LSL#3:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:MOV0,#392:MOV1,#78:BL prantnewlongbutt
  700 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  710 .nslco:LDMFD13!,{0-2}
  720 STMFD13!,{0-2}:FNadr(10,"posnal",1):LDR9,[10]:CMP0,9:BMI nslal:LDR9,[10,#4]:CMP0,9:BPL nslal:LDR9,[10,#8]:CMP1,9:BPL nslal:LDR9,[10,#12]:CMP1,9:BMI nslal
  730 MOV0,#392:MOV1,#78+17:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  740 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  750 .sushal:SWI "OS_Mouse":TST2,#7:BEQ robindiedal:FNadr(10,"posnal",1):LDR9,[10]:CMP0,9:BMI robindiedal:LDR9,[10,#4]:CMP0,9:BPL robindiedal:LDR9,[10,#8]:CMP1,9:BPL robindiedal:LDR9,[10,#12]:CMP1,9:BPL sushal:.robindiedal
  760 FNadr(0,"alternate",1):LDR8,[0]:EOR8,8,#1:STR8,[0]
  770 FNldr(0,"alternate",1):MOVS0,0:BNE munch2:FNadr(0,"mangroves",1):MOV1,#0:STRB1,[0,#255]:MOV1,#1:STRB1,[0,#215]:MOV1,#2:STRB1,[0,#223]:MOV1,#3:STRB1,[0,#219]:MOV1,#4:STRB1,[0,#251]:MOV1,#5:STRB1,[0,#243]:MOV1,#6:STRB1,[0,#247]
  780 FNadr(0,"bindle1",1):B nunch2:.munch2:FNadr(0,"mangroves",1):MOV1,#255:STRB1,[0,#255]:STRB1,[0,#215]:STRB1,[0,#223]:STRB1,[0,#219]:STRB1,[0,#251]:STRB1,[0,#243]:STRB1,[0,#247]:FNadr(0,"bindle2",1):.nunch2:BL loadbindles
  790 FNadr(0,"alternate",1):LDR8,[0]:MOV8,8,LSL#3:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:MOV0,#392:MOV1,#78+17:BL prantnewlongbutt
  800 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  810 .nslal:LDMFD13!,{0-2}
  820 FNadr(10,"posn8",1):LDR9,[10]:CMP0,9:BMI manoylp:LDR9,[10,#4]:CMP0,9:BPL manoylp:LDR9,[10,#8]:CMP1,9:BPL manoylp:LDR9,[10,#12]:CMP1,9:BMI manoylp
  830 MOV0,#0:MOV1,#78+17*9:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  840 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  850 .sansui:SWI "OS_Mouse":TST2,#7:BEQ homeandaway:FNadr(10,"posn8",1):LDR9,[10]:CMP0,9:BMI homeandaway:LDR9,[10,#4]:CMP0,9:BPL homeandaway:LDR9,[10,#8]:CMP1,9:BPL homeandaway:LDR9,[10,#12]:CMP1,9:BPL sansui:.homeandaway
  860 MOV0,#0:MOV1,#78+17*9:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  870 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  880 ]=0
  890 
  900 DEFFNredeftem
  910 [OPTpass
  920 .mollyisok
  930  MOV6,#8:LDR3,[10,#16]:LDR4,[10,#20]:STR4,[3]:STMFD13!,{0-12,14}
  940   MOV0,7:MOV1,8:ORR8,6,6,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  950   MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):TEQ4,#0:SWIEQ "Sound_Control"
  960  LDMFD13!,{0-12,14}:MOV8,#0:LDR0,[10,#24]:LDR1,[10,#28]:MOVS0,0:BPL prantnewbutt:.noynex
  970 MOVS15,14
  980 
  990 .prantnewbutt
 1000  MOV2,#356:LDMIA2,{2}:ADD0,2,0:ADD1,1,1,LSL#2:ADD0,0,1,LSL#7
 1010  FNadr(1,"newbuttdata",1):MOV2,#16:.vlpnbut
 1020   ]FORC%=1TO2:[OPTpass:LDMIA1!,{3-6}:]FORB%=3TO6:[OPTpass:EOR B%,B%,8
 1030    STRB B%,[0],#1:]FORA%=1TO3:[OPTpass:MOV B%,B%,LSR#8:STRB B%,[0],#1:]NEXT,,:[OPTpass
 1040   ADD0,0,#640-32:SUBS2,2,#1:BNE vlpnbut
 1050 MOVS 15,14
 1060 
 1070 .prantnewlongbutt
 1080  MOV2,#356:LDMIA2,{2}:ADD0,2,0:ADD1,1,1,LSL#2:ADD0,0,1,LSL#7
 1090  FNadr(1,"newbuttdata",1):MOV2,#16:.vlpnlnbut
 1100   ]FORC%=1TO2:[OPTpass:LDMIA1!,{3-6}:]FORB%=3TO4+C%:[OPTpass:EOR B%,B%,8
 1110    STRB B%,[0],#1:]FORA%=1TO3:[OPTpass:MOV B%,B%,LSR#8:STRB B%,[0],#1:]NEXT,
 1120    IFC%=1:[OPTpass:EOR6,6,8:MOV7,#38:.vlpsknp:STRB6,[0],#1:SUBS7,7,#1:BNE vlpsknp:]
 1121    NEXT:[OPTpass
 1150   ADD0,0,#640:SUB0,0,#66:SUBS2,2,#1:BNE vlpnlnbut
 1160 MOVS 15,14
 1170 
 1180 .rwt2:STMFD 13!,{14}:.redl3:MOV 12,#0:.hooby2:STMFD 13!,{12}:MOV 0,#129:MOV 2,#255:MVN 1,12:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:LDMFD 13!,{12}:BEQ redl3:ADDNE 12,12,#1:CMP 12,#128:BNE hooby2
 1190 LDMFD 13!,{15}
 1200 .pratmanut:STMFD 13!,{14}:LDRB1,[12],#1:MOVS1,1:MOVEQ1,#344:LDRB2,[12],#1:.loop2textma:LDRB0,[12],#1:STMFD13!,{1-2,12}:MOV4,#196
 1210 BL printaletter15:LDMFD13!,{1-2,12}:ADD1,1,#16:LDRB0,[12]:CMP0,#255:BNE loop2textma:LDMFD13!,{15}
 1220 ]=0
 1230 
 1240 DEFFNspangled
 1250 [OPTpass
 1260 .powerstove
 1270 STMFD13!,{14}
 1280  MOV0,#0:FNstr(0,1,"screencopyright",1)
 1290   FNadr(0,"charas",2):FNadr(2,"screencopy",1):BL decompress
 1300  ADR10,manasra:.langp
 1310   LDMIA10!,{11,12}:.fogbank
 1320    LDRB0,[10],#1:MOV1,11:MOV2,12:BL prinatar:ADD11,11,#12:LDRB0,[10]:TEQ0,#0:BNE fogbank
 1330   ADD10,10,#3:BIC10,10,#3:LDMIA10,{11}:TEQ11,#0:BNE langp
 1340  FNldr(0,"skillev",1):CMP0,#3:BEQ hangoper
 1350   ADR10,manasrb:.langpB
 1360    LDMIA10!,{11-12}:.fogbankB
 1370     LDRB0,[10],#1:MOV1,11:MOV2,12:BL prinatar:ADD11,11,#12:LDRB0,[10]:TEQ0,#0:BNE fogbankB
 1380    ADD10,10,#3:BIC10,10,#3:LDMIA10,{11}:TEQ11,#0:BNE langpB
 1390   B hangoperC
 1400  .hangoper
 1410   ADR10,manasrc:.langpC
 1420    LDMIA10!,{11-12}:.fogbankC
 1430     LDRB0,[10],#1:MOV1,11:MOV2,12:BL prinatar:ADD11,11,#12:LDRB0,[10]:TEQ0,#0:BNE fogbankC
 1440    ADD10,10,#3:BIC10,10,#3:LDMIA10,{11}:TEQ11,#0:BNE langpC
 1450  .hangoperC
 1460 LDMFD13!,{15}
 1470 
 1480 .prinatar
 1490  SUB0,0,#32:FNadr(3,"screencopy",1):ADD0,3,0,LSL#8
 1500   MOV3,#&10C0:LDMIA3,{3}:ADD1,3,1:ADD2,2,2,LSL#2:ADD1,1,2,LSL#6:MOV9,#16:.laper
 1510    MOV8,#16:.lapor
 1520     LDRB6,[0],#1:CMP6,#8:MOVEQ6,#32:TEQ6,#0:STRNEB6,[1]:ADD1,1,#1:SUBS8,8,#1:BNE lapor
 1530    ADD1,1,#320-16:SUBS9,9,#1:BNE laper
 1540 MOVS15,14
 1550 
 1560 .manasra
 1570  &114:&16:="Well Done!":=0:ALIGN
 1580  &111:&32:="You've won":=0:ALIGN
 1590  &111:&48:="  TETRIS":=0:ALIGN:&0
 1600 .manasrb
 1610  &119:&80:="Next time":=0:ALIGN
 1620  &131:&96:=" try a":=0:ALIGN
 1630  &126:&112:=" harder":=0:ALIGN
 1640  &128:&128:=" level!":=0:ALIGN:&0
 1650 .manasrc
 1660  &118:&80:="What more":=0:ALIGN
 1670  &112:&96:="can I say?":=0:ALIGN
 1680  &120:&120:=" I lose. ":=0:ALIGN
 1690  &114:&144:=" You win.":=0:ALIGN:&0
 1700 ]=0
 1710 
 1720 DEFFNg
 1730  [OPTpass:ADDNE11,11,10,ASR#2:]
 1740 =0
 1750 
 1760 DEFFNmuc:[OPTpass
 1770  LDMIA10!,{5-9}:LDMIA11,{0-4}:ORR0,0,5:ORR1,1,6:ORR2,2,7:ORR3,3,8:ORR4,4,9
 1780  STMIA11,{0-4}:ADD11,11,#640
 1790 ]
 1800 =0
 1810 
 1820 DEFFNvingl:[OPTpass
 1830  .idealbase:&0:.idealoffset:&0:.idealtop:&0
 1840  .idealtop:&204:.idealbase:&308:.idealoffset:&-51*320*2
 1850 
 1860 .vingle
 1870 STMFD13!,{14}
 1880  LDR11,top:LDR12,base:BL vog
 1890  LDR0,idealtop:CMP0,11:SUBMI11,11,#2:STR11,top
 1900  LDR0,idealbase:CMP12,0:ADDMI12,12,#2:STR12,base
 1910  SWI 22:&0
 1920   MOV7,#&3400000:MOV0,#%10101100<<24:MOV1,#%10110000<<24:ADD0,0,#38<<14:ADD1,1,#38<<14
 1930   ADD0,0,11,LSL#12:ADD1,1,12,LSL#12:STMIA7,{0-1}
 1940  TEQP15,#0:&0
 1950 LDMFD 13!,{15}
 1960 
 1970 .vog
 1980 STMFD13!,{14}
 1990  LDR0,offset2ish:LDR1,idealoffset:CMP0,1:ADDMI0,0,#160:STR0,offset2ish
 2000   TST0,#32:SUBNE0,0,#160:TST0,#16:SUBNE0,0,#80:CMP0,#163840:SUBGE0,0,#163840:STR0,offset2
 2010  MOV0,#22:ADR1,osw:SWI"OS_Word"
 2020 LDMFD 13!,{15}
 2030 
 2040  .offset2ish:&0:=0:=0:=0:.osw:=2:.offset2:&0
 2050  .top:& 0:.base:& 0
 2060 ]
 2070 =0
 2080 
 2090 DEFFNwt
 2100  [OPTpass:MOV0,#19:]
 2110 =0
 2120 
 2130 DEFFNdc12(XA)
 2140  FORXB=1TO12:?P%=XA:P%+=1:NEXT
 2150 =0
 2160 
 2170 DEFFNdc13(XA)
 2180  ?P%=XA-3:P%+=1
 2190  FORXB=1TO11:?P%=XA:P%+=1:NEXT:
 2200 =0
 2210 
 2220 DEFFNSPOK(NOGM)
 2230  CASE NOGM OF
 2240   WHEN 0:=4
 2250   WHEN 1:=56
 2260   OTHERWISE:=212
 2270  ENDCASE
 2280 =0
 2290 
 2300 DEFFNdim(lENGTH)
 2310  PRESCODE=ALLCODE:ALLCODE=(ALLCODE+lENGTH+3)AND-4
 2320 =PRESCODE
 2330 
 2340 DEFPROCsmagolup(no,col)
 2350  FORA%=0TO143STEP8:SFACES?(144*no+A%+7)=col-3+((A%/8)AND3):NEXT
 2360 ENDPROC
