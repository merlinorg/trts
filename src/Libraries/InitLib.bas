   10 REM>InitLib
   20 DEFFNinitcode
   30 [OPTpass
   40 .losekeys:MOV0,#15:SWI "OS_Byte":MOV12,#20:.losekeysemouse:SWI "OS_Mouse":SUBS12,12,#1:BNE losekeysemouse:MOVS15,14
   50 .zootitel:STMFD 13!,{14}
   60 BL losekeys
   70 FNadr(0,"PORDER",2):FNadr(1,"TITLEDATA",1):MOV 2,#10*12/4:.ZOOLOOP:LDMIA 1!,{4}:STMIA 0!,{4}:SUBS 2,2,#1:BNE ZOOLOOP:MOV 0,#65536*10:MOV 1,#1:BL NXTTHING2:LDMFD 13!,{15}^
   80 .intosavedvoices:FNalsp(8*4)
   90 .saveattatchedvoices
  100 ADR12,intosavedvoices:MOV0,#1
  110  .saveattatchedvoiceslp
  120   MOV1,#0:SWI "Sound_AttachVoice":STMIA12!,{1}:ADD0,0,#1:CMP0,#9
  130  BNE saveattatchedvoiceslp
  140 MOVS15,14
  150 .loadattatchedvoices
  160 ADR12,intosavedvoices:MOV0,#1
  170  .loadattatchedvoiceslp
  180   LDMIA12!,{1}:SWI "Sound_AttachVoice":ADD0,0,#1:CMP0,#9
  190  BNE loadattatchedvoiceslp
  200 MOVS15,14
  210 .tetcodein:.infromdesk
  220 FNadr(0,"r13storeyworey",1):STMIA0,{13,14}:TEQP 15,#0:MOVNV0,0
  230 MOV13,#&8100:SUB13,13,#4:STMFD 13!,{14}
  240 MOV0,#200:MOV1,#3:MOV2,#0:SWI "OS_Byte":FNadr(0,"intofx200",1):STMIA0,{1}
  250 FNldr(0,"tetrisvolume",1):MOV0,0,ASR#4:SWI "Sound_Volume":FNadr(1,"intovolume",1):STMIA1,{0}
  260 MOV0,#1:SWI "Sound_Enable":FNadr(1,"intoenable",1):STMIA1,{0}
  270 MOV0,#0:SWI "Sound_Tuning":FNadr(1,"intotuning",1):STMIA1,{0}
  280 BL saveattatchedvoices
  290 MOV0,#8:MOV1,#0:MOV2,1:MOV3,1:MOV4,1:SWI "Sound_Configure":FNadr(1,"intoconfigure",1):STMIA1,{0}
  300 MOV12,#&8100:MOV11,#0:.modulinit:LDR R10,[R12,R11,LSL #2]:ADD R1,R10,R12:MOV R0,#10:SWI "XOS_Module":ADD R11,R11,#1:CMP R11,#9:BNE modulinit
  310 MOV0,#&10:FNadr(1,"VIDDLEWIDDLE",1):MOV2,#123:SWI "OS_Claim":MOV0,#2:SWI "Sound_Enable"
  360 BL TUNE2bkp:MOV0,#14:MOV1,#4:SWI "OS_Byte"
  370 MOV 0,#229:MOV 1,#1:MOV2,#0:SWI "OS_Byte":FNadr(0,"intofx229",1):STMIA0,{1}
  380 MOV0,#4:MOV1,#1:SWI "OS_Byte":FNadr(0,"intofx4",1):STMIA0,{1}
  390 MOV 0,#1:FNadr(1,"mynamestrang",1):SWI "Sound_AttachNamedVoice":MOV 0,#8:FNadr(1,"mynamestrang",1):SWI "Sound_AttachNamedVoice":B innewgame
  400 .loadbindles:STMFD13!,{0-12,14}
  410  MOV1,0:MOV0,#16:FNadr(2,"bricksextrayoke",1):MOV3,#0:SWI "XOS_File":SWIVS 256+7
  420  FNadr(0,"bricksextrayoke",1):FNadr(2,"spritedata",2):BL decompress:LDMFD13!,{0-12,15}
  430 .smalchars:FNalfi("<Tetris$Dir>Data.SmalChrDt")
  440 FNinstruct
  450 
  460 .CLS1MY2:STMFD 13!,{14}:MOV 0,#&10C0:LDR 0,[0]:FNmov(1,"INT(81920/12/4/2)")
  470  MOV 2,#11:ADD 2,2,2,LSL #8:ADD 2,2,2,LSL #16
  480  MOV 3,2:MOV 4,2:MOV 5,2:MOV 6,2:MOV 7,2:MOV 8,2:MOV 9,2:MOV 10,2:MOV 11,2:MOV 12,2:MOV 14,2
  490   .CLS1MYLOOP:STMIA 0!,{2-12,14}:STMIA 0!,{2-12,14}:SUBS 1,1,#1:STMIA 0!,{2-9}:BNE CLS1MYLOOP
  500  LDMFD 13!,{15}
  510 
  520 .effex:DCB0:DCB0:DCB0:DCB0:DCB0:DCB1:DCB1:DCB1:DCB1:DCB1:DCB2:DCB2:DCB2:DCB2:DCB2:DCB4:DCB4:DCB4:DCB4:DCB4:DCB8:DCB8:DCB8:DCB8:DCB8:DCB16:DCB16:DCB16:DCB16:DCB16:DCB32:DCB32:DCB32:DCB32:DCB32:DCB3:DCB3:DCB12:DCB12:DCB48:DCB48
  530 DCB63:DCB63:DCB0
  540 ALIGN
  550 .varspeeds:=0
  560 ]FORA=1TO42:?P%=4*(A^.75):P%+=1:NEXT
  570 REMSU=0:FORA=0TO6:FORM=0TO4:SU+=(M+.001)^(5/3):?P%=SU:P%+=1:NEXT:SU-=10:NEXT
  580 REMFORA=0TO3:FORM=0TO1:SU+=M+A^2:?P%=SU:P%+=1:NEXT,:[OPTpass
  590 [OPTpass
  600 ALIGN
  610 .wooter:STMFD 13!,{14}:MOV 0,#1:MVN 1,#9:MOV 2,#&7600:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":MOV 7,#8:.yokerASD2:FNwt:SWI "OS_Byte"
  620 BL gotopausornot:SUBS 7,7,#1:BNE yokerASD2:LDMFD 13!,{15}
  630 .startupin1:STMFD 13!,{14}:MOV0,#356:LDMIA0,{0}:FNadr(1,"startbit",1):ADD 0,0,#640*160:ADD0,0,#432:MOV 2,#68:.printitloop2:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}
  640 LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:LDMIA 1!,{3-12}:STMIA 0!,{3-12}
  650 ADD 0,0,#640-5*4*10:SUBS 2,2,#1:BNE printitloop2:LDMFD 13!,{15}
  660 .printthan:STMFD 13!,{14}:SWI 256+18:SWI 256+0:SWI 256+16
  670 SWI 256+25:SWI 256+68:SUB 8,10,#4:AND 0,8,#255:SWI "OS_WriteC":MOV 0,8,LSR #8:SWI "OS_WriteC":ADD 9,11,#0:AND 0,9,#255:SWI "OS_WriteC":MOV 0,9,LSR #8:SWI "OS_WriteC":MOV 0,12:SWI "OS_Write0"
  680 SWI 256+25:SWI 256+68:ADD 8,10,#4:AND 0,8,#255:SWI "OS_WriteC":MOV 0,8,LSR #8:SWI "OS_WriteC":ADD 9,11,#0:AND 0,9,#255:SWI "OS_WriteC":MOV 0,9,LSR #8:SWI "OS_WriteC":MOV 0,12:SWI "OS_Write0"
  690 SWI 256+25:SWI 256+68:ADD 8,10,#0:AND 0,8,#255:SWI "OS_WriteC":MOV 0,8,LSR #8:SWI "OS_WriteC":SUB 9,11,#4:AND 0,9,#255:SWI "OS_WriteC":MOV 0,9,LSR #8:SWI "OS_WriteC":MOV 0,12:SWI "OS_Write0"
  700 SWI 256+25:SWI 256+68:SUB 8,10,#0:AND 0,8,#255:SWI "OS_WriteC":MOV 0,8,LSR #8:SWI "OS_WriteC":ADD 9,11,#4:AND 0,9,#255:SWI "OS_WriteC":MOV 0,9,LSR #8:SWI "OS_WriteC":MOV 0,12:SWI "OS_Write0"
  710 SWI 256+18:SWI 256+0:SWI 256+63:SWI 256+25:SWI 256+68:MOV8,10:AND0,8,#255:SWI "OS_WriteC":MOV0,8,LSR#8:SWI "OS_WriteC":MOV9,11:AND0,9,#255:SWI"OS_WriteC":MOV0,9,LSR #8:SWI "OS_WriteC":MOV0,12:SWI "OS_Write0"
  720 LDMFD 13!,{15}
  730 .yogorastr:DCD0:DCD0:EQUS"WELL DONE! YOU HAVE ":DCD123:DCD0:DCD8:EQUS"  ONE OF  TODAY'S   ":DCD123:DCD0:DCD16:EQUS"   HIGH SCORES.     ":DCD123:DCD0:DCD28:EQUS"ENTER YOUR INITIALS.":DCD123:DCD123:DCD123:ALIGN
  740 .saSTR:.keyslo:EQUS "<Tertis$Dir>Data.!Keys":=0:ALIGN
  750 .drak:LDR 4,n633:CMP 0,#6:MOVLT 15,14:CMP 0,4:MOVGT 15,14:CMP 2,#6:MOVLT 15,14:CMP 2,4:MOVGT 15,14:CMP 1,#3:MOVLT 15,14:CMP 1,#250:MOVGT 15,14:CMP 3,#3:MOVLT 15,14:CMP 3,#250:MOVGT 15,14:SUB 0,0,2
  760 SUB 1,1,3:ADDS 0,0,#5:MOVMI 15,14:CMP 0,#11:MOVGE 15,14:ADDS 1,1,#2:MOVMI 15,14:CMP 1,#5:MOVGE 15,14:AND 4,2,#3:ADD 5,4,4,LSL#1:ADD 5,5,5,LSL#4:ADD 5,5,4,LSL#2:ADD 0,0,1,LSL#3:ADD 0,0,1,LSL#1
  770 ADD 0,0,1:FNadr(4,"tabl",1):ADD 4,4,5,LSL#3:ADD 4,4,0,LSL#3:LDMIA 4,{10-11}:ADD 3,3,3,LSL#2:FNadr(9,"data",1):ADD 10,10,9:MOV1,#356:LDMIA1,{1}:ADD 1,1,2:ADD 1,1,3,LSL#7:ADD 11,11,1
  780 FNmuc:FNmuc:FNmuc:FNmuc:FNmuc:FNmuc:FNmuc:FNmuc:FNmuc:MOV 15,14
  790 .n633:DCD633
  800 .strangsavescors:.hisclo:EQUS "<Tertis$Dir>Data.!HiScors":=0:ALIGN
  810 .namtod:EQUS "SIK":EQUS "MAD":EQUS "MOO":EQUS "RAD":EQUS "BDF":EQUS "DOG":EQUS "CAT":EQUS "MLF":EQUS "ARM":EQUS "ASM":ALIGN
  820 .todasc:DCD57344:DCD43871:DCD38838:DCD32751:DCD24876:DCD18102:DCD10001:DCD4224:DCD2001:DCD666
  830 .histr:DCD16:DCD4:EQUS"ALL TIME HI-SCORES  ":DCD0:DCD0:DCD0:ALIGN
  840 .TITLEDATA:DCD ASC"T"-65:DCD-640+106+8:DCD16:DCD ASC"E"-65:DCD-640+106*3:DCD16:DCD ASC"R"-65:DCD-640+106*5:DCD16:DCD ASC"T"-65:DCD-640+106*7:DCD16:DCD ASC"I"-65:DCD-640+106*9:DCD16:DCD ASC"S"-65:DCD-640+106*11-8:DCD16
  850 DCD 26:DCD0:DCD0:DCD 26:DCD0:DCD0:DCD 26:DCD0:DCD0:DCD-1:DCD-1:DCD-1
  860 .hinos:]FORA%=0TO9:[OPTpass:DCD55555-A%*5555:]NEXT:[OPTpass
  870 .hinams:EQUS"SICK         ":DCB0:DCW0:EQUS"- Tracy      ":DCB0:DCW0:EQUS"- MooooOooo  ":DCB0:DCW0:EQUS"- Rad        ":DCB0:DCW0:EQUS"Tequila Worm ":DCB0:DCW0:EQUS"Moral Crusade":DCB0:DCW0:EQUS"Pseudo Youth ":DCB0:DCW0
  880 EQUS"You Suffer   ":DCB0:DCW0:EQUS".. But Why?  ":DCB0:DCW0:EQUS"Tertis       ":DCB0:DCW0
  890 .maxlevl:DCD0
  900 .eorchecksum:DCD 0:.addchecksum:DCD 0:.eored:DCD 0:.added:DCD 0:.endhiscores
  910 .defaulthis:FNalfi("<Tetris$Dir>Data.!HiScors"):]P%-=16:[OPTpass
  920 .yu:DCD0
  930 .replaceandysyoke:MOV 0,#356:LDR 0,[0]:ADD 0,0,#256:ADD 0,0,#136*320:ADD 0,0,#(64+32)/4*320
  940 MOV5,#0:MOV6,#0:MOV7,#0:MOV8,#0:MOV9,#0:MOV10,#0:MOV11,#0:MOV12,#0
  950 MOV 2,#10:.fizlp
  960 ]FORTY=1TO6:[OPTpass:STMIA 0!,{5-12}:STMIA 0!,{5-12}:ADD 0,0,#320-64:]NEXT:[OPTpass:SUBS2,2,#1
  970 BNE fizlp:MOVS15,14
  980 .delablock:STMFD 13!,{12}:FNadr(0,"screendata",2):ADD0,0,#16*4:MOV 1,#20:.dellrln1:LDMIA0!,{2-5}:AND6,2,#255<<24:AND7,5,#255:ORR6,6,7:ORR6,6,3:ORRS6,6,4:BNE gormdel:SUBS1,1,#1:BNE dellrln1:LDMFD13!,{12}
  990 B bakfromsumweretoo:.gormdel:ORR10,1,1,LSR#1
 1000 ORR10,10,1,LSR#2:ORR10,10,1,LSR#3:ORR10,10,1,LSR#4:MOV11,1:.delablockLOOP:BL random:AND 0,0,#15:CMP 0,#10:BPL delablockLOOP:STMFD13!,{0}:.delablockLOOP2:BL random:AND 1,0,10:CMP 1,11:BPL delablockLOOP2
 1010 RSB 1,1,#23:LDMFD13!,{0}:ADD0,0,#3:FNadr(2,"screendata",2):ADD10,2,1,LSL#4:ADD2,10,0:LDRB3,[2]:MOVS3,3:BNE terrorzone:LDMFD13!,{12}:BL random:B bakfromsumwere:.terrorzone:MOV3,#0:STRB3,[2]:LDMIA10,{3-6}:AND3,3,#255<<24
 1020 :AND5,5,#255:ORR3,3,5:ORR3,3,4
 1030 ORRS3,3,5:BNE okokokgo:MOV3,#255:STRB3,[2]:LDMFD13!,{12}:B bakfromsumweretoo:.okokokgo:ADD 2,1,1,LSL #1:MOV 2,2,LSL #2:ADD1,0,0,LSL#1:MOV1,1,LSL#2:MOV0,#31:STMFD 13!,{0-2}
 1040 BL delblock:LDMFD 13!,{0-2}:STMFD 13!,{0-2}:BL delblockextra:LDMFD 13!,{0-2}
 1050 STMFD13!,{1-2}:FNadr(0,"bricksextrayoke",1):ADD0,0,1:RSB2,2,2,LSL#4:ADD0,0,2,LSL#3:SUB0,0,#36
 1060 STMFD13!,{0}:ADD4,0,#120:SUB5,4,#480:FNadr(11,"mangroves",1):.frazlpqweN1D:LDRB0,[5,#124]:LDRB1,[11,0]:CMP1,#7:BPL norecolnesN1D
 1070 LDRB0,[5,#-1]:LDRB0,[11,0]:CMP0,#7:BPL notfirsetN1D:LDRB0,[5,#12]:LDRB0,[11,0]:CMP0,#7:BPL nottripsetN1D:FNadr(11,"mandil4",1):B zempolN1D:.nottripsetN1D:FNadr(11,"mandil1",1):B zempolN1D:.notfirsetN1D
 1080 LDRB0,[5,#12]:LDRB0,[11,0]:CMP0,#7:BPL notsecsetN1D:FNadr(11,"mandil2",1):B zempolN1D:.notsecsetN1D:FNadr(11,"mandil3",1):.zempolN1D:ADD1,1,1,LSL#1:ADD11,11,1,LSL#3:ADD6,5,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:ADD6,6,#120:LDMIA11!,{0-2}
 1090 STMIA6,{0-2}:FNadr(11,"mangroves",1):.norecolnesN1D
 1100 ADD5,5,#16*120:ADD5,5,#120:FNadr(11,"mangroves",1):.frazlpqwe2N1D:LDRB0,[5,#-116]:LDRB1,[11,0]:CMP1,#7:BPL norecolnes2N1D
 1110 LDRB0,[5,#-1]:LDRB0,[11,0]:CMP0,#7:BPL notfirset2N1D:FNadr(11,"mandil5",1):B zempol2N1D:.notfirset2N1D:FNadr(11,"mandil6",1):.zempol2N1D:ADD1,1,1,LSL#1:ADD11,11,1,LSL#3:SUB6,5,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:SUB6,6,#120
 1120 LDMIA11!,{0-2}:STMIA6,{0-2}:FNadr(11,"mangroves",1):.norecolnes2N1D:ADD5,5,#12:LDMFD13!,{0}
 1130 LDMFD13!,{1-2}
 1140 STMFD13!,{1-2}
 1150 MOV3,#&10C0:LDMIA3,{3}:FNldr(4,"offset",1):ADD5,3,4:ADD5,5,#48*320:ADD3,3,4:ADD3,3,1:ADD2,2,2,LSL#2:ADD3,3,2,LSL#6:CMP3,5:BMI nonfangonspon:SUB6,0,#120:SUB7,3,#320:LDMIA6,{8-10}:MOVS8,8:STMNEIA7,{8-10}:SUB6,6,#120:SUB7,7,#320
 1160 LDMIA6,{8-10}:MOVS8,8:STMNEIA7,{8-10}:.nonfangonspon:ADD3,3,#12*320:ADD0,0,#12*120:CMP3,5:BMI nonfangonspon2:ADD5,5,#320*240:CMP3,5:BPL nonfangonspon2:LDMIA0,{8-10}:MOVS8,8:STMNEIA3,{8-10}:ADD0,0,#120:ADD3,3,#320:LDMIA0,{8-10}:MOVS8,8
 1170 STMNEIA3,{8-10}:.nonfangonspon2
 1180 LDMFD13!,{1-2}:STMFD13!,{1-2}:FNadr(0,"bricksextrayoke",1):ADD0,0,1:RSB2,2,2,LSL#4:ADD0,0,2,LSL#3:SUB0,0,#37:STMFD13!,{0}
 1190 FNadr(11,"mangroves",1):FNadr(10,"manrit",1):LDRB1,[0,#240]:LDRB1,[11,1]:CMP1,#7:ADDPL0,0,#120*12:BPL nolefrecrlZ:LDRB2,[0,#-120]:CMP2,#255:BNE bollox2u:MOV2,#254:STRB2,[0,#-241]:STRB2,[0,#-240]:STRB2,[0,#-121]:MOV2,#211
 1200 STRB2,[0,#-120]:.bollox2u:ADD0,0,#12*120:LDRB2,[0]:CMP2,#255:BNE bollox3u:MOV2,#254:STRB2,[0,#-1]:STRB2,[0,#120-1]:MOV2,#211:STRB2,[0]:STRB2,[0,#120]:.bollox3u:SUB0,0,#12*120:ADD2,10,1,LSL#2:LDRB3,[2,#1]
 1210 LDRB4,[2,#2]:LDRB6,[0,#-120-2]:CMP6,#255:STREQB3,[0]:STREQB4,[0,#-1]:STREQB3,[0,#120]:STREQB4,[0,#119]:STRB3,[0,#240]!:STRB4,[0,#-1]:MOV5,#8:.wherethefuckrusrlZ:STRB3,[0,#120]!:STRB4,[0,#-1]:SUBS5,5,#1:BNE wherethefuckrusrlZ
 1220 LDRB6,[0,#238]:CMP6,#255:STRPLB3,[0,#120]:STRPLB4,[0,#119]:ADD0,0,#240:.nolefrecrlZ
 1230 LDMFD13!,{0}:ADD0,0,#13:FNadr(11,"mangroves",1):FNadr(10,"manrit",1):LDRB1,[0,#240]:LDRB1,[11,1]:CMP1,#7:ADDPL0,0,#1200:ADDPL0,0,#120:BPL nolefrecllZ
 1240 LDRB2,[0,#-120]:CMP2,#255:BNE bollox4u:MOV2,#211:STRB2,[0,#-120]:STRB2,[0,#-119]:MOV2,#254:STRB2,[0,#-240]:STRB2,[0,#-239]:.bollox4u
 1250 ADD0,0,#12*120:LDRB2,[0]:CMP2,#255:BNE bollox5u:MOV2,#208:STRB2,[0]:MOV2,#211:STRB2,[0,#1]:STRB2,[0,#120]:STRB2,[0,#121]:.bollox5u:SUB0,0,#12*120
 1260 ADD2,10,1,LSL#2:LDRB3,[2]
 1270 LDRB4,[2,#1]:LDRB6,[0,#-120+2]:CMP6,#255:STREQB3,[0]:STREQB4,[0,#1]:MOV5,#11:.wtfareyousonllZ:STRB3,[0,#120]!:STRB4,[0,#1]:SUBS5,5,#1:BNE wtfareyousonllZ:.nolefrecllZ
 1280 LDMFD13!,{1-2}:STMFD13!,{1-2}:SUBS1,1,#40:BMI notthistimejerry:FNadr(3,"bricksextrayoke",1):ADD3,3,1:SUB2,2,#2:RSB4,2,2,LSL#4:ADD3,3,4,LSL#3:MOV4,#&10C0:LDMIA4,{4}:ADD4,4,#112:ADD4,4,#2560:ADD4,4,1:ADD2,2,2,LSL#2:ADD4,4,2,LSL#6
 1290 SUB4,4,#48*320:MOV5,#&10C0:LDMIA5,{5}:ADD5,5,#112:ADD5,5,#8*320:ADD6,5,#320*240:MOV7,#16:.borna:LDMIA3,{8}:MOVS8,8:BEQ naxtorp:CMP4,5:BMI naxtorp:CMP4,6:BPL naxtorp:STMIA4,{8}:.naxtorp:ADD4,4,#320:ADD3,3,#120:SUBS7,7,#1:BNE borna
 1300 .notthistimejerry:LDMFD13!,{1-2}
 1310 SUB1,1,#24:CMP1,#120:BPL notthistimemelanie:FNadr(3,"bricksextrayoke",1):ADD3,3,1:SUB2,2,#2:RSB4,2,2,LSL#4:ADD3,3,4,LSL#3:MOV4,#&10C0:LDMIA4,{4}:ADD4,4,#112:ADD4,4,#2560:ADD4,4,1:ADD2,2,2,LSL#2:ADD4,4,2,LSL#6
 1320 SUB4,4,#48*320:MOV5,#&10C0:LDMIA5,{5}:ADD5,5,#112:ADD5,5,#8*320:ADD6,5,#320*240:MOV7,#16:.belta:LDMIA3,{8}:MOVS8,8:BEQ naxtorf:CMP4,5:BMI naxtorf:CMP4,6:BPL naxtorf:STMIA4,{8}:.naxtorf:ADD4,4,#320:ADD3,3,#120:SUBS7,7,#1:BNE belta
 1330 .notthistimemelanie
 1340 MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":LDMFD 13!,{12}:B bakfromsumweretoo
 1350 .addablock:STMFD 13!,{12}:.addablockLOOP:BL random:AND 0,0,#15:CMP 0,#10:BPL addablockLOOP:FNldr(1,"x",1):SUB 1,1,#3:CMP 0,1:BMI dsfdfjhs:ADD 1,1,#4:CMP 0,1:BMI addablockLOOP:.dsfdfjhs:ADD 0,0,#3
 1360 FNadr(1,"screendata",2):ADD 1,1,0:MOV 2,#0:.zinballoop:LDRB 3,[1,2,LSL #4]:MOVS 3,3:ADDEQ 2,2,#1:BEQ zinballoop:CMP 2,#5:LDMMIFD13!,{12}:BMI bakfromsumwere
 1370 ADD 12,1,2,LSL #4:SUB 12,12,#16:STMFD 13!,{12}:SUB 2,2,#1
 1380 STMFD 13!,{0}:MOV 1,0:MOV 0,#31:ADD 2,2,2,LSL #1:MOV 2,2,LSL #2:STMFD 13!,{0,2}:BL dead:BL testlines:FNadr(0,"linefin",1):LDRB 0,[0]:MOVS 0,0:BEQ noagoobey:LDMFD 13!,{0,2}:LDMFD 13!,{1}
 1390 LDMFD 13!,{12}:MOV 0,#0:STRB 0,[12]:B unagby:.noagoobey:LDMFD 13!,{0,2}:LDMFD 13!,{1}:ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:STMFD 13!,{0-2}:BL printblock:LDMFD 13!,{0-2}:BL printblockextra
 1400 LDMFD 13!,{12}:MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.unagby:LDMFD 13!,{12}:B bakfromsumwere
 1410 .allofyou:STMFD13!,{0-11,14}:FNadr(11,"mangroves",1):FNadr(10,"manrit",1):MOV9,#24:.rorlgol:LDRB1,[0,#240]:LDRB1,[11,1]:CMP1,#7:ADDPL0,0,#120*12:BPL nolefrecrl:ADD2,10,1,LSL#2:LDRB3,[2,#1]
 1420 LDRB4,[2,#2]:LDRB6,[0,#-120-2]:CMP6,#255:STREQB3,[0]:STREQB4,[0,#-1]:STREQB3,[0,#120]:STREQB4,[0,#119]:STRB3,[0,#240]!:STRB4,[0,#-1]:MOV5,#8:.wherethefuckrusrl:STRB3,[0,#120]!:STRB4,[0,#-1]:SUBS5,5,#1:BNE wherethefuckrusrl
 1430 LDRB6,[0,#238]:CMP6,#255:STRPLB3,[0,#120]:STRPLB4,[0,#119]:ADD0,0,#240:.nolefrecrl:SUBS9,9,#1:BNE rorlgol:LDMFD13!,{0-11,15}
 1440 .certificateofmerit:STMFD13!,{0-11,14}:FNadr(11,"mangroves",1):FNadr(10,"manrit",1):MOV9,#24:.rollgol:LDRB1,[0,#240]:LDRB1,[11,1]:CMP1,#7:ADDPL0,0,#1200:ADDPL0,0,#120:BPL nolefrecll:ADD2,10,1,LSL#2:LDRB3,[2]
 1450 LDRB4,[2,#1]:LDRB6,[0,#-120+2]:CMP6,#255:STREQB3,[0]:STREQB4,[0,#1]:MOV5,#11:.wtfareyousonll:STRB3,[0,#120]!:STRB4,[0,#1]:SUBS5,5,#1:BNE wtfareyousonll:.nolefrecll:ADD0,0,#120:SUBS9,9,#1:BNE rollgol:LDMFD13!,{0-11,15}
 1460 .lifeinforms:STMFD13!,{1-4,14}:FNadr(1,"bricksextrayoke",1):ADD1,1,#12*120*4:MOV2,#&10C0:LDMIA2,{2}:ADD2,2,#112:ADD2,2,#8*320:ADD1,1,0:ADD2,2,0:MOV3,#240:.quazimodo:LDR4,[1],#120:MOVS4,4:STRNE4,[2]:ADD2,2,#320:SUBS3,3,#1:BNE quazimodo
 1470 LDMFD13!,{1-4,15}
 1480 .shiftcolup:STMFD 13!,{12}
 1490 FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):FNldr(2,"y",1):MOV R2,R2,LSR #4:ADD R2,R2,#12:BL checkblock:MOVS 0,0:BNE zarbocolup
 1500 .movcolupLOOP:BL random:AND 0,0,#15:CMP 0,#10:BPL movcolupLOOP:FNadr(1,"screendata",2):ADD1,1,#3:MOV2,#24:.shcolupnspre:MOV3,#9:MOV4,#0:.spere:LDRB5,[1,3]:ORR4,4,5:SUBS3,3,#1:BPL spere:MOVS4,4:BNE overspere
 1510 ADD1,1,#16:SUBS2,2,#1:BNE shcolupnspre:B zarbocolup
 1520 .overspere:.shcolupns:MOVS3,0:MOV4,#0:BEQ movupcold:.spicland:LDRB5,[1],#1:ORR4,4,5:SUBS3,3,#1:BNE spicland:.movupcold:ADD1,1,#1:RSBS3,0,#9:BEQ movupcold2:.spicland2:LDRB5,[1],#1:ORR4,4,5:SUBS3,3,#1:BNE spicland2:.movupcold2
 1530 MOVS4,4:BEQ zarbocolup:ADD1,1,#6:SUBS2,2,#1:BNE shcolupns
 1540 FNadr(1,"screendata",2):ADD1,1,#3:MOV2,#24:.shcolupnsplen:MOVS3,0:MOV4,#0:BEQ movupcoldlen:.spiclen:LDRB5,[1],#1:MOVS5,5:MOVEQ4,#255:SUBS3,3,#1:BNE spiclen:.movupcoldlen:ADD1,1,#1:RSBS3,0,#9:BEQ movupcold2len:.spiclen2
 1550 LDRB5,[1],#1:MOVS5,5:MOVEQ4,#255:SUBS3,3,#1:BNE spiclen2:.movupcold2len:MOVS4,4:BEQ zarbocolup:ADD1,1,#6:SUBS2,2,#1:BNE shcolupnsplen
 1560 FNadr(1,"screendata",2):ADD1,1,#3:ADD1,1,0:ADD2,1,#16:MOV3,#23:MOV5,#0:.sluppclp:LDRB4,[2],#16:STRB4,[1],#16:ORR5,5,4:SUBS3,3,#1:BNE sluppclp:MOV4,#0:STRB4,[1]
 1570 MOVS5,5:BEQ zarbocolup
 1580 STMFD13!,{0}:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:BL certificateofmerit:LDMFD13!,{0}:STMFD13!,{0}:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:ADD0,0,#11:BL allofyou:LDMFD13!,{0}
 1590 STMFD13!,{0}:CMP 0,#9:BEQ noraddefeasence:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:ADD0,0,#12:BL certificateofmerit:LDMFD13!,{0}:STMFD13!,{0}:ADD0,0,0,LSL#1:MOV0,0,LSL#2:ADD0,0,#12:BL lifeinforms
 1600 .noraddefeasence:LDMFD13!,{0}
 1610 STMFD13!,{0}:MOVS0,0:BEQ natodefeasence:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:SUB0,0,#1:BL allofyou:LDMFD13!,{0}:STMFD13!,{0}:ADD0,0,0,LSL#1:MOV0,0,LSL#2:SUB0,0,#4:BL lifeinforms:.natodefeasence
 1620 LDMFD13!,{0}
 1630 FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD1,1,0,LSL#3:ADD2,1,#12*120:MOV3,#23*12:.sluppclp2:LDMIA2,{4-6}:STMIA1,{4-6}:ADD2,2,#120:ADD1,1,#120
 1640 SUBS3,3,#1:BNE sluppclp2:MOV4,#0:MOV5,4:MOV6,4:MOV3,#12:.sluppclp3:STMIA1,{4-6}:ADD1,1,#120:SUBS3,3,#1:BNE sluppclp3
 1650 MOV1,#356:LDR1,[1]:ADD1,1,#112:ADD1,1,#320*8:FNadr(2,"screencopy",1):ADD2,2,#112:ADD2,2,#320*8:FNadr(3,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD1,1,0,LSL#3:ADD2,2,0,LSL#2:ADD2,2,0,LSL#3:ADD3,3,0,LSL#2:ADD3,3,0,LSL#3
 1660 ADD3,3,#120*12*4:MOV4,#240:.sluppclpn:LDR5,[3]:LDR6,[3,#-120*12]:ORRS5,5,6:BEQ nogl:LDMIA3,{5-7}:MOVS5,5:LDMEQIA2,{5-7}:STMIA1,{5-7}:.nogl:ADD1,1,#320:ADD2,2,#320:ADD3,3,#120:SUBS4,4,#1:BNE sluppclpn
 1670 MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.zarbocolup:LDMFD 13!,{12}:B bakfromsumwereelseagnnew
 1680 .shiftcoldn:STMFD 13!,{12}:FNldr(2,"y",1):MOV R2,R2,LSR #4:CMP2,#24:BMI zarbocolup:FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):FNldr(2,"y",1)
 1690 MOV R2,R2,LSR #4:SUB2,2,#12:BL checkblock:MOVS 0,0:BNE zarbocolup
 1700 .movcoldnLOOP:BL random:AND 0,0,#15:CMP 0,#10:BPL movcoldnLOOP:FNadr(1,"screendata",2):ADD1,1,#3:MOV2,#24:.shcoldnnspre:MOV3,#9:MOV4,#0:.spedn:LDRB5,[1,3]:ORR4,4,5:SUBS3,3,#1:BPL spedn:MOVS4,4:BNE overspedn
 1710 ADD1,1,#16:SUBS2,2,#1:BNE shcoldnnspre:B zarbocolup
 1720 .overspedn:.shcoldnns:MOVS3,0:MOV4,#0:BEQ movdncold:.spiclanu:LDRB5,[1],#1:ORR4,4,5:SUBS3,3,#1:BNE spiclanu:.movdncold:ADD1,1,#1:RSBS3,0,#9:BEQ movdncold2:.spiclanu2:LDRB5,[1],#1:ORR4,4,5:SUBS3,3,#1:BNE spiclanu2:.movdncold2
 1730 MOVS4,4:BEQ zarbocoldn:ADD1,1,#6:SUBS2,2,#1:BNE shcoldnns
 1740 FNadr(1,"screendata",2):ADD1,1,#3:MOV2,#24:.shcoldnnsplen:MOVS3,0:MOV4,#0:BEQ movdncoldlen:.spdclen:LDRB5,[1],#1:MOVS5,5:MOVEQ4,#255:SUBS3,3,#1:BNE spdclen:.movdncoldlen:ADD1,1,#1:RSBS3,0,#9:BEQ movdncold2len:.spdclen2
 1750 LDRB5,[1],#1:MOVS5,5:MOVEQ4,#255:SUBS3,3,#1:BNE spdclen2:.movdncold2len:MOVS4,4:BEQ zarbocolup:ADD1,1,#6:SUBS2,2,#1:BNE shcoldnnsplen
 1760 FNadr(1,"screendata",2):ADD1,1,#3:ADD1,1,#23*16:ADD1,1,0:SUB2,1,#16:MOV3,#23:LDRB5,[1]:.sldnpclp:LDRB4,[2],#-16:STRB4,[1],#-16:ORR5,5,4:SUBS3,3,#1:BNE sldnpclp:MOV4,#0
 1770 STRB4,[1]:MOVS5,5:BEQ zarbocolup
 1780 STMFD13!,{0}:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:BL certificateofmerit:LDMFD13!,{0}:STMFD13!,{0}:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:ADD0,0,#11:BL allofyou:LDMFD13!,{0}
 1790 STMFD13!,{0}:CMP 0,#9:BEQ noraddefascent:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:ADD0,0,#12:BL certificateofmerit:LDMFD13!,{0}:STMFD13!,{0}:ADD0,0,0,LSL#1:MOV0,0,LSL#2:ADD0,0,#12:BL lifeinforms
 1800 .noraddefascent:LDMFD13!,{0}
 1810 STMFD13!,{0}:MOVS0,0:BEQ natodefascent:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:SUB0,0,#1:BL allofyou:LDMFD13!,{0}:STMFD13!,{0}:ADD0,0,0,LSL#1:MOV0,0,LSL#2:SUB0,0,#4:BL lifeinforms:.natodefascent
 1820 LDMFD13!,{0}:STMFD13!,{0-11}:FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD0,1,0,LSL#3:ADD0,0,#12*24*120
 1830 SUB5,0,#120*12:SUB5,5,#120*3:FNadr(11,"mangroves",1):LDRB0,[5,#124]:LDRB1,[11,0]:CMP1,#7:BPL norecolnesNEDQW
 1840 LDRB0,[5,#-1]:LDRB0,[11,0]:CMP0,#7:BPL notfirsetNEDQW:LDRB0,[5,#12]:LDRB0,[11,0]:CMP0,#7:BPL nottripsetNEDQW:FNadr(11,"mandil4",1):B zempolNEDQW:.nottripsetNEDQW:FNadr(11,"mandil1",1):B zempolNEDQW:.notfirsetNEDQW
 1850 LDRB0,[5,#12]:LDRB0,[11,0]:CMP0,#7:BPL notsecsetNEDQW:FNadr(11,"mandil2",1):B zempolNEDQW:.notsecsetNEDQW
 1860 FNadr(11,"mandil3",1):.zempolNEDQW:ADD1,1,1,LSL#1:ADD11,11,1,LSL#3:ADD6,5,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:ADD6,6,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:FNadr(11,"mangroves",1):.norecolnesNEDQW
 1870 LDMFD13!,{0-11}
 1880 FNadr(1,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD1,1,0,LSL#3:ADD1,1,#120*288:SUB1,1,#120:SUB2,1,#12*120:MOV3,#23*12:.sldnpclp2:LDMIA2,{4-6}:STMIA1,{4-6}:SUB2,2,#120:SUB1,1,#120
 1890 SUBS3,3,#1:BNE sldnpclp2:MOV4,#0:MOV5,4:MOV6,4:MOV3,#12:.sldnpclp3:STMIA1,{4-6}:SUB1,1,#120:SUBS3,3,#1:BNE sldnpclp3
 1900 MOV1,#356:LDR1,[1]:ADD1,1,#112:ADD1,1,#320*8:FNadr(2,"screencopy",1):ADD2,2,#112:ADD2,2,#320*8:FNadr(3,"bricksextrayoke",1):ADD1,1,0,LSL#2:ADD1,1,0,LSL#3:ADD2,2,0,LSL#2:ADD2,2,0,LSL#3:ADD3,3,0,LSL#2:ADD3,3,0,LSL#3
 1910 ADD3,3,#120*12*4:MOV4,#240-12:.sldnpclpn:LDR5,[3]:LDR6,[3,#120*12]:ORRS5,5,6:BEQ nugl:LDMIA3,{5-7}:MOVS5,5:LDMEQIA2,{5-7}:STMIA1,{5-7}:.nugl:ADD1,1,#320:ADD2,2,#320:ADD3,3,#120:SUBS4,4,#1:BNE sldnpclpn
 1920 MOV4,#12:.sldnpclpn2:LDMIA3,{5-7}:MOVS5,5:LDMEQIA2,{5-7}:STMIA1,{5-7}:ADD1,1,#320:ADD2,2,#320:ADD3,3,#120:SUBS4,4,#1:BNE sldnpclpn2
 1930 MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.zarbocoldn:LDMFD 13!,{12}:B bakfromsumwereelseagnnew
 1940 .addaro:STMFD 13!,{12}
 1950 FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):FNldr(2,"y",1):MOV R2,R2,LSR #4:ADD R2,R2,#12:BL checkblock:MOVS 0,0:BNE zarbo
 1960 FNadr(2,"screendata",2):ADD 2,2,#16:MOV 7,#23:.flinglwingl:LDMIA 2,{3-6}:STMDB 2,{3-6}:ADD 2,2,#16:SUBS 7,7,#1:BNE flinglwingl:MOV 3,#&85:ADD 3,3,#&8500:ADD 3,3,#&850000:MOV 4,#0:MOV5,#0:MOV 6,3,LSL #8
 1970 STMDB 2,{3-6}:FNadr(0,"bricksextrayoke",1):ADD 1,0,#12*120:MOV 2,#276*120/4/10:.inallproblemsexceptthefirstone:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:SUBS 2,2,#1:BNE inallproblemsexceptthefirstone
 1980 MOV 3,#0:MOV4,3:MOV5,3:MOV6,3:MOV7,3:MOV8,3:MOV9,3:MOV10,3:MOV11,3:MOV12,3:MOV 2,#12*120/4/10:.inallproblemsexceptthefirsttwo:STMIA 0!,{3-12}:SUBS 2,2,#1:BNE inallproblemsexceptthefirsttwo
 1990 MOV 0,#356:LDR 0,[0]:ADD 0,0,#112:ADD 0,0,#8*320:FNadr(1,"bricksextrayoke",1):ADD 1,1,#48*120:FNadr(2,"screencopy",1):ADD 2,2,#112:ADD 2,2,#8*320
 2000 MOV3,#240:.gettostartofyokes:LDMIA 1!,{5-10}:MOVS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7
 2010 MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10
 2020 BNE dundundundun:ADD0,0,#320*12:ADD2,2,#320*12:ADD1,1,#120*10:ADD1,1,#120:SUBS3,3,#12:BNE gettostartofyokes:B fandeldoozyyno:.dundundundun:SUB1,1,#120
 2030 MOV8,#12*120:ADD8,8,#12:.porderattackonmars:MOV 4,#10:.porderattackonpluto:LDMIA 1!,{5-7}:MOVS 5,5:ADDNE 2,2,#12:BNE foodgle:LDR9,[1,-8]:MOVS9,9:LDMNEIA 2!,{5-7}:BNE foodgle:ADD2,2,#12:ADD0,0,#12:B fatchancescum:.foodgle
 2040 STMIA 0!,{5-7}:.fatchancescum:SUBS 4,4,#1:BNE porderattackonpluto:ADD 0,0,#320-120:ADD 2,2,#320-120
 2050 SUBS 3,3,#1:BNE porderattackonmars:.fandeldoozyyno:MOV 0,#31:MOV 1,#3:MOV 2,#276:BL dead:MOV 0,#31:MOV 1,#36:MOV 2,#276:STMFD 13!,{0-2}:BL printblock:LDMFD 13!,{0-2}:BL printblockextra
 2060 MOV 0,#31:MOV 1,#12:MOV 2,#276:BL dead:MOV 0,#31:MOV 1,#144:MOV 2,#276:STMFD 13!,{0-2}:BL printblock:LDMFD 13!,{0-2}:BL printblockextra
 2070 BL random:AND 12,0,#7:MOV 2,#276:MOV 3,#0:MOV 0,#31:.nightvisiongoggles:CMP 3,12:BEQ noodlegoggles:ADD 1,3,#4:STMFD 13!,{0-3,12}:BL dead:LDMFD 13!,{0-3,12}:ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:STMFD 13!,{0-3,12}
 2080 BL printblock:LDMFD 13!,{0-3,12}:STMFD 13!,{0-3,12}:BL printblockextra:LDMFD 13!,{0-3,12}:.noodlegoggles:ADD 3,3,#1:CMP 3,#8:BNE nightvisiongoggles
 2090 MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.zarbo:LDMFD 13!,{12}:B bakfromsumwereelse
 2100 .manrit:DCB208:DCB211:DCB254:DCB0:DCB56:DCB59:DCB214:DCB0:DCB176:DCB179:DCB222:DCB0:DCB164:DCB167:DCB218:DCB0:DCB196:DCB199:DCB250:DCB0:DCB76:DCB79:DCB242:DCB0:DCB88:DCB91:DCB246:DCB0:ALIGN
 2110 .sandalthell:STMFD13!,{0-11}:MOV4,0:SUB5,4,#360:FNadr(11,"mangroves",1):MOV3,#10:.frazlpqweNED:LDRB0,[5,#124]:LDRB1,[11,0]:CMP1,#7:BPL norecolnesNED
 2120 LDRB0,[5,#-1]:LDRB0,[11,0]:CMP0,#7:BPL notfirsetNED:LDRB0,[5,#12]:LDRB0,[11,0]:CMP0,#7:BPL nottripsetNED:FNadr(11,"mandil4",1):B zempolNED:.nottripsetNED:FNadr(11,"mandil1",1):B zempolNED:.notfirsetNED
 2130 LDRB0,[5,#12]:LDRB0,[11,0]:CMP0,#7:BPL notsecsetNED:FNadr(11,"mandil2",1):B zempolNED:.notsecsetNED
 2140 FNadr(11,"mandil3",1):.zempolNED:ADD1,1,1,LSL#1:ADD11,11,1,LSL#3:ADD6,5,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:ADD6,6,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:FNadr(11,"mangroves",1):.norecolnesNED:ADD5,5,#12:SUBS3,3,#1:BNE frazlpqweNED
 2150 ADD5,5,#4*120:FNadr(11,"mangroves",1):MOV3,#10:.frazlpqwe2NED:LDRB0,[5,#-116]:LDRB1,[11,0]:CMP1,#7:BPL norecolnes2NED
 2160 LDRB0,[5,#-1]:LDRB0,[11,0]:CMP0,#7:BPL notfirset2NED:FNadr(11,"mandil5",1):B zempol2NED:.notfirset2NED:FNadr(11,"mandil6",1):.zempol2NED:ADD1,1,1,LSL#1:ADD11,11,1,LSL#3:SUB6,5,#120
 2170 LDMIA11!,{0-2}:STMIA6,{0-2}:SUB6,6,#120:LDMIA11!,{0-2}:STMIA6,{0-2}:FNadr(11,"mangroves",1):.norecolnes2NED:ADD5,5,#12:SUBS3,3,#1:BNE frazlpqwe2NED
 2180 LDMFD13!,{0-11}:MOVS15,14
 2190 .rotorite:STMFD 13!,{12}:FNadr(0,"screendata",2):ADD0,0,#16*5:MOV 1,#19:.shrlrln1:LDMIA0!,{2-5}:AND6,2,#255<<24:AND7,5,#255:ORR6,6,7:ORR6,6,3:ORRS6,6,4:BNE gormshr:SUBS1,1,#1:BNE shrlrln1:LDMFD13!,{12}
 2200 B bakfromsumwereneo:.gormshr:ADD1,1,#1:ORR10,1,1,LSR#1:ORR10,10,1,LSR#2:ORR10,10,1,LSR#3:ORR10,10,1,LSR#4:MOV11,1:.shrablockLOOP2:BL random:AND 1,0,10:CMP 1,11:BPL shrablockLOOP2
 2210 RSB0,1,#23
 2220 STR0,tent:FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):SUB 1,1,#1:FNldr(2,"y",1):MOV R2,R2,LSR #4:BL checkblock:MOVS 0,0:BNE nororite
 2230 FNadr(0,"screendata",2):LDR1,tent:ADD0,0,1,LSL#4:LDMIA0,{2-5}:AND6,2,#255<<24:ORR6,6,3:ORRS6,6,4:BEQ nororite:BIC5,5,#255:ORR5,5,4,LSR #24:MOV4,4,LSL #8:ORR4,4,3,LSR#24:MOV3,3,LSL#8:ORR3,3,2,LSR#24:BIC2,2,#255<<24:STMIA0!,{2-5}
 2240 MOV 0,#356:LDR 0,[0]:FNadr(2,"screencopy",1):SUB2,2,0:ADD 0,0,#112:ADD 0,0,#8*320:LDR1,tent:SUB1,1,#4:ADD1,1,1,LSL#1:ADD1,1,1,LSL#2:ADD0,0,1,LSL#8:ADD2,2,0:FNadr(1,"bricksextrayoke",1):LDR3,tent:ADD3,3,3,LSL#3
 2250 ADD3,3,3,LSL#2:ADD1,1,3,LSL#5:STMFD13!,{0-2}:ADD0,1,#12*120:SUB1,0,#12:MOV2,#12:.rotorl2:LDMDB 1!,{3-11}:STMDB0!,{3-11}:LDMDB 1!,{3-11}:STMDB0!,{3-11}:LDMDB 1!,{3-11}:STMDB0!,{3-11}:SUB1,1,#12:MOV3,#0:MOV4,3:MOV5,4:STMDB0!,{3-5}
 2260 SUBS2,2,#1:BNE rotorl2
 2270 STMFD13!,{0-11}
 2280 BL sandalthell
 2290 ADD0,0,#12*120
 2300 BL sandalthell
 2310 LDMFD13!,{0-11}:STMFD13!,{0-11}:ADD0,0,#119:FNadr(11,"mangroves",1):LDRB1,[0,#120*2]:LDRB1,[11,1]:CMP1,#7:BPL noritrec:FNadr(2,"manrit",0):ADD2,2,1,LSL#2:LDRB3,[2,#1]:LDRB4,[2,#2]:STRB3,[0,#240]!:STRB4,[0,#-1]:MOV5,#8
 2320 .wherethefuckrusim:STRB3,[0,#120]!:STRB4,[0,#-1]:SUBS5,5,#1:BNE wherethefuckrusim:.noritrec
 2330 LDMFD13!,{0-11}
 2340 LDMFD13!,{0-2}:SUB0,0,#320*2:SUB1,1,#120*2:SUB2,2,#320*2:LDR3,tent:CMP3,#23:MOVEQ3,#14:MOVNE3,#16:.proderattackonmars:LDMIA 1!,{5-7}:MOVS 5,5:LDMEQIA2!,{5-7}:ADDNE2,2,#12:STMIA0!,{5-7}:MOV4,#8:.proderattackonpluto:LDMIA1!,{5-7}
 2350 MOVS5,5:ADDNE2,2,#12:BNE frodgle:LDMIA1,{9}:MOVS9,9:LDMNEIA 2!,{5-7}:BNE frodgle
 2360 ADD2,2,#12:ADD0,0,#12:B froch:.frodgle:STMIA 0!,{5-7}:.froch:SUBS 4,4,#1:BNE proderattackonpluto:LDMIA 1!,{5-7}:MOVS 5,5:ADDNE 2,2,#12:LDMEQIA 2!,{5-7}:STMIA 0!,{5-7}:ADD 0,0,#320-120:ADD 2,2,#320-120
 2370 SUBS 3,3,#1:BNE proderattackonmars:MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.nororite:LDMFD 13!,{12}:B bakfromsumwereneo
 2380 .tent:DCD 20
 2390 .rotoleft:STMFD 13!,{12}:FNadr(0,"screendata",2):ADD0,0,#16*5:MOV 1,#19:.shllrln1:LDMIA0!,{2-5}:AND6,2,#255<<24:AND7,5,#255:ORR6,6,7:ORR6,6,3:ORRS6,6,4:BNE gormshl:SUBS1,1,#1:BNE shllrln1:LDMFD13!,{12}
 2400 B bakfromsumwereneo:.gormshl:ADD1,1,#1:ORR10,1,1,LSR#1:ORR10,10,1,LSR#2:ORR10,10,1,LSR#3:ORR10,10,1,LSR#4:MOV11,1:.shlablockLOOP2:BL random:AND 1,0,10:CMP 1,11:BPL shlablockLOOP2:RSB0,1,#23
 2410 STR0,tent:FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):ADD 1,1,#1:FNldr(2,"y",1):MOV R2,R2,LSR #4:BL checkblock:MOVS 0,0:BNE noroleft
 2420 FNadr(0,"screendata",2):LDR1,tent:ADD0,0,1,LSL#4:LDMIA0,{2-5}:AND6,5,#255:ORR6,6,3:ORRS6,6,4:BEQ noroleft:BIC2,2,#255<<24:ORR2,2,3,LSL#24:MOV3,3,LSR#8:ORR3,3,4,LSL#24:MOV4,4,LSR#8:ORR4,4,5,LSL#24:BIC5,5,#255:STMIA0!,{2-5}
 2430 MOV 0,#356:LDR 0,[0]:FNadr(2,"screencopy",1):SUB2,2,0:ADD 0,0,#112:ADD 0,0,#8*320:LDR1,tent:SUB1,1,#4:ADD1,1,1,LSL#1:ADD1,1,1,LSL#2:ADD0,0,1,LSL#8:ADD2,2,0:FNadr(1,"bricksextrayoke",1):LDR3,tent:ADD3,3,3,LSL#3
 2440 ADD3,3,3,LSL#2:ADD1,1,3,LSL#5:STMFD13!,{0-2}:ADD0,1,#12:MOV2,#12:.rotoll2:LDMIA0!,{3-11}:STMIA1!,{3-11}:LDMIA0!,{3-11}:STMIA1!,{3-11}:LDMIA0!,{3-11}:STMIA1!,{3-11}:ADD0,0,#12:MOV3,#0:MOV4,3:MOV5,4:STMIA1!,{3-5}
 2450 SUBS2,2,#1:BNE rotoll2:SUB0,1,#120*12
 2460 STMFD13!,{0-11}:BL sandalthell:ADD0,0,#12*120:BL sandalthell
 2470 LDMFD13!,{0-11}:STMFD13!,{0-11}:FNadr(11,"mangroves",1):LDRB1,[0,#120*2]:LDRB1,[11,1]:CMP1,#7:BPL nolefrec:FNadr(2,"manrit",1):ADD2,2,1,LSL#2:LDRB3,[2]:LDRB4,[2,#1]:MOV5,#11:.wtfareyouson:STRB3,[0,#120]!:STRB4,[0,#1]:SUBS5,5,#1
 2480 BNE wtfareyouson:.nolefrec:LDMFD13!,{0-11}
 2490 LDMFD13!,{0-2}:ADD0,0,#13*320:ADD0,0,#120:ADD1,1,#14*120:ADD2,2,#13*320:ADD2,2,#120:LDR3,tent:CMP3,#23:MOVEQ3,#14:MOVNE3,#16:SUBEQ0,0,#640:SUBEQ1,1,#240:SUBEQ2,2,#640:.ploderattackonmars:LDMDB1!,{5-7}:MOVS5,5:SUBNE2,2,#12
 2500 LDMEQDB2!,{5-7}:STMDB0!,{5-7}:MOV4,#8:.ploderattackonpluto:LDMDB1!,{5-7}:MOVS5,5:SUBNE2,2,#12:BNE flodgle
 2510 LDMDB1,{9}:MOVS9,9:LDMNEDB 2!,{5-7}:BNE flodgle:SUB2,2,#12:SUB0,0,#12:B floch:.flodgle:STMDB0!,{5-7}:.floch:SUBS 4,4,#1:BNE ploderattackonpluto:LDMDB1!,{5-7}:MOVS 5,5:SUBNE2,2,#12:LDMEQDB2!,{5-7}:STMDB0!,{5-7}:SUB0,0,#200:SUB2,2,#200
 2520 SUBS 3,3,#1:BNE ploderattackonmars:MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.noroleft:LDMFD 13!,{12}:B bakfromsumwereneo
 2530 .rotlrite:STMFD 13!,{12}:FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):SUB 1,1,#1:FNldr(2,"y",1):MOV R2,R2,LSR #4:BL checkblock:MOVS 0,0:BNE idinedonrotlrite
 2540 FNadr(0,"screendata",2):MOV 1,#24:.rotlrln1:LDMIA0!,{2-5}:AND6,2,#255<<24:AND7,5,#255:ORR6,6,7:ORR6,6,3:ORRS6,6,4:BNE gormr:SUBS1,1,#1:BNE rotlrln1:B idinedonrotlrite:.gormr:AND6,2,#255<<24:ORR6,6,3:ORRS6,6,4
 2550 BEQ idinedonrotlrite:LDMIA0!,{2-5}:SUBS1,1,#1:BNE gormr
 2560 FNadr(2,"screendata",2):MOV 7,#24:.rotlrl1:LDMIA 2,{3-6}:BIC6,6,#255:ORR6,6,5,LSR #24:MOV5,5,LSL #8:ORR5,5,4,LSR#24:MOV4,4,LSL#8:ORR4,4,3,LSR#24:BIC3,3,#255<<24:STMIA2!,{3-6}:SUBS7,7,#1:BNE rotlrl1
 2570 FNadr(0,"bricksextrayoke",1):ADD0,0,#107:BL allofyou
 2580 MOV 0,#356:LDR 0,[0]:ADD 0,0,#112:ADD 0,0,#8*320:FNadr(1,"bricksextrayoke",1):ADD 1,1,#48*120:FNadr(2,"screencopy",1):ADD 2,2,#112:ADD 2,2,#8*320
 2590 MOV3,#240:.gettostartofrotlr:LDMIA 1!,{5-10}:MOVS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7
 2600 MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:BNE dundunrotlr:ADD0,0,#320*12
 2610 ADD2,2,#320*12:ADD1,1,#120*10:ADD1,1,#120:SUBS3,3,#12:BNE gettostartofrotlr:B fandelrotlr:.dundunrotlr:SUB1,1,#120:STMFD13!,{0-3}
 2620 FNadr(0,"bricksextrayoke",1):ADD0,0,#120*288:SUB1,0,#12:MOV2,#288:.rotlrl2:LDMDB 1!,{3-11}:STMDB0!,{3-11}:LDMDB 1!,{3-11}:STMDB0!,{3-11}:LDMDB 1!,{3-11}:STMDB0!,{3-11}:SUB1,1,#12:MOV3,#0:MOV4,3:MOV5,4:STMDB0!,{3-5}
 2630 SUBS2,2,#1:BNE rotlrl2
 2640 LDMFD13!,{0-3}
 2650 .prrderattackonmars:ADD1,1,#12:LDMIA2!,{5-7}:STMIA 0!,{5-7}:MOV 4,#8:.prrderattackonpluto:LDMIA 1!,{5-7}:MOVS 5,5:ADDNE 2,2,#12:BNE frrdgle:LDMIA1,{9}:MOVS9,9:LDMNEIA 2!,{5-7}:BNE frrdgle:ADD2,2,#12:ADD0,0,#12:B frrch:.frrdgle
 2660 STMIA 0!,{5-7}:.frrch:SUBS 4,4,#1:BNE prrderattackonpluto:LDMIA 1!,{5-7}:MOVS 5,5:ADDNE 2,2,#12:LDMEQIA 2!,{5-7}:STMIA 0!,{5-7}:ADD 0,0,#320-120:ADD 2,2,#320-120
 2670 SUBS 3,3,#1:BNE prrderattackonmars:.fandelrotlr
 2680 MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.idinedonrotlrite:LDMFD 13!,{12}:B bakfromsumwerenew
 2690 .rotlleft:STMFD 13!,{12}:FNldr(0,"ps",1):FNldr(1,"brick",1):ADD R0,R0,R1,LSL #2:FNldr(1,"x",1):ADD1,1,#1:FNldr(2,"y",1):MOV R2,R2,LSR #4:BL checkblock:MOVS 0,0:BNE idinedonrotlleft
 2700 FNadr(0,"screendata",2):MOV 1,#24:.rotllln1:LDMIA0!,{2-5}:AND6,2,#255<<24:AND7,5,#255:ORR6,6,7:ORR6,6,3:ORRS6,6,4:BNE gorm:SUBS1,1,#1:BNE rotllln1:B idinedonrotlleft:.gorm:AND6,5,#255:ORR6,6,3:ORRS6,6,4:BEQ idinedonrotlleft
 2710 LDMIA0!,{2-5}:SUBS1,1,#1:BNE gorm
 2720 FNadr(2,"screendata",2):MOV 7,#24:.rotlll1:LDMIA 2,{3-6}:BIC3,3,#255<<24:ORR3,3,4,LSL #24:MOV4,4,LSR#8:ORR4,4,5,LSL#24:MOV5,5,LSR#8:ORR5,5,6,LSL#24:BIC6,6,#255:STMIA2!,{3-6}:SUBS7,7,#1:BNE rotlll1
 2730 FNadr(0,"bricksextrayoke",1):ADD0,0,#12:BL certificateofmerit
 2740 MOV 0,#356:LDR 0,[0]:ADD 0,0,#112:ADD 0,0,#8*320:FNadr(1,"bricksextrayoke",1):ADD 1,1,#48*120:FNadr(2,"screencopy",1):ADD 2,2,#112:ADD 2,2,#8*320
 2750 MOV3,#240:.gettostartofrotll:LDMIA 1!,{5-10}:MOVS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7
 2760 MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:LDMIA 1!,{5-10}:MOVEQS5,5:MOVEQS6,6:MOVEQS7,7:MOVEQS8,8:MOVEQS9,9:MOVEQS10,10:BNE dundunrotll:ADD0,0,#320*12
 2770 ADD2,2,#320*12:ADD1,1,#120*10:ADD1,1,#120:SUBS3,3,#12:BNE gettostartofrotll:B fandelrotll:.dundunrotll:SUB1,1,#120:STMFD13!,{0-3}
 2780 FNadr(0,"bricksextrayoke",1):ADD1,0,#12:MOV2,#288:.rotlll2:LDMIA1!,{3-11}:STMIA0!,{3-11}:LDMIA1!,{3-11}:STMIA0!,{3-11}:LDMIA1!,{3-11}:STMIA0!,{3-11}:ADD1,1,#12:MOV3,#0:MOV4,3:MOV5,4:STMIA0!,{3-5}
 2790 SUBS2,2,#1:BNE rotlll2
 2800 LDMFD13!,{0-3}
 2810 .prlderattackonmars:LDMIA 1!,{5-7}:MOVS 5,5:ADDNE 2,2,#12:LDMEQIA 2!,{5-7}:STMIA 0!,{5-7}:MOV 4,#8:.prlderattackonpluto:LDMIA 1!,{5-7}:MOVS 5,5:ADDNE 2,2,#12:BNE frldgle:LDR9,[1,#-24]:MOVS9,9:LDMNEIA 2!,{5-7}:BNE frldgle:ADD2,2,#12
 2820 ADD0,0,#12:B frlch:.frldgle:STMIA 0!,{5-7}:.frlch:SUBS 4,4,#1:BNE prlderattackonpluto:ADD1,1,#12:LDMIA 2!,{5-7}:STMIA 0!,{5-7}:ADD 0,0,#320-120:ADD 2,2,#320-120:SUBS 3,3,#1:BNE prlderattackonmars:.fandelrotll
 2830 MOV 0,#1:MVN 1,#10:MOV 2,#&6800:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control":.idinedonrotlleft:LDMFD 13!,{12}:B bakfromsumwerenew
 2840 FNASSEMBLE
 2850 FNMYASS
 2860 FNASSEMBLE2
 2870 FNstafn
 2880 .nobrix:]FORA%=0TO42:[OPTpass:DCD8+(A%>>1):]NEXT:[OPTpass
 2890 .levelfills:FNalfi("<Tetris$Dir>Data.Fills")
 2900 .data:FNalfi("<Tetris$Dir>Data.LgtSpr")
 2910 .tantab:FNsp(1024)
 2920 .tabl:FNalfi("<Tetris$Dir>Data.LgsPtr")
 2930 .startscr:FNalfi("<Tetris$Dir>Data.MainPic")
 2940 .gamescdat:FNalfi("<Tetris$Dir>Data.GameScDat")
 2950 .screencopy:FNalsp(81920)
 2960 FNsp(130*12)
 2970 .startbit
 2980 .bricksextrayoke
 2990 FNsp(120*(240+48))
 3000 FNsp(360)
 3010 .colword2:DCD63+63*256+63*65536+63*256*65536
 3020 .poyner:DCB0:DCB1:DCB8:DCB32:DCB8:DCB10:DCDpodat
 3030 ALIGN
 3040 .st1:EQUS"   Well Done":DCB0:ALIGN:.st2:EQUS"    You have":DCB0:ALIGN:.st3:EQUS"   completed":DCB0:ALIGN:.st4:EQUS"    level ":.numaa:EQUS"0  ":DCB0:ALIGN:.st4b:EQUS"   the bonus":DCB0:ALIGN:.st4c:EQUS"     level":DCB0:ALIGN
 3050 .st5:EQUS" Your score is":DCB0:ALIGN:.st6:EQUS"    ":.numab:EQUS"0          ":DCB0:ALIGN:.st7:EQUS"     Drop":DCB0:ALIGN:.st7b:EQUS"  Bonus level":DCB0:ALIGN
 3060 .upalevel
 3070 FNldr(3,"level",1):CMP3,#42:BEQ uvewun
 3080 FNadr(0,"sc",1):LDMIA0,{1}:FNldr(2,"dropusedmuchly",1):MOVS2,2:ADDNE1,1,#512:ADDNE1,1,3,LSL#9:STMIA0,{1}
 3090 FNadr(12,"bricksextrayoke",1):ADD 12,12,#48*120
 3100 MOV 11,#20:MOV 8,#48
 3110 .zondosd
 3120 MOV 10,#120/4/3:MOV 9,#0:.kjd:LDMIA 12!,{0-3}:ORR 9,9,0:ORR 9,9,1:ORR 9,9,2:ORR 9,9,3:SUBS 10,10,#1:BNE kjd:ADD 12,12,#120*8:ADD 12,12,#120*3
 3130 MOVS 9,9:BNE nomorefans
 3140 MOV 0,#28:MOV 1,#36:MOV 2,8:STMFD 13!,{8,11,12}:BL printblock:LDMFD 13!,{8,11,12}
 3150 MOV 0,#29:MOV 1,#36+48:MOV 2,8:STMFD 13!,{8,11,12}:BL printblock:LDMFD 13!,{8,11,12}
 3160 MOV 0,#30:MOV 1,#36+48+48:MOV 2,8:STMFD 13!,{8,11,12}:BL printblock:LDMFD 13!,{8,11,12}
 3170 STMFD 13!,{0-12}:FNadr(1,"sc",1):LDR 0,[1]:FNldr(3,"skillev",1):CMP3,#1:MOVEQ8,8,ASR#1:CMP3,#3:MOVEQ8,8,LSL#1:FNldr(2,"nexusedalways",1):MOVS2,2:ADDEQ8,8,8,ASR#1
 3180 FNldr(2,"dropusedmuchly",1):MOVS2,2:MOVNE8,8,LSL#2
 3190 ADD0,0,8,ASR#1:STR 0,[1]:BL scorer:LDMFD 13!,{0-12}
 3200 BL wooter
 3210 ADD 8,8,#12
 3220 SUBS 11,11,#1:BNE zondosd:LDR0,bonusques:MOVS0,0:ADDNE11,11,#10
 3230 .nomorefans
 3240 FNadr(0,"dropusedmuchly",1):MOV1,#1:STMIA0,{1}
 3250 MOV0,#0:STR0,afterbon
 3260 FNldr(0,"skillev",1):CMP0,#1:BEQ nonny
 3270 MVN0,#0:STR0,threednostop
 3280 FNldr(0,"level",1):ADD0,0,#1:CMP0,#40:BEQ nonny:.reploop:SUBS0,0,#5:BEQ bonoospos:BPL reploop
 3290 .nonny:MOV0,#0:STR0,bonusques
 3300 FNldr(0,"nex",1):MOVS0,0:BEQ lomyorangeimanorangeimanorange:FNldr(0,"newbrick",1):MOV 0,0,LSL #2:FNadr(3,"spritedata",1):LDR 4,[3,0,LSL #2]:ADD 3,3,4:MOV4,#356:LDMIA4,{4}:ADD4,4,#(263+28*320)AND&FF00:ADD4,4,#(263+28*320)AND&FF
 3310 CMP0,#8:ADDPL4,4,#4:CMP 0,#12:SUBMI 4,4,#12*320:CMP 0,#4
 3320 ADDEQ4,4,#320*6:MOV 2,#96:MOV 10,#48:STMFD13!,{0-12,14}:BL inheretoprintnext:LDMFD13!,{0-12,14}:.lomyorangeimanorangeimanorange
 3330 .afternonny
 3340 FNldr(0,"level",1):FNadr(1,"numaa",1):MOV 2,#3:SWI "OS_BinaryToDecimal"
 3350 FNldr(0,"sc",1):FNadr(1,"numabb",1):MOV 2,#7:SWI "OS_BinaryToDecimal":ADD 1,1,2,LSR #1:SUB 1,1,#3:FNadr(0,"numab",0):MOV 2,#6:.askjhaD:LDRB 3,[1],#1:STRB 3,[0],#1:SUBS 2,2,#1:BPL askjhaD
 3360 FNldr(1,"level",1):FNadr(0,"nobrix",1):LDR 0,[0,1,LSL #2]:FNadr(1,"nolinesleft",1):STR 0,[1]:FNadr(1,"numac",1):MOV 2,#2:SWI "OS_BinaryToDecimal"
 3370 SWI 256+5
 3380 MOV 10,#448:MOV 11,#928:LDR12,afterbon:MOVS12,12:BEQ doprints1:LDR12,bonustimer:MOVS12,12:BGE donotprints1:.doprints1:ADR12,st1:BL printthan
 3390 BL wooter:.donotprints1
 3400 MOV 10,#448:MOV 11,#928-144:ADR 12,st2:BL printthan
 3410 BL wooter
 3420 MOV 10,#448:MOV 11,#928-144-48:ADR 12,st3:BL printthan
 3430 BL wooter
 3440 MOV 10,#448:MOV 11,#928-144-48-48:LDR12,afterbon:MOVS12,12:ADREQ 12,st4:ADRNE12,st4b:BL printthan
 3450 BL wooter
 3460 LDR0,afterbon:MOVS0,0:BEQ noaging:MOV 10,#448:MOV 11,#928-144-48-48-48:ADR12,st4c:BL printthan:BL wooter:.noaging
 3470 MOV 10,#448:MOV 11,#928-144-48-48-144-96:ADR 12,st5:BL printthan
 3480 BL wooter
 3490 MOV 10,#448:MOV 11,#928-144-48-48-144-48-96:ADR 12,st6:BL printthan
 3500 BL wooter
 3510 MOV 10,#448:MOV 11,#928-144-48-48-144-48-144-96:LDR12,bonusques:MOVS12,12:ADREQ12,st7:ADRNE12,st7b:BL printthan
 3520 BL wooter
 3530 LDR0,bonusques:MOVS0,0:BNE nocknock
 3540 MOV 10,#448:MOV 11,#928-144-48-48-144-48-144-48-96:FNadr(12,"st8",0):BL printthan
 3550 BL wooter
 3560 MOV 10,#448:MOV 11,#928-144-48-48-144-48-144-48-48-96:FNadr(12,"st9",0):BL printthan
 3570 BL wooter
 3580 MOV 10,#448:MOV 11,#928-144-48-48-144-48-144-48-48-48-96:FNadr(12,"stA",0):BL printthan
 3590 BL wooter
 3600 .nocknock
 3610 LDR0,afterbon:MOVS0,0:BEQ nogaghunph
 3620 MOV12,#2048:SUB12,12,#8:.fringexxos:MOV1,12:MOV0,#&10C0:LDMIA0,{0}:FNadr(2,"screencopy",1):SUB2,2,0:ADD0,0,#81920:SUB0,0,#8*320:ADD0,0,#12:MOV3,1,LSR#3:AND3,3,#63:ADD3,3,3,LSL#2:SUB0,0,3,LSL#6
 3630 MOV3,1,LSR#9:ADD3,3,3,LSL#2:ADD0,0,3,LSL#2:ADD2,2,0:LDMIA2,{3-6}:STMIA0,{3-6}:SUBS12,12,#8:BPL fringexxos
 3640 .nogaghunph
 3650 MOV 7,#50:.flootywoo:FNwt:SWI "OS_Byte":STMFD 13!,{7}:LDMFD 13!,{7}:BL gotopausornot:SUBS 7,7,#1:BNE flootywoo
 3660 MOV 11,#20:MOV 8,#48
 3670 .hingalopwhoops
 3680 MOV 0,#28:MOV 1,#36:MOV 2,8:STMFD 13!,{8,11,12}:BL delblock:LDMFD 13!,{8,11,12}
 3690 MOV 0,#29:MOV 1,#36+48:MOV 2,8:STMFD 13!,{8,11,12}:BL delblock:LDMFD 13!,{8,11,12}
 3700 MOV 0,#30:MOV 1,#36+48+48:MOV 2,8:STMFD 13!,{8,11,12}:BL delblock:LDMFD 13!,{8,11,12}
 3710 FNwt:SWI "OS_Byte"
 3720 ADD 8,8,#12
 3730 SUBS 11,11,#1:BNE hingalopwhoops
 3740 MOV 0,#1:MVN 1,#11:MOV 2,#&6000:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control"
 3750 LDR0,bonusques:MOVS0,0:BEQ nogagup
 3760 LDR0,bonustimer:MOV1,#&10C0:LDMIA1,{1}:ADD1,1,#81920:SUB1,1,#8*320:ADD1,1,#12:MOV12,#0:.gageuplp1:MOV10,#4:.gagelp:MOV3,12,LSR#3:AND3,3,#63:ADD3,3,3,LSL#2:SUB2,1,3,LSL#6:MOV3,12,LSR#9:ADD3,3,3,LSL#2:ADD2,2,3,LSL#2:LDR4,ng1
 3770  LDR5,ng2:LDR6,ng3:LDR7,ng4:STMIA2,{4-7}:ADD12,12,#8:CMP12,0:BPL nogagup2
 3780  SUBS10,10,#1:BNE gagelp:STMFD13!,{0-12}:FNwt:SWI "OS_Byte"
 3790  FNadr(5,"sc",1):LDMIA5,{3}:MOV12,12,ASR#6:SUB12,12,12,ASR#2:MLA 3,12,12,3:STMIA5,{3}:BL scorer
 3800 LDMFD13!,{0-12}:B gageuplp1
 3810 .ng1:DCD&50262501:.ng2:DCD&76745351:.ng3:DCD&53747677:.ng4:DCD&1265051
 3820 .nogagup2
 3830 MOV 0,#1:MVN 1,#11:MOV 2,#&6000:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control"
 3840 .nogagup
 3850 BL clearscreen
 3860 FNldr(0,"nolinesleft",1):LDR1,bonusques:MOVS1,1:BLEQ printnolinesleft
 3870 LDR0,bonusques:MOVS0,0:BEQ ngngng:MOV0,#11:MOV1,#54:MOV2,#70:BL printchar:MOV0,#11:MOV1,#67:MOV2,#70:BL printchar:MOV0,#11:MOV1,#80:MOV2,#70:BL printchar:.ngngng
 3880 LDR0,bonusques:MOVS0,0:BNE ratings:FNadr(0,"level",1):LDR 1,[0]:ADD 1,1,#1:STR 1,[0]:MOV 0,1:MOV 1,#54:MOV 2,#38:BL thouprint
 3890 FNadr(0,"levelfills",1):FNldr(1,"level",1):LDR 1,[0,1,LSL #2]:MOVS 1,1:BEQ nolevelfills:ADD 12,0,1:.levelfilllop:LDMIA 12!,{0-2}:MOVS 0,0:BMI nolevelfills
 3900 STMFD 13!,{0-2,12}:BL printblock:LDMFD 13!,{0-2,12}:STMFD 13!,{0-2,12}:BL printblockextra:BL wooter:LDMFD 13!,{0-2,12}
 3910 MVN 3,#0:.loopdivby12:SUBS 1,1,#12:ADD 3,3,#1:BPL loopdivby12:MOV 1,3:BL dead
 3920 BL gotopausornot
 3930 B levelfilllop
 3940 .nolevelfills
 3950 .ratings
 3960 FNadr(1,"varspeeds",1):FNldr(2,"level",1):LDRB0,[1,2]:LDR2,bonusques:MOVS2,2:ADDNE0,0,#84:FNldr(2,"skillev",1):CMP2,#1:MOVEQ0,0,ASR#1:CMP2,#3:MOVEQ0,0,LSL#1:FNadr(1,"speed",1):STR 0,[1]
 3970 FNldr(2,"level",1):FNadr(1,"maxlevl",1):LDR3,[1]:CMP3,2:STRMI2,[1]
 3980 MOV0,#0:STR0,threednostop
 3990 B gameloop
 4000 .threednostop:DCD0
 4010 .bonusques:DCD 0
 4020 .afterbon:DCD0
 4030 EQUS"        "
 4040 .numabb:EQUS"        "
 4050 ALIGN
 4060 .st8:EQUS"   ":.numac:EQUS"00 lines   ":DCB0:ALIGN
 4070 .st9:EQUS"   to finish":DCB0:ALIGN
 4080 .stA:EQUS"  next level":DCB0:ALIGN
 4090 .bonoospos:LDR0,bonusques:MOVS0,0:MOVNE0,#1:STRNE0,afterbon:BNE nonny:CMP11,#10:BPL nonny:MOV0,#1:STR0,bonusques
 4100 STMFD13!,{11}:MOV0,#6:BL printnolinesleft:LDMFD13!,{11}
 4110 MOV0,#2048:MOV1,#128:MUL 2,1,11:SUB0,0,2:STR0,bonustimer
 4120 B afternonny
 4130 .bonustimer:DCD0
 4140 .printaletter
 4150 STMFD 13!,{14}
 4160 SUB 0,0,#32
 4170 FNadr(3,"chardefs",1)
 4180 ADD 0,3,0,LSL #8
 4190 MOV 3,#356
 4200 LDR 3,[3]
 4210 ADD 3,3,1
 4220 ADD 2,2,2,LSL #2
 4230 ADD 3,3,2,LSL #7
 4240 MOV 1,#16
 4250 TST 4,#256:MOVEQ 2,#81920:MOVNE 2,#0:ANDNE 4,4,#255
 4260 .printletloop
 4270 LDMIA 0!,{5-8}
 4280 MOV 9,3:MOV 10,5:MOV 11,#356:LDR 11,[11]:SUB 11,9,11
 4290 BL ballick
 4300 ADD 9,3,#320*4:MOV 10,6:MOV 11,#356:LDR 11,[11]:SUB 11,9,11
 4310 BL ballick
 4320 ADD 9,3,#320*8:MOV 10,7:MOV 11,#356:LDR 11,[11]:SUB 11,9,11
 4330 BL ballick
 4340 ADD 9,3,#320*12:MOV 10,8:MOV 11,#356:LDR 11,[11]:SUB 11,9,11
 4350 BL ballick
 4360 ADD 3,3,#1:SUBS 1,1,#1:BNE printletloop
 4370 LDMFD 13!,{15}
 4380 ]=0
