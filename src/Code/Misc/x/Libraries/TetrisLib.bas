   10 REM>TetrisLib
   20 DEFFNredefinekeys
   30 [OPTpass
   40 MOV0,#356:LDMIA0,{0}:ADD0,0,#64*640:MOV1,#256-64:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:MOV9,2:.rearbnlp:]FORA%=1TO640/32:[OPTpass:STMIA0!,{2-9}:]NEXT:[OPTpass:SUBS1,1,#1:BNE rearbnlp
   50 MOV10,#0:MOV11,#78:FNadr(12,"butposexl",1):.vplooll:LDRB9,[12,10]:MOV7,#0:.hplooll:MOV0,7:MOV1,11:MOV8,#0:BL prantnewbutt:ADD7,7,#34:SUBS9,9,#1:BNE hplooll:ADD11,11,#17:ADD10,10,#1:CMP10,#8:BNE vplooll
   60 MOV0,#392:MOV1,#78:FNldr(8,"contin",1):EOR8,8,#1:MOV8,8,LSL#3:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
   70 MOV0,#392:MOV1,#78+17:FNldr(8,"alternate",1):MOV8,8,LSL#3:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
   80 MOV0,#0:MOV1,11:MOV8,#0:BL prantnewlongbutt:MOV0,#0:ADD1,11,#17:MOV8,#0:BL prantnewlongbutt
   90 FNldr(0,"defolnx",1):MOVS0,0:BEQ nodefolnx:MOV0,#0:MOV1,#78+4*17:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt:.nodefolnx
  100 FNldr(0,"direxn",1):RSB0,0,#1:MOV1,#17:MUL 0,1,0:MOV1,#78+5*17:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  110 FNldr(0,"skillev",1):SUB0,0,#1:MOV1,#34:MUL 0,1,0:MOV1,#78+6*17:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  120 FNldr(0,"amzangnefect",1):MOV0,0,ASR#14:MOV1,#34:MUL 0,1,0:MOV1,#78+7*17:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt
  130 FNadr(12,"texter1",1):BL pratmanut
  140 BL prantredax
  150 BL pingcrosby
  160 BL pingcrosby2
  170 MOV12,#50:.lpmousof:SWI "OS_Mouse":SUBS12,12,#1:BPL lpmousof:MOVS 2,2:BNE lpmousof
  180 .manoylp
  190 .lpwoteformse:SWI "OS_Mouse":ANDS2,2,#4:BEQ lpwoteformse
  200 MOV3,#0
  210 STMFD13!,{0-2}
  220 FNadr(10,"posnleft",1):FNadr(9,"leftkey",1):MOV7,#0:MOV8,#78:FNadr(12,"texle",1):BL isitanewkey
  230 LDMFD13!,{0-2}:STMFD13!,{0-2}
  240 FNadr(10,"posnright",1):FNadr(9,"rightkey",1):MOV7,#0:MOV8,#78+17:FNadr(12,"texri",1):BL isitanewkey:LDMFD13!,{0-2}:STMFD13!,{0-2}
  250 FNadr(10,"posnrot",1):FNadr(9,"rotkey",1):MOV7,#0:MOV8,#78+17*2:FNadr(12,"texro",1):BL isitanewkey:LDMFD13!,{0-2}:STMFD13!,{0-2}
  260 FNadr(10,"posndrop",1):FNadr(9,"dropkey",1):MOV7,#0:MOV8,#78+17*3:FNadr(12,"texdr",1):BL isitanewkey:LDMFD13!,{0-2}:STMFD13!,{0-2}
  270 FNadr(10,"posn0",1):FNldr(2,"defolnx",1):EORS2,2,#255:STR2,[10,#20]:MOVEQ2,#0:MVNNE2,#0:STR2,[10,#24]:MOVNE6,#8:MOVEQ6,#0:MOV7,#0:MOV8,#78+4*17:BL isthistheone
  280 FNldr(2,"defolnx",1):FNadr(1,"nex",1):STR2,[1]
  290 LDMFD13!,{0-2}:STMFD13!,{0-2}
  300 FNadr(10,"posn1",1):FNldr(2,"direxn",1):CMP2,#1:MOVEQ6,#8:MOVNE6,#0:MOV7,#0:MOV8,#78+5*17:BL isthistheone
  310 LDMFD13!,{0-2}:STMFD13!,{0-2}
  320 FNadr(10,"posn2",1):FNldr(2,"direxn",1):CMP2,#1:MOVEQ6,#0:MOVNE6,#8:MOV7,#34:MOV8,#78+5*17:BL isthistheone
  330 LDMFD13!,{0-2}:STMFD13!,{0-2}
  340 FNadr(10,"posn3",1):FNldr(2,"skillev",1):CMP2,#1:MOVEQ6,#8:MOVNE6,#0:MVNEQ7,#0:MOVNE7,#34:CMP2,#3:ADDEQ7,7,#34:STR7,[10,#24]:MOV7,#0:MOV8,#78+6*17:BL isthistheone
  350 LDMFD13!,{0-2}:STMFD13!,{0-2}
  360 FNadr(10,"posn4",1):FNldr(2,"skillev",1):CMP2,#2:MOVEQ6,#8:MOVNE6,#0:MVNEQ7,#0:MOVNE7,#0:CMP2,#3:ADDEQ7,7,#68:STR7,[10,#24]:MOV7,#34:MOV8,#78+6*17:BL isthistheone
  370 LDMFD13!,{0-2}:STMFD13!,{0-2}
  380 FNadr(10,"posn5",1):FNldr(2,"skillev",1):CMP2,#3:MOVEQ6,#8:MOVNE6,#0:MVNEQ7,#0:MOVNE7,#0:CMP2,#2:ADDEQ7,7,#34:STR7,[10,#24]:MOV7,#68:MOV8,#78+6*17:BL isthistheone
  390 LDMFD13!,{0-2}
  400 MOV7,#0:.marybluebird:FNadr(10,"posn6",1):MOV6,#68:MUL 6,7,6:STR6,[10]:ADD6,6,#68:STR6,[10,#4]:MOV6,7,LSL#14:STR6,[10,#20]:FNldr(5,"amzangnefect",1):MOV5,5,LSR#14:MOV6,#34:CMP5,7:MVNEQ6,#0:MULNE 6,5,6:STR6,[10,#24]:MOVEQ6,#8
  410 MOVNE6,#0:STMFD13!,{7,1,2}:MOV5,#34:MUL 7,5,7:MOV8,#78+7*17:BL isthistheone:LDMFD13!,{7,1,2}:ADD7,7,#1:CMP7,#10:BNE marybluebird
  420 STMFD13!,{0-2}:BL pingcrosby2
  430 LDMFD13!,{0-2}
  440 STMFD13!,{0-2}:FNadr(10,"posn7",1):LDR9,[10]:CMP0,9:BMI robinreadbrest:LDR9,[10,#4]:CMP0,9:BPL robinreadbrest:LDR9,[10,#8]:CMP1,9:BPL robinreadbrest:LDR9,[10,#12]:CMP1,9:BMI robinreadbrest
  450 MOV0,#0:MOV1,#78+17*8:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  460 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  470 .sushi:SWI "OS_Mouse":ANDS2,2,#4:BEQ robindied:FNadr(10,"posn7",1):LDR9,[10]:CMP0,9:BMI robindied:LDR9,[10,#4]:CMP0,9:BPL robindied:LDR9,[10,#8]:CMP1,9:BPL robindied:LDR9,[10,#12]:CMP1,9:BPL sushi:.robindied
  480 MOV0,#0:MOV1,#78+17*8:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  490 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  500 B sa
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
  630 .bakfomsa
  640 MOV0,#0:MOV1,#78+17*8:MOV8,#0:BL prantnewlongbutt:.robinreadbrest:LDMFD13!,{0-2}
  650 STMFD13!,{0-2}:FNadr(10,"posnco",1):LDR9,[10]:CMP0,9:BMI nslco:LDR9,[10,#4]:CMP0,9:BPL nslco:LDR9,[10,#8]:CMP1,9:BPL nslco:LDR9,[10,#12]:CMP1,9:BMI nslco
  660 MOV0,#392:MOV1,#78:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  670 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  680 .sushco:SWI "OS_Mouse":ANDS2,2,#4:BEQ robindiedco:FNadr(10,"posnco",1):LDR9,[10]:CMP0,9:BMI robindiedco:LDR9,[10,#4]:CMP0,9:BPL robindiedco:LDR9,[10,#8]:CMP1,9:BPL robindiedco:LDR9,[10,#12]:CMP1,9:BPL sushco:.robindiedco
  690 FNadr(0,"contin",1):LDR8,[0]:EOR8,8,#1:STR8,[0]:EOR8,8,#1:MOV8,8,LSL#3:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:MOV0,#392:MOV1,#78:BL prantnewlongbutt
  700 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  710 .nslco:LDMFD13!,{0-2}
  720 STMFD13!,{0-2}:FNadr(10,"posnal",1):LDR9,[10]:CMP0,9:BMI nslal:LDR9,[10,#4]:CMP0,9:BPL nslal:LDR9,[10,#8]:CMP1,9:BPL nslal:LDR9,[10,#12]:CMP1,9:BMI nslal
  730 MOV0,#392:MOV1,#78+17:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  740 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  750 .sushal:SWI "OS_Mouse":ANDS2,2,#4:BEQ robindiedal:FNadr(10,"posnal",1):LDR9,[10]:CMP0,9:BMI robindiedal:LDR9,[10,#4]:CMP0,9:BPL robindiedal:LDR9,[10,#8]:CMP1,9:BPL robindiedal:LDR9,[10,#12]:CMP1,9:BPL sushal:.robindiedal
  760 FNadr(0,"alternate",1):LDR8,[0]:EOR8,8,#1:STR8,[0]
  770 FNldr(0,"alternate",1):MOVS0,0:BNE munch2:FNadr(0,"mangroves",1):MOV1,#0:STRB1,[0,#255]:MOV1,#1:STRB1,[0,#215]:MOV1,#2:STRB1,[0,#223]:MOV1,#3:STRB1,[0,#219]:MOV1,#4:STRB1,[0,#251]:MOV1,#5:STRB1,[0,#243]:MOV1,#6:STRB1,[0,#247]
  780 FNadr(0,"bindle1",1):B nunch2:.munch2:FNadr(0,"mangroves",1):MOV1,#255:STRB1,[0,#255]:STRB1,[0,#215]:STRB1,[0,#223]:STRB1,[0,#219]:STRB1,[0,#251]:STRB1,[0,#243]:STRB1,[0,#247]:FNadr(0,"bindle2",1):.nunch2:BL loadbindles
  790 FNadr(0,"alternate",1):LDR8,[0]:MOV8,8,LSL#3:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:MOV0,#392:MOV1,#78+17:BL prantnewlongbutt
  800 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  810 .nslal:LDMFD13!,{0-2}
  820 FNadr(10,"posn8",1):LDR9,[10]:CMP0,9:BMI manoylp:LDR9,[10,#4]:CMP0,9:BPL manoylp:LDR9,[10,#8]:CMP1,9:BPL manoylp:LDR9,[10,#12]:CMP1,9:BMI manoylp
  830 MOV0,#0:MOV1,#78+17*9:MOV8,#119:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  840 MOV0,#1:MVN1,#14:MOV2,#&6C00:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  850 .sansui:SWI "OS_Mouse":ANDS2,2,#4:BEQ homeandaway:FNadr(10,"posn8",1):LDR9,[10]:CMP0,9:BMI homeandaway:LDR9,[10,#4]:CMP0,9:BPL homeandaway:LDR9,[10,#8]:CMP1,9:BPL homeandaway:LDR9,[10,#12]:CMP1,9:BPL sansui:.homeandaway
  860 MOV0,#0:MOV1,#78+17*9:MOV8,#8:ORR8,8,8,LSL#8:ORR8,8,8,LSL#16:BL prantnewlongbutt
  870 MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  880 ]=0
  890 DEFFNredeftem:[OPTpass
  900 .mollyisok:MOV6,#8:LDR3,[10,#16]:LDR4,[10,#20]:STR4,[3]:STMFD13!,{0-12,14}:MOV0,7:MOV1,8:ORR8,6,6,LSL#8:ORR8,8,8,LSL#16:BL prantnewbutt:MOV0,#1:MVN1,#14:MOV2,#&6800:MOV3,#254:FNldr(4,"soun2ob",1):MOVS4,4:SWIEQ "Sound_Control"
  910 LDMFD13!,{0-12,14}:MOV8,#0:LDR0,[10,#24]:LDR1,[10,#28]:MOVS0,0:BPL prantnewbutt
  920 .noynex:MOVS15,14
  930 .prantnewbutt:MOV2,#356:LDMIA2,{2}:ADD0,2,0:ADD1,1,1,LSL#2:ADD0,0,1,LSL#7:FNadr(1,"newbuttdata",1):MOV2,#16:.vlpnbut:LDMIA1!,{3-6}:EOR3,3,8:EOR4,4,8:EOR5,5,8:EOR6,6,8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1
  940 MOV3,3,LSR#8:STRB3,[0],#1:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1
  950 STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:LDMIA1!,{3-6}:EOR3,3,8:EOR4,4,8:EOR5,5,8:EOR6,6,8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1
  960 STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1
  970 STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:ADD0,0,#640-32:SUBS2,2,#1:BNE vlpnbut:MOVS 15,14
  980 .prantnewlongbutt:MOV2,#356:LDMIA2,{2}:ADD0,2,0:ADD1,1,1,LSL#2:ADD0,0,1,LSL#7:FNadr(1,"newbuttdata",1):MOV2,#16:.vlpnlnbut:LDMIA1!,{3-6}:EOR3,3,8:EOR4,4,8:EOR5,5,8:EOR6,6,8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:MOV3,3,LSR#8
  990 STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV7,#38:.vlpsknp:STRB5,[0],#1:SUBS7,7,#1:BNE vlpsknp
 1000 STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:LDMIA1!,{3-6}:EOR3,3,8:EOR4,4,8:EOR5,5,8:EOR6,6,8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1:MOV3,3,LSR#8:STRB3,[0],#1
 1010 STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:MOV4,4,LSR#8:STRB4,[0],#1:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1:MOV5,5,LSR#8:STRB5,[0],#1
 1020 STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:MOV6,6,LSR#8:STRB6,[0],#1:ADD0,0,#640:SUB0,0,#66:SUBS2,2,#1:BNE vlpnlnbut:MOVS 15,14
 1030 .rwt2:STMFD 13!,{14}:.redl3:MOV 12,#0:.hooby2:STMFD 13!,{12}:MOV 0,#129:MOV 2,#255:MVN 1,12:SWI "OS_Byte":AND 3,1,2:CMP 3,#255:LDMFD 13!,{12}:BEQ redl3:ADDNE 12,12,#1:CMP 12,#128:BNE hooby2
 1040 LDMFD 13!,{15}
 1050 .pratmanut:STMFD 13!,{14}:LDRB1,[12],#1:MOVS1,1:MOVEQ1,#344:LDRB2,[12],#1:.loop2textma:LDRB0,[12],#1:STMFD13!,{1-2,12}:MOV4,#196
 1060 BL printaletter15:LDMFD13!,{1-2,12}:ADD1,1,#16:LDRB0,[12]:CMP0,#255:BNE loop2textma:LDMFD13!,{15}
 1070 ]=0
 1080 DEFFNspangled
 1090 [OPTpass
 1100 .powerstove
 1110 STMFD13!,{14}
 1120 MOV0,#0:FNadr(1,"screencopyright",1):STMIA1,{0}
 1130 FNadr(0,"charas",2):FNadr(2,"screencopy",1):BL decompress
 1140 ADR10,manasra:.langp:LDMIA10!,{11}:LDMIA10!,{12}:.fogbank:LDRB0,[10],#1:MOV1,11:MOV2,12:BL prinatar:ADD11,11,#12:LDRB0,[10]:MOVS0,0:BNE fogbank:ADD10,10,#3:BIC10,10,#3:LDMIA10,{11}:MOVS11,11:BNE langp
 1150 FNldr(0,"skillev",1):CMP0,#3:BEQ hangoper:ADR10,manasrb:.langpB:LDMIA10!,{11}:LDMIA10!,{12}:.fogbankB:LDRB0,[10],#1:MOV1,11:MOV2,12:BL prinatar:ADD11,11,#12:LDRB0,[10]:MOVS0,0:BNE fogbankB:ADD10,10,#3:BIC10,10,#3:LDMIA10,{11}
 1160 MOVS11,11
 1170 BNE langpB:B hangoperC:.hangoper:ADR10,manasrc:.langpC:LDMIA10!,{11}:LDMIA10!,{12}:.fogbankC:LDRB0,[10],#1:MOV1,11:MOV2,12:BL prinatar:ADD11,11,#12:LDRB0,[10]:MOVS0,0:BNE fogbankC:ADD10,10,#3:BIC10,10,#3:LDMIA10,{11}:MOVS11,11
 1180 BNE langpC:.hangoperC
 1190 LDMFD13!,{15}^
 1200 .prinatar:SUB0,0,#32:FNadr(3,"screencopy",1):ADD0,3,0,LSL#8:MOV3,#&10C0:LDMIA3,{3}:ADD1,3,1:ADD2,2,2,LSL#2:ADD1,1,2,LSL#6:MOV9,#16:.laper
 1210 MOV8,#16:.lapor:LDRB6,[0],#1:CMP6,#8:MOVEQ6,#32:MOVS6,6:STRNEB6,[1]:ADD1,1,#1:SUBS8,8,#1:BNE lapor:ADD1,1,#320-16:SUBS9,9,#1:BNE laper:MOVS15,14
 1220 .manasra:DCD114:DCD16:EQUS"Well Done!":DCB0:ALIGN:DCD111:DCD32:EQUS"You've won":DCB0:ALIGN:DCD111:DCD48:EQUS"  TETRIS":DCB0:ALIGN:DCD0:.manasrb:DCD119:DCD80:EQUS"Next time":DCB0:ALIGN:DCD131:DCD96:EQUS" try a":DCB0:ALIGN
 1230 DCD126:DCD112:EQUS" harder":DCB0:ALIGN:DCD128:DCD128:EQUS" level!":DCB0:ALIGN:DCD0
 1240 .manasrc:DCD118:DCD80:EQUS"What more":DCB0:ALIGN:DCD112:DCD96:EQUS"can I say?":DCB0:ALIGN:DCD120:DCD120:EQUS" I lose. ":DCB0:ALIGN:DCD114:DCD144:EQUS" You win.":DCB0:ALIGN:DCD0
 1250 ]=0
 1260 DEFFNg:[OPTpass:ADDNE11,11,10,ASR#2:]=0
 1270 DEFFNsp(length)P%+=length:=0
 1280 DEFFNmuc:[OPTpass:LDMIA 10!,{5-9}:LDMIA 11,{0-4}:ORR 0,0,5:ORR 1,1,6:ORR 2,2,7:ORR 3,3,8:ORR 4,4,9:STMIA 11,{0-4}:ADD 11,11,#640:]:=0
 1290 DEFFNvingl
 1300 [OPTpass
 1310 .idealbase:DCD 0:.idealoffset:DCD 0:.idealtop:DCD 0
 1320 .idealtop:DCD204:.idealbase:DCD308:.idealoffset:DCD-51*320*2
 1330 .vingle
 1340 STMFD 13!,{14}:LDR 11,top:LDR 12,base:BL vog:LDR 0,idealtop:CMP 0,11:SUBMI 11,11,#2:LDR 0,idealbase:CMP 12,0:ADDMI 12,12,#2:.wig
 1350 STR 11,top:STR 12,base:SWI 22:MOVNV 0,0:MOV 7,#&03400000:MOV 0,#(%10101100)<<24:MOV 1,#(%10110000)<<24:ADD 0,0,#38<<14:ADD 1,1,#38<<14
 1360 ADD 0,0,11,LSL #12:ADD 1,1,12,LSL #12:STMIA 7,{0-1}:TEQP 15,#0:MOVNV 0,0:LDMFD 13!,{15}
 1370 .vog:STMFD 13!,{14}:.footle:LDR 0,offset2ish:LDR 1,idealoffset:CMP 0,1:ADDMI 0,0,#160:STR 0,offset2ish:TST 0,#32:SUBNE 0,0,#160:TST 0,#16:SUBNE 0,0,#80:CMP 0,#163840:SUBPL 0,0,#163840
 1380 STR 0,offset2
 1390 MOV 0,#22:ADR 1,osw:SWI "OS_Word":LDMFD 13!,{15}:.offset2ish:DCD 0:EQUS"AAA":.osw:DCB2:.offset2:DCD0:ALIGN:.top:DCD 0:.base:DCD 0
 1400 ]
 1410 =0
 1420 DEFFNwt:[OPTpass:MOV0,#19:]=0
 1430 DEFFNdc12(XA):FORXB=1TO12:?P%=XA:P%+=1:NEXT:=0
 1440 DEFFNdc13(XA):?P%=XA-3:P%+=1:FORXB=1TO11:?P%=XA:P%+=1:NEXT:=0
 1450 DEFFNSPOK(NOGM):CASE NOGM OF
 1460 WHEN 0:=4
 1470 WHEN 1:=56
 1480 OTHERWISE:=212
 1490 ENDCASE
 1500 DEFFNdim(lENGTH):PRESCODE=ALLCODE:ALLCODE=(ALLCODE+lENGTH+3)AND-4:=PRESCODE
 1510 DEFPROCsmagolup(no,col):FORA%=0TO143STEP8:SFACES?(144*no+A%+7)=col-3+((A%/8)AND3):NEXT:ENDPROC
