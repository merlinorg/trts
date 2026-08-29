   10 REM>TwinTrisH
   20 ONERROREND
   30 amazingeffect=10
   40 rep=2:delay=8
   50 MODE0:OFF
   60 DIMalbert 300000
   70 FORpass=0TO2STEP2
   80 P%=albert
   90 [OPTpass
  100 .recols
  110 FNalfi("Colours")
  120 .shapedata
  130 FNalfi("shapedata")
  140 .spritedata
  150 FNalfi("spritedata")
  160 .deldata
  170 FNalfi("deldata")
  180 .screencopy
  190 FNalfi("gamescdat")
  200 .screendatap1
  210 FNsp(16*25)
  220 .screendatap2
  230 FNsp(16*25)
  240 FNsp(120*12)
  250 .bricksextrayokep1
  260 FNsp(120*288)
  270 FNsp(120*12)
  280 .bricksextrayokep2
  290 FNsp(120*288)
  300 .screendataADR
  310 DCD screendatap1
  320 .scADR:DCDscp1
  330 .bricksextrayokeADR
  340 DCD bricksextrayokep1
  350 FNtestlines
  360 .linefinp1:FNalsp(21)
  370 .linefinp2:FNalsp(21)
  380 .linefinADR:DCD linefinp1
  390 FNmovlp1
  400 FNmovlp2
  410 FNclearscreen
  420 FNdead
  430 FNcheckblock
  440 FNprintrouts
  450 FNtwininit
  460 .zam:STMFD13!,{0-12,14}:LDR9,zamnofs:SUBS9,9,#1<<14:LDMMIFD13!,{0-12,15}^:STR9,zamnofs:CMP9,#200<<14:MOVPL9,#200<<14
  470 SWI 22:MOVNV0,0:MOV7,#&3400000:ADD2,9,#38<<14:ADD3,9,#200<<14:ADD3,3,#94<<14:ADD2,2,#(%10101100)<<24:ADD3,3,#(%10110000)<<24:STMIA7,{2-3}
  480 TEQP15,#0:MOVNV0,0:LDMFD13!,{0-12,15}^
  490 .zamnofs:DCD 0
  500 FNgamep1
  510 FNgamep2
  520 .offsetp1
  530 DCD 4-36-48*320+8*320
  540 .offsetp2
  550 DCD 196-36-48*320+8*320
  560 .xp1:DCD0:.xp2:DCD0
  570 .yp1:DCD0:.yp2:DCD0
  580 .psp1:DCD0:.psp2:DCD0
  590 .brickp1:DCD0:.brickp2:DCD0
  600 .newbrickp1:DCD0:.newbrickp2:DCD0
  610 .oxp1:DCD0:.oxp2:DCD0
  620 .oyp1:DCD0:.oyp2:DCD0
  630 .opp1:DCD0:.opp2:DCD0
  640 .scp1:DCD0:.scp2:DCD0
  650 .speedp1:DCD 0:.speedp2:DCD 0
  660 .timerp1:DCD0:.timerp2:DCD0
  670 .timelp1:DCD0:.timelp2:DCD0
  680 .timepsp1:DCD0:.timepsp2:DCD0
  690 .leftkeyp1:DCD-70:.rightkeyp1:DCD-87:.rotkeyp1:DCD-71:.dropkeyp1:DCD-99
  700 .leftkeyp2:DCD-123:.rightkeyp2:DCD-27:.rotkeyp2:DCD-124:.dropkeyp2:DCD-107
  710 .soun2ob:DCD0
  720 .routlrp1:DCD0
  730 .routlrp2:DCD0
  740 .routdnp1:DCD0
  750 .routdnp2:DCD0
  760 .printp1ques:DCD0
  770 .printp2ques:DCD0
  780 .deadp1:DCD0
  790 .deadp2:DCD0
  800 .twintris
  810 STMFD13!,{0-12,14}
  820 BL twininit
  830 .twintrislp
  840 LDR0,deadp1:MOVS0,0:BLEQ movp1
  850 LDR0,deadp2:MOVS0,0:BLEQ movp2
  860 MOV0,#19:SWI "OS_Byte"
  870 BL zam
  880 LDR0,deadp1:MOVS0,0:BLEQ prp1
  890 LDR0,deadp2:MOVS0,0:BLEQ prp2
  900 LDR0,deadp1:MOVS0,0:BLEQ movp12
  910 LDR0,deadp2:MOVS0,0:BLEQ movp22
  920 SWI "OS_ReadEscapeState"
  930 BCC twintrislp
  940 LDMFD13!,{0-12,15}^
  950 .movp1:STMFD13!,{14}
  960 LDR15,routlrp1
  970 .bakfrommovlrp1
  980 LDMFD13!,{15}^
  990 .movp2:STMFD13!,{14}:LDR15,routlrp2:.bakfrommovlrp2:LDMFD13!,{15}^
 1000 .prp1:STMFD13!,{14}
 1010 LDR0,printp1ques:MOVS0,0:BNE printstuffp1
 1020 .bakfromprintp1:LDMFD13!,{15}^
 1030 .prp2:STMFD13!,{14}:LDR0,printp2ques:MOVS0,0:BNE printstuffp2:.bakfromprintp2:LDMFD13!,{15}^
 1040 .movp12:STMFD13!,{14}
 1050 LDR15,routdnp1
 1060 .bakfrommovdnp1
 1070 LDMFD13!,{15}^
 1080 .movp22:STMFD13!,{14}:LDR15,routdnp2:.bakfrommovdnp2:LDMFD13!,{15}^
 1090 ]NEXT
 1100 *RMENSURE Thunk 1 RMLOAD Thunk
 1110 MODE13:OFF
 1120 CALLtwintris
 1130 END
 1140 DEFFNclearscreen:[OPTpass
 1150 .clearscreen
 1160 FNldr(0,"screendataADR",1)
 1170 MOV 1,#25
 1180 .yloopclr
 1190 MOV 2,#15
 1200 .xloopclr
 1210 CMP 2,#13
 1220 MOVPL 3,#133
 1230 MOVMI 3,#0
 1240 CMP 2,#3
 1250 MOVMI 3,#133
 1260 CMP 1,#2
 1270 MOVMI 3,#133
 1280 STRB 3,[0],#1
 1290 SUBS 2,2,#1
 1300 BPL xloopclr
 1310 SUBS 1,1,#1
 1320 BNE yloopclr
 1330 FNldr(0,"bricksextrayokeADR",1)
 1340 SUB 0,0,#120*12
 1350 MOV 1,#300*120/10/4
 1360 MOV 2,#0:MOV 3,#0:MOV 4,#0:MOV 5,#0:MOV 6,#0:MOV 7,#0:MOV 8,#0:MOV 9,#0:MOV 10,#0:MOV 11,#0
 1370 .wipesexyoke
 1380 STMIA 0!,{2-11}
 1390 SUBS 1,1,#1
 1400 BNE wipesexyoke
 1410 MOVS 15,14
 1420 ]=0
 1430 DEFFNdead:[OPTpass
 1440 .dead
 1450 RSB 4,2,#300
 1460 FNldr(5,"scADR",1)
 1470 LDR 3,[5]
 1480 ADD 3,3,4,LSR #4
 1490 STR 3,[5]
 1500 FNadr(3,"shapedata",1)
 1510 ADD 3,3,0,LSL #4
 1520 MVN 4,#0
 1530 .loopdiv2
 1540 SUBS 2,2,#12
 1550 ADD 4,4,#1
 1560 BPL loopdiv2
 1570 ADD 1,1,4,LSL #4
 1580 FNldr(4,"screendataADR",1)
 1590 ADD 1,1,4
 1600 MOV 2,#4
 1610 .yloopchk2
 1620 MOV 4,#4
 1630 MOV 5,1
 1640 .xloopchk2
 1650 LDRB 6,[5]
 1660 LDRB 7,[3],#1
 1670 ORR 6,6,7
 1680 STRB 6,[5],#1
 1690 SUBS 4,4,#1
 1700 BNE xloopchk2
 1710 ADD 1,1,#16
 1720 SUBS 2,2,#1
 1730 BNE yloopchk2
 1740 MOVS 15,14
 1750 ]=0
 1760 DEFFNcheckblock:[OPTpass
 1770 .checkblock
 1780 FNadr(3,"shapedata",1)
 1790 ADD 3,3,0,LSL #4
 1800 MVN 4,#0
 1810 .loopdiv
 1820 SUBS 2,2,#12
 1830 ADD 4,4,#1
 1840 BPL loopdiv
 1850 ADDS 2,2,#11
 1860 ADD 1,1,4,LSL #4
 1870 FNldr(4,"screendataADR",1)
 1880 ADD 1,1,4
 1890 ADDPL 9,1,#16
 1900 MOVMI 9,#0
 1910 MOV 8,#0
 1920 .repeat
 1930 MOV 2,#4
 1940 .yloopchk
 1950 MOV 4,#4
 1960 MOV 5,1
 1970 .xloopchk
 1980 LDRB 6,[5],#1
 1990 LDRB 7,[3],#1
 2000 :AND 6,6,7
 2010 ORR 8,8,6
 2020 SUBS 4,4,#1
 2030 BNE xloopchk
 2040 ADD 1,1,#16
 2050 SUBS 2,2,#1
 2060 BNE yloopchk
 2070 MOVS 9,9
 2080 MOVNE 1,9
 2090 SUBNE 3,3,#16
 2100 MOVNE 9,#0
 2110 BNE repeat
 2120 MOV 0,8
 2130 MOVS 15,14
 2140 ]=0
 2150 DEFFNprintrouts:[OPTpass
 2160 .printblock
 2170 FNadr(3,"spritedata",1)
 2180 LDR 4,[3,0,LSL #2]
 2190 ADD 3,3,4
 2200 MOV 4,#356
 2210 LDR 4,[4]
 2220 LDR 5,offset
 2230 ADD 4,4,5
 2240 ADD 4,4,1
 2250 SUB 10,2,#48
 2260 ADD 2,2,2,LSL #2
 2270 ADD 4,4,2,LSL #6
 2280 .inheretoprintnext
 2290 MOV 5,#0
 2300 .yloop
 2310 LDRB 6,[3],#1
 2320 LDRB 7,[3],#3
 2330 MOVS 7,7
 2340 BEQ noo
 2350 ADDS 9,5,10
 2360 ADDMI 3,3,7
 2370 BMI noo
 2380 ADD 8,4,6
 2390 .xloop
 2400 LDMIA 3!,{6,11,12}
 2410 STMIA 8!,{6,11,12}
 2420 SUBS 7,7,#12
 2430 BNE xloop
 2440 .noo
 2450 ADD 4,4,#320
 2460 ADD 5,5,#1
 2470 CMP 5,#48
 2480 BNE yloop
 2490 MOVS 15,14
 2500 .printblockextra
 2510 FNadr(3,"spritedata",1)
 2520 LDR 4,[3,0,LSL #2]
 2530 ADD 3,3,4
 2540 FNldr(4,"bricksextrayokeADR",1)
 2550 SUB 4,4,#36
 2560 MOV 5,#120
 2570 MLA 2,5,2,1
 2580 ADD 4,4,2
 2590 MOV 5,#0
 2600 .yloopxt
 2610 LDRB 6,[3],#1
 2620 LDRB 7,[3],#3
 2630 MOVS 7,7
 2640 BEQ nooxt
 2650 ADD 8,4,6
 2660 .xloopxt
 2670 LDMIA 3!,{6,11,12}
 2680 STMIA 8!,{6,11,12}
 2690 SUBS 7,7,#12
 2700 BNE xloopxt
 2710 .nooxt
 2720 ADD 4,4,#120
 2730 ADD 5,5,#1
 2740 CMP 5,#48
 2750 BNE yloopxt
 2760 MOVS 15,14
 2770 .delblockextra:FNadr(3,"spritedata",1):LDR 4,[3,0,LSL #2] :ADD 3,3,4
 2780 FNldr(4,"bricksextrayokeADR",1):SUB 4,4,#36:MOV 5,#120:MLA 2,5,2,1:ADD 4,4,2:MOV 5,#0:.yloopxtd:LDRB 6,[3],#1:LDRB 7,[3],#3:MOVS 7,7:BEQ nooxtd
 2790 ADD 8,4,6:MOV6,#0:MOV11,#0
 2800 MOV12,#0:.xloopxtd:STMIA 8!,{6,11,12}:ADD3,3,#12:SUBS 7,7,#12:BNE xloopxtd:.nooxtd:ADD 4,4,#120:ADD 5,5,#1:CMP 5,#48:BNE yloopxtd:MOVS 15,14
 2810 .del3
 2820 STMFD 13!,{14}
 2830 FNadr(5,"shapedata",1)
 2840 ADD 6,5,0,LSL #4
 2850 FNadr(8,"temn",0)
 2860 MOV 9,#0
 2870 MOV 11,#0
 2880 STMIA 8!,{9,11}
 2890 STMIA 8!,{9,11}
 2900 STMIA 8!,{9,11}
 2910 SUB 8,8,#24-1
 2920 MOV 11,#4
 2930 .hooperdooper
 2940 LDR 7,[6],#4
 2950 STRB 7,[8],#1
 2960 MOV 7,7,LSR #8
 2970 STRB 7,[8],#1
 2980 MOV 7,7,LSR #8
 2990 STRB 7,[8],#1
 3000 MOV 7,7,LSR #8
 3010 STRB 7,[8],#3
 3020 SUBS 11,11,#1
 3030 BNE hooperdooper
 3040 FNadr(8,"temn",0)
 3050 ADD 8,8,#1
 3060 CMP 1,3
 3070 SUBGT 8,8,#1
 3080 ADDLT 8,8,#1
 3090 ADD 6,5,4,LSL #4
 3100 MOV 11,#4
 3110 MOV 12,#0
 3120 .hooperdooper2
 3130 LDR 7,[6],#4
 3140 TST 7,#255
 3150 STRNEB 12,[8]
 3160 TST 7,#255<<8
 3170 STRNEB 12,[8,#1]
 3180 TST 7,#255<<16
 3190 STRNEB 12,[8,#2]
 3200 TST 7,#255<<24
 3210 STRNEB 12,[8,#3]
 3220 ADD 8,8,#6
 3230 SUBS 11,11,#1
 3240 BNE hooperdooper2
 3250 FNadr(8,"temn",0)
 3260 MOV 0,#31
 3270 MOV 7,1
 3280 MOV 2,2,LSR #4
 3290 ADD 8,8,#1
 3300 MOV 9,#4
 3310 .fkjsd
 3320 MOV 10,#4
 3330 MOV 1,7
 3340 .poldsa
 3350 LDRB 12,[8],#1
 3360 MOVS 12,12
 3370 STMFD 13!,{0-10}
 3380 ADD 1,1,1,LSL #1:MOV 1,1,LSL #2
 3390 BLNE delblock
 3400 LDMFD 13!,{0-10}
 3410 ADD 1,1,#1
 3420 SUBS 10,10,#1
 3430 BNE poldsa
 3440 ADD 8,8,#2
 3450 ADD 2,2,#12
 3460 SUBS 9,9,#1
 3470 BNE fkjsd
 3480 LDMFD 13!,{15}
 3490 .temn
 3500 DCD0:DCD0:DCD0:DCD0:DCD0:DCD0
 3510 .delblock2
 3520 FNldr(11,"bricksextrayokeADR",1):SUB 11,11,#36:MOV 5,#120:MLA 3,5,2,1:ADD 11,11,3
 3530 FNadr(3,"deldata",1)
 3540 LDR 4,[3,0,LSL #2]
 3550 ADD 3,3,4
 3560 MOV 4,#356
 3570 LDR 4,[4]
 3580 LDR 5,offset
 3590 ADD 4,4,5
 3600 ADD 4,4,1
 3610 SUB 10,2,#48
 3620 ADD 2,2,2,LSL #2
 3630 ADD 4,4,2,LSL #6
 3640 STMFD 13!,{14}
 3650 FNadr(14,"screencopy",1)
 3660 MOV 5,#356:LDR 5,[5]
 3670 SUB 14,14,5
 3680 ADD 14,14,4
 3690 MOV 5,#0
 3700 MOV 1,11
 3710 .yloopdle2
 3720 LDRB 6,[3],#1
 3730 LDRB 7,[3],#3
 3740 MOVS 7,7
 3750 BEQ noodle2
 3760 ADDS 9,5,10
 3770 ADD 3,3,7
 3780 BMI noodle2
 3790 ADD 8,4,6
 3800 ADD 0,14,6
 3810 ADD 2,1,6
 3820 .xloopdle2
 3830 LDMIA 2!,{6,11,12}:ORR 6,6,11:ORRS 6,6,12
 3840 LDMEQIA 0,{6,11,12}
 3850 STMEQIA 8,{6,11,12}
 3860 ADD 0,0,#12:ADD 8,8,#12
 3870 SUBS 7,7,#12
 3880 BNE xloopdle2
 3890 .noodle2
 3900 ADD 1,1,#120
 3910 ADD 4,4,#320
 3920 ADD 14,14,#320
 3930 ADD 5,5,#1
 3940 CMP 5,#48
 3950 BNE yloopdle2
 3960 LDMFD 13!,{15}
 3970 .delblock
 3980 FNadr(3,"spritedata",1)
 3990 LDR 4,[3,0,LSL #2]
 4000 ADD 3,3,4
 4010 MOV 4,#356
 4020 LDR 4,[4]
 4030 LDR 5,offset
 4040 ADD 4,4,5
 4050 ADD 4,4,1
 4060 SUB 10,2,#48
 4070 ADD 2,2,2,LSL #2
 4080 ADD 4,4,2,LSL #6
 4090 .inheretodeletenext
 4100 STMFD 13!,{14}
 4110 FNadr(14,"screencopy",1)
 4120 MOV 5,#356:LDR 5,[5]
 4130 SUB 14,14,5
 4140 ADD 14,14,4
 4150 MOV 5,#0
 4160 .yloopdle
 4170 LDRB 6,[3],#1
 4180 LDRB 7,[3],#3
 4190 MOVS 7,7
 4200 BEQ noodle
 4210 ADDS 9,5,10
 4220 ADD 3,3,7
 4230 BMI noodle
 4240 ADD 8,4,6
 4250 ADD 0,14,6
 4260 .xloopdle
 4270 LDMIA 0!,{6,11,12}
 4280 STMIA 8!,{6,11,12}
 4290 SUBS 7,7,#12
 4300 BNE xloopdle
 4310 .noodle
 4320 ADD 4,4,#320
 4330 ADD 14,14,#320
 4340 ADD 5,5,#1
 4350 CMP 5,#48
 4360 BNE yloopdle
 4370 LDMFD 13!,{15}
 4380 .offset
 4390 DCD 4-36-48*320+8*320
 4400 ]=0
 4410 DEFFNtwininit:[OPTpass
 4420 .mynamestrang:EQUS"Thunk":DCB0:ALIGN
 4430 .twininit
 4440 MOV0,#0:FNadr(1,"deadp1",1):STR0,[1]
 4450 FNadr(1,"deadp2",1):STR0,[1]
 4460 STMFD 13!,{14}
 4470 MOV 0,#1
 4480 ADR 1,mynamestrang
 4490 SWI "Sound_AttachNamedVoice"
 4500 SWI 256+22:SWI 256+13:SWI "OS_RemoveCursors"
 4510 MOV 0,#356:LDR 0,[0]:FNadr(1,"screencopy",1):MOV 2,#81920/40:.ziple:LDMIA 1!,{3-12}:STMIA 0!,{3-12}:SUBS 2,2,#1:BNE ziple
 4520 MOV 0,#0:STR 0,scp1:STR 0,scp2:STR 0,speedp1:STR 0,speedp2
 4530 FNadr(0,"screendatap1",1):FNadr(1,"screendataADR",1):STR0,[1]
 4540 FNadr(0,"bricksextrayokep1",1):FNadr(1,"bricksextrayokeADR",1):STR0,[1]
 4550 BL clearscreen
 4560 FNadr(0,"screendatap2",1):FNadr(1,"screendataADR",1):STR0,[1]
 4570 FNadr(0,"bricksextrayokep2",1):FNadr(1,"bricksextrayokeADR",1):STR0,[1]
 4580 BL clearscreen
 4590 FNadr(0,"gameloopp1",0):STR0,routlrp1
 4600 FNadr(0,"gameloopp2",1):STR0,routlrp2
 4610 LDMFD 13!,{15}
 4620 ]=0
 4630 DEFFNgamep1:[OPTpass
 4640 .gameloopp1
 4650 FNsetupp1
 4660 LDR 0,newbrickp1
 4670 STR 0,brickp1
 4680 .gink:BL random:AND 0,0,#7:CMP 0,#7:BEQ gink:STR 0,newbrickp1
 4690 MOV 0,#12*16
 4700 STR 0,oyp1
 4710 STR 0,yp1
 4720 MOV 0,#0
 4730 STR 0,opp1
 4740 STR 0,psp1
 4750 MOV 0,#6
 4760 STR 0,oxp1
 4770 STR 0,xp1
 4780 LDR 0,psp1:LDR 3,brickp1:ADD 0,0,3,LSL #2:LDR 1,xp1:LDR 2,yp1:MOV 2,2,LSR #4:BL checkblock:MOVS 0,0:BNE donngonp1
 4790 ADR0,inloopp1:STR0,routlrp1
 4800 FNadr(0,"movdownp1",0):STR0,routdnp1
 4810 MOV0,#1:STR0,printp1ques
 4820 .inloopp1
 4830 FNsetupp1
 4840 MOV 0,#129
 4850 MOV 2,#255
 4860 LDR 1,rotkeyp1
 4870 SWI "OS_Byte"
 4880 :AND 1,1,2
 4890 CMP 1,#255
 4900 BNE notrotate
 4910 LDR 0,psp1
 4920 LDR 1,xp1
 4930 LDR 2,yp1
 4940 MOV 2,2,LSR #4
 4950 ADD 0,0,#1
 4960 :AND 0,0,#3
 4970 LDR 3,brickp1
 4980 ADD 0,0,3,LSL #2
 4990 BL checkblock
 5000 MOVS 0,0
 5010 BNE notrotate
 5020 LDR 2,psp1
 5030 ADD2,2,#1
 5040 :AND 2,2,#3
 5050 LDR 0,timepsp1
 5060 MOVS 0,0
 5070 STREQ 2,psp1
 5080 MOV 0,#25
 5090 STR 0,timepsp1
 5100 B donerotatin
 5110 .notrotate
 5120 MOV 0,#0
 5130 STR 0,timepsp1
 5140 .donerotatin
 5150 MOV 0,#129
 5160 MOV 2,#255
 5170 LDR 1,rightkeyp1
 5180 SWI "OS_Byte"
 5190 :AND 3,1,2
 5200 MOV 2,#255
 5210 LDR 1,leftkeyp1
 5220 SWI "OS_Byte"
 5230 :AND 1,1,2
 5240 :AND 1,1,3
 5250 CMP 1,#255
 5260 BEQ doneleftin
 5270 LDR 0,timerp1
 5280 SUBS 0,0,#1
 5290 STR 0,timerp1
 5300 MOV 0,#129
 5310 MOV 2,#255
 5320 LDR 1,rightkeyp1
 5330 SWI "OS_Byte"
 5340 :AND 1,1,2
 5350 CMP 1,#255
 5360 BNE notright
 5370 LDR 0,psp1
 5380 LDR 1,xp1
 5390 LDR 2,yp1
 5400 MOV 2,2,LSR #4
 5410 ADD 1,1,#1
 5420 LDR 3,brickp1
 5430 ADD 0,0,3,LSL #2
 5440 BL checkblock
 5450 MOVS 0,0
 5460 BNE notright
 5470 LDR 2,xp1
 5480 ADD 2,2,#1
 5490 LDR 0,timerp1
 5500 MOVS 0,0
 5510 STRLE 2,xp1
 5520 MOVMI 0,#delay
 5530 MOVEQ 0,#rep
 5540 STRLE 0,timerp1
 5550 B donerightin
 5560 .notright
 5570 MOV 0,#0
 5580 STR 0,timerp1
 5590 .donerightin
 5600 LDR 0,timelp1
 5610 SUBS 0,0,#1
 5620 STR 0,timelp1
 5630 MOV 0,#129
 5640 MOV 2,#255
 5650 LDR 1,leftkeyp1
 5660 SWI "OS_Byte"
 5670 :AND 1,1,2
 5680 CMP 1,#255
 5690 BNE notleft
 5700 LDR 0,psp1
 5710 LDR 1,xp1
 5720 LDR 2,yp1
 5730 MOV 2,2,LSR #4
 5740 SUB 1,1,#1
 5750 LDR 3,brickp1
 5760 ADD 0,0,3,LSL #2
 5770 BL checkblock
 5780 MOVS 0,0
 5790 BNE notleft
 5800 LDR 2,xp1
 5810 SUB 2,2,#1
 5820 LDR 0,timelp1
 5830 MOVS 0,0
 5840 STRLE 2,xp1
 5850 MOVMI 0,#delay
 5860 MOVEQ 0,#rep
 5870 STRLE 0,timelp1
 5880 B doneleftin
 5890 .notleft
 5900 MOV 0,#0
 5910 STR 0,timelp1
 5920 .doneleftin
 5930 B bakfrommovlrp1
 5940 .printstuffp1
 5950 FNsetupp1
 5960 LDR 10,yp1:MOV 10,10,LSR #4:LDR 11,oyp1:MOV 11,11,LSR #4:SUBS 10,10,11:BEQ nofandowy:.gingawoogy:STMFD 13!,{10}
 5970 LDR 0,psp1
 5980 LDR 3,brickp1
 5990 ADD 0,0,3,LSL #2
 6000 LDR 1,xp1
 6010 ADD 1,1,1,LSL #1:MOV 1,1,LSL #2
 6020 LDR 2,yp1
 6030 MOV 2,2,LSR #4
 6040 SUB 2,2,10
 6050 BL delblock2
 6060 LDMFD 13!,{10}:SUBS 10,10,#1:BNE gingawoogy
 6070 .nofandowy
 6080 LDR 0,opp1:LDR 1,oxp1:LDR 2,oyp1:LDR 3,xp1:LDR 4,psp1:LDR 5,brickp1:ADD 0,0,5,LSL #2:ADD 4,4,5,LSL #2:BL del3
 6090 LDR 0,psp1
 6100 LDR 3,brickp1
 6110 ADD 0,0,3,LSL #2
 6120 LDR 1,xp1
 6130 ADD 1,1,1,LSL #1:MOV 1,1,LSL #2
 6140 LDR 2,yp1
 6150 MOV 2,2,LSR #4
 6160 BL printblock
 6170 B bakfromprintp1
 6180 .movdownp1
 6190 FNsetupp1
 6200 LDR 0,xp1
 6210 STR 0,oxp1
 6220 LDR 0,yp1
 6230 STR 0,oyp1
 6240 LDR 0,psp1
 6250 STR 0,opp1
 6260 LDR 0,yp1
 6270 ADD 0,0,#8
 6280 STR 0,yp1
 6290 LDR 0,psp1
 6300 LDR 3,brickp1
 6310 ADD 0,0,3,LSL #2
 6320 LDR 1,xp1
 6330 LDR 2,yp1
 6340 LDR 3,speedp1
 6350 :AND 3,3,#15
 6360 ADD 2,2,3
 6370 MOV 2,2,LSR #4
 6380 BL checkblock
 6390 MOVS 0,0
 6400 BNE nomore
 6410 LDR 12,speedp1
 6420 LDR 2,yp1
 6430 :AND 3,12,#15
 6440 ADD 2,2,3
 6450 STR 2,yp1
 6460 MOVS 12,12,LSR #4
 6470 BEQ nomore
 6480 .loopspeed
 6490 LDR 0,psp1
 6500 LDR 3,brickp1
 6510 ADD 0,0,3,LSL #2
 6520 LDR 1,xp1
 6530 LDR 2,yp1
 6540 ADD 2,2,#16
 6550 MOV 2,2,LSR #4
 6560 BL checkblock
 6570 MOVS 0,0
 6580 BNE nomore
 6590 LDR 2,yp1
 6600 ADD 2,2,#16
 6610 STR 2,yp1
 6620 SUBS 12,12,#1
 6630 BNE loopspeed
 6640 .nomore
 6650 MOV 0,#129
 6660 FNldr(1,"dropkeyp1",0)
 6670 MOV 2,#255
 6680 SWI "OS_Byte"
 6690 :AND 1,1,2
 6700 CMP 1,#255
 6710 BNE notdrop
 6720 LDR 0,scp1
 6730 ADD 0,0,#1
 6740 STR 0,scp1
 6750 MOV 12,#8
 6760 .droploop
 6770 LDR 0,psp1
 6780 LDR 3,brickp1
 6790 ADD 0,0,3,LSL #2
 6800 LDR 1,xp1
 6810 LDR 2,yp1
 6820 ADD 2,2,#16
 6830 MOV 2,2,LSR #4
 6840 BL checkblock
 6850 MOVS 0,0
 6860 BNE notdrop
 6870 LDR 2,yp1
 6880 ADD 2,2,#16
 6890 STR 2,yp1
 6900 SUBS 12,12,#1
 6910 BNE droploop
 6920 .notdrop
 6930 LDR0,lasmp1:SUB0,0,#1:STR0,lasmp1
 6940 LDR 0,psp1
 6950 LDR 3,brickp1
 6960 ADD 0,0,3,LSL #2
 6970 LDR 1,xp1
 6980 LDR 2,yp1
 6990 MOV 2,2,LSR #4
 7000 BL checkblock
 7010 MOVS 0,0
 7020 BEQ bakfrommovdnp1
 7030 LDR0,lasmp1:MOVS0,0:MOVMI0,#4:STRMI0,lasmp1:MOVMI0,#0:STRMI0,lassop1
 7040 MOV 0,#1:MVN 1,#11:MOV 2,#&4B00:MOV 3,#254:FNldr(4,"soun2ob",0):MOVS 4,4:LDR4,lassop1:MOVEQS4,4:BNE inigleyu:SWI "Sound_Control":.inigleyu:MOV0,#1:STR0,lassop1
 7050 LDR0,lasminmop1:SUBS0,0,#1:STR0,lasminmop1:LDRPL0,yp1:SUBPL0,0,#16:STRPL0,yp1:BPL bakfrommovdnp1:MOV0,#2:STR0,lasminmop1
 7060 MOV0,#0:STR0,lassop1
 7070 MOV0,#0:STR0,printp1ques
 7080 ADR0,deadlp1:STR0,routlrp1
 7090 B bakfrommovdnp1
 7100 .deadlp1
 7110 FNsetupp1
 7120 LDR 0,psp1
 7130 LDR 3,brickp1
 7140 ADD 0,0,3,LSL #2
 7150 LDR 1,xp1
 7160 LDR 2,yp1
 7170 SUB 2,2,#16
 7180 MOV 2,2,LSR #4
 7190 RSB 4,2,#300:FNldr(5,"scADR",1):LDR 3,[5]:ADD 3,3,4,LSR #4:ADD3,3,#1:STR3,[5]
 7200 BL dead
 7210 LDR 0,psp1:LDR 3,brickp1:ADD 0,0,3,LSL #2:LDR 1,xp1:ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:LDR 2,yp1:MOV 2,2,LSR #4:SUB 2,2,#1:BL printblockextra
 7220 BL testlines:FNldr(0,"linefinADR",1):LDRB0,[0]:MOVS0,0:BEQ noextraline
 7230 B movelinp1
 7240 .noextraline
 7250 .returnfrommovelines
 7260 FNadr(0,"gameloopp1",1):STR0,routlrp1
 7270 B bakfrommovdnp1
 7280 .random:LDRB 1,OSET:ADR 2,BUFFER:LDR 0,[1,2]:ADD 1,1,#1:AND 1,1,#7:LDR 3,[1,2]:ADD 0,0,3:STR 0,[1,2]:STRB 1,OSET:MOV 15,14:.OSET:DCD 0:.BUFFER:DCD TIME:DCD 1
 7290 .lassop1:DCD0:.lasmp1:DCD4:.lasminmop1:DCD2
 7300 .donngonp1:MOV0,#1:STR0,deadp1
 7310 B bakfrommovlrp1
 7320 .movelinp1
 7330 MOV0,#0:STR0,printp1ques
 7340 ADR0,dummy:STR0,routlrp1
 7350 ADR0,dropfaner:STR0,routdnp1
 7360 B bakfrommovlrp1
 7370 .dummy
 7380 B bakfrommovlrp1
 7390 .dropfaner
 7400 FNadr(0,"movelines",1):STR0,routdnp1
 7410 B bakfrommovdnp1
 7420 ]=0
 7430 DEFFNtestlines:[OPTpass
 7440 .testlines
 7450 MOV 0,#1
 7460 FNldr(1,"screendataADR",1)
 7470 ADD 1,1,#16*4
 7480 FNldr(6,"linefinADR",0)
 7490 .loopline
 7500 LDMIA 1!,{2-5}
 7510 TST 2,#255<<24
 7520 ]FORA%=3TO4:FORB%=0TO24STEP8:[OPTpass
 7530 TSTNE A%,#255<<B%
 7540 ]NEXT,:[OPTpass
 7550 TSTNE 5,#255
 7560 STRNEB 0,[6],#1
 7570 ADD 0,0,#1
 7580 CMP 0,#21
 7590 BNE loopline
 7600 MOV 0,#0
 7610 STRB 0,[6],#1
 7620 MOVS 15,14
 7630 ]=0
 7640 DEFFNmovlp1:[OPTpass
 7650 .removeline1
 7660 FNadr(11,"recols",1)
 7670 MOV 3,#12
 7680 ADD 5,10,#320
 7690 .regloop1
 7700 MOV 6,#120
 7710 .regloop2
 7720 LDRB 0,[5]
 7730 LDRB 0,[11,0]
 7740 STRB 0,[5],#1
 7750 SUBS 6,6,#1
 7760 BNE regloop2
 7770 ADR0,ws2:STMIA0,{1-12}
 7780 ADR0,bizlwizl:FNadr(1,"routdnp1",1):STR0,[1]
 7790 B bakfrommovdnp1
 7800 .ws2:FNsp(12*4)
 7810 .bizlwizl
 7820 FNsetupp1
 7830 ADR0,ws2:LDMIA0,{1-12}
 7840 ADD 5,5,#320-120
 7850 SUBS 3,3,#1
 7860 BNE regloop1
 7870 B backin
 7880 .ws1:FNsp(4)
 7890 .movelines
 7900 FNsetupp1
 7910 LDR 0,linefinADR
 7920 MOV 8,#356
 7930 LDR 8,[8]
 7940 ADD 8,8,#4
 7950 ADD 8,8,#320*8
 7960 .looper
 7970 LDRB 1,[0],#1
 7980 SUBS 7,1,#1
 7990 BMI newin
 8000 ADD 7,7,7,LSL #1:MOV 9,7,LSL #2:ADD 7,7,7,LSL #2
 8010 ADD 7,8,7,LSL #8:SUB 10,7,#320
 8020 STR0,ws1
 8030 B removeline1
 8040 .backin
 8050 LDR0,ws1
 8060 B looper
 8070 .newin
 8080 FNldr(0,"linefinADR",1)
 8090 MOV 8,#356
 8100 LDR 8,[8]
 8110 ADD 8,8,#4
 8120 ADD 8,8,#320*8
 8130 .looper2
 8140 FNadr(9,"speedp2",1):LDR1,[9]:ADD1,1,#1:STR1,[9]
 8150 LDRB 1,[0],#1
 8160 SUBS 7,1,#1
 8170 BMI returnfrommovelines
 8180 ADR9,ws4:STMIA9,{0-7}
 8190 ADD 7,7,7,LSL #1:MOV 9,7,LSL #2:ADD 7,7,7,LSL #2
 8200 ADD 7,8,7,LSL #8:SUB 10,7,#320
 8210 FNadr(5,"removelinesp1",1)
 8220 STMFD 13!,{0-2}
 8230 BL random
 8240 :AND 7,0,#7:RSB 7,7,#20
 8250 LDMFD 13!,{0-2}
 8260 LDR 15,[5,7,LSL #2]
 8270 MOV 0,0
 8280 .ws4:FNsp(32)
 8290 .backfromremove
 8300 ADR0,ws3:STMIA0,{1-12,14}:ADR0,kilpoie:FNadr(1,"routdnp1",1):STR0,[1]:B bakfrommovdnp1:.ws3:FNsp(13*4):.kilpoie:FNsetupp1:ADR0,ws3:LDMIA0,{1-12,14}
 8310 ADR0,ws4:LDMIA0,{0-7}
 8320 ADR2,ws5:STMIA2,{0-1,3-12,14}
 8330 FNldr(2,"bricksextrayokeADR",1)
 8340 FNadr(3,"screencopy",1)
 8350 MOV 4,#356:LDR 4,[4]
 8360 ADD 3,3,#320*8
 8370 ADD 4,4,#320*8
 8380 ADD 3,3,#4
 8390 ADD 4,4,#4
 8400 ADD 2,2,#48*120
 8410 MOV 8,#120*12:MLA 7,1,8,2:STR7,ws3:MOV 8,#120*12/4/4:MOV 9,#0:MOV 10,#0:MOV 11,#0:MOV 12,#0:.fairdinkum:STMDB 7!,{9-12}:SUBS 8,8,#1:BNE fairdinkum
 8420 MOV 2,7
 8430 ADD 0,1,1,LSL #1:MOVS 0,0,LSL #2:BEQ dundonin:ADD 0,0,0,LSL #2:ADD 3,3,0,LSL #6:ADD 4,4,0,LSL #6
 8440 SUB 1,1,#1
 8450 .goner:STR1,ws1
 8460 SUB 3,3,#320*24:SUB 4,4,#320*24:MOV 14,#3:MOVS 1,1:ADDEQ 3,3,#12*320*2:ADDEQ 4,4,#12*320*2:BEQ gloobydoobypud:.goop:SUB 2,2,#120*12:MOV 0,3:MOV 1,4
 8470 MOV 5,#120*12/4/6:MOV 12,#0:.gnu:LDMIA 2!,{6-11}:ORR 12,12,6:ORR 12,12,7:ORR 12,12,8:ORR 12,12,9:ORR 12,12,10:ORR 12,12,11:SUBS 5,5,#1:BNE gnu:MOVS 12,12:SUBNE 2,2,#12*120
 8480 ADDEQ 3,3,#12*320:ADDEQ 4,4,#12*320:BEQ gloobydoobypud
 8490 MOV 5,#120/4/6:.fingle:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle
 8500 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#120/4/6:.fingle2:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle2
 8510 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#120/4/6:.fingle3:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle3
 8520 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#120/4/6:.fingle4:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle4
 8530 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#12:.zooble
 8540 MOV 6,#120/4/3:.zobbie:LDMIA 2!,{7-9}:ORR 10,7,8:ORRS 10,10,9:LDMEQIA 0,{7-9}:ADD 0,0,#12:STMIA 1!,{7-9}:SUBS 6,6,#1:BNE zobbie
 8550 ADD 0,0,#320-120:ADD 1,1,#320-120:SUBS 5,5,#1:BNE zooble
 8560 ADR0,ws6:STMIA0,{1-12,14}:ADR0,kilpoijoy:FNadr(1,"routdnp1",1):STR0,[1]:B bakfrommovdnp1:.ws6:FNsp(13*4):.ws5:FNsp(14*4):.kilpoijoy:FNsetupp1:ADR0,ws6:LDMIA0,{1-12,14}
 8570 ADD 3,3,#320*4:ADD 4,4,#320*4:SUBS 14,14,#1:BNE goop
 8580 SUB 2,2,#120*12
 8590 STMFD 13!,{0-5}:MOV 0,#1:MVN 1,#11:MOV 2,#&5100:ADD 2,2,#&3F:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control"
 8600 FNadr(0,"zamnofs",1):LDR1,[0]:ADD1,1,#amazingeffect<<14:STR1,[0]
 8610 LDMFD 13!,{0-5}
 8620 .gloobydoobypud
 8630 LDR1,ws1:SUBS 1,1,#1:BGT goner
 8640 SUB 3,3,#320*12:SUB 4,4,#320*12:SUB 2,2,#120*12:MOV 0,3:MOV 1,4:MOV 5,#12:.zooble2
 8650 MOV 6,#120/4/3:.zobbie2:LDMIA 2!,{7-9}:ORR 10,7,8:ORRS 10,10,9:LDMEQIA 0,{7-9}:ADD 0,0,#12:STMIA 1!,{7-9}:SUBS 6,6,#1:BNE zobbie2
 8660 ADD 0,0,#320-120:ADD 1,1,#320-120:SUBS 5,5,#1:BNE zooble2
 8670 .dundonin
 8680 LDR9,ws3
 8690 SUB 9,9,#120*12
 8700 ADD 10,9,#120*12
 8710 FNldr(11,"bricksextrayokeADR",1)
 8720 STMFD 13!,{0-1}
 8730 .zobelp
 8740 LDMDB 9!,{0-7}:STMDB 10!,{0-7}
 8750 CMP 10,11
 8760 BNE zobelp
 8770 LDMFD 13!,{0-1}
 8780 ADR2,ws5:LDMIA2,{0-1,3-12,14}
 8790 FNldr(2,"screendataADR",1)
 8800 ADD 2,2,#16*3
 8810 ADD 2,2,1,LSL #4
 8820 ADD 1,1,#2
 8830 .flooper
 8840 LDMDB 2,{3-6}
 8850 STMIA 2,{3-6}
 8860 SUB 2,2,#16
 8870 SUBS 1,1,#1
 8880 BPL flooper
 8890 MOV 3,#133:ADD 3,3,#133<<8:ADD 3,3,#133<<16:MOV 4,#0:MOV 5,#0:MOV 6,3,LSL #8:STMIA 2,{3-6}
 8900 B looper2
 8910 .rem1
 8920 ADR0,bolixp:STMIA0,{1-9}
 8930 MOV 0,#28
 8940 FNadr(5,"screencopy",1)
 8950 MOV 6,#356:LDR 6,[6]
 8960 SUB 5,5,6
 8970 MOV 7,#15:.finz
 8980 ADD 1,10,#320
 8990 MOV 8,#12:.ying
 9000 MOVS 2,0
 9010 BEQ ong
 9020 .loop2
 9030 LDMIB 1,{3,4}
 9040 STMIA 1!,{4}
 9050 SUBS 2,2,#1
 9060 BNE loop2
 9070 .ong
 9080 ADD 3,5,1
 9090 LDMIA 3!,{4,6}
 9100 STMIA 1!,{4,6}
 9110 ADD 1,1,#320-120+120
 9120 SUB 1,1,7,LSL #3
 9130 SUBS 8,8,#1
 9140 BNE ying
 9150 ADR4,ws7:STMIA4,{0-3,5-12,14}:ADR0,kilpoiemop:FNadr(1,"routdnp1",1):STR0,[1]:B bakfrommovdnp1:.ws7:FNsp(14*4):.kilpoiemop:FNsetupp1:ADR4,ws7:LDMIA4,{0-3,5-12,14}
 9160 SUB 0,0,#2
 9170 SUBS 7,7,#1
 9180 BNE finz
 9190 ADR0,bolixp:LDMIA0,{1-9}
 9200 B backfromremove
 9210 .bolixp:FNsp(40)
 9220 .removelinesp1
 9230 DCD rem1
 9240 DCD rem1
 9250 DCD rem1
 9260 DCD rem1
 9270 DCD rem1
 9280 DCD rem1
 9290 DCD rem1
 9300 DCD rem1
 9310 DCD rem1
 9320 DCD rem1
 9330 DCD rem1
 9340 DCD rem1
 9350 DCD rem1
 9360 DCD rem1
 9370 DCD rem1
 9380 DCD rem1
 9390 DCD rem1
 9400 DCD rem1
 9410 DCD rem1
 9420 DCD rem1
 9430 DCD rem1
 9440 ]=0
 9450 DEFFNsetupp1:[OPTpass:FNadr(0,"screendatap1",1):FNadr(1,"screendataADR",1):STR0,[1]:FNadr(0,"bricksextrayokep1",1):FNadr(1,"bricksextrayokeADR",1):STR0,[1]:FNldr(0,"offsetp1",1):FNadr(1,"offset",1):STR0,[1]
 9460 FNadr(0,"scp1",1):FNadr(1,"scADR",1):STR0,[1]:FNadr(0,"linefinp1",1):FNadr(1,"linefinADR",1):STR0,[1]
 9470 ]=0
 9480 DEFFNsetupp2:[OPTpass:FNadr(0,"screendatap2",1):FNadr(1,"screendataADR",1):STR0,[1]:FNadr(0,"bricksextrayokep2",1):FNadr(1,"bricksextrayokeADR",1):STR0,[1]:FNldr(0,"offsetp2",1):FNadr(1,"offset",1):STR0,[1]
 9490 FNadr(0,"scp2",1):FNadr(1,"scADR",1):STR0,[1]:FNadr(0,"linefinp2",1):FNadr(1,"linefinADR",1):STR0,[1]
 9500 ]=0
 9510 DEFFNgamep2:[OPTpass
 9520 .gameloopp2
 9530 FNsetupp2
 9540 LDR 0,newbrickp2
 9550 STR 0,brickp2
 9560 .ginkp2:BL random:AND 0,0,#7:CMP 0,#7:BEQ ginkp2:STR 0,newbrickp2
 9570 MOV 0,#12*16
 9580 STR 0,oyp2
 9590 STR 0,yp2
 9600 MOV 0,#0
 9610 STR 0,opp2
 9620 STR 0,psp2
 9630 MOV 0,#6
 9640 STR 0,oxp2
 9650 STR 0,xp2
 9660 LDR 0,psp2:LDR 3,brickp2:ADD 0,0,3,LSL #2:LDR 1,xp2:LDR 2,yp2:MOV 2,2,LSR #4:BL checkblock:MOVS 0,0:BNE donngonp2
 9670 ADR0,inloopp2:STR0,routlrp2
 9680 FNadr(0,"movdownp2",0):STR0,routdnp2
 9690 MOV0,#1:STR0,printp2ques
 9700 .inloopp2
 9710 FNsetupp2
 9720 MOV 0,#129
 9730 MOV 2,#255
 9740 LDR 1,rotkeyp2
 9750 SWI "OS_Byte"
 9760 :AND 1,1,2
 9770 CMP 1,#255
 9780 BNE notrotatep2
 9790 LDR 0,psp2
 9800 LDR 1,xp2
 9810 LDR 2,yp2
 9820 MOV 2,2,LSR #4
 9830 ADD 0,0,#1
 9840 :AND 0,0,#3
 9850 LDR 3,brickp2
 9860 ADD 0,0,3,LSL #2
 9870 BL checkblock
 9880 MOVS 0,0
 9890 BNE notrotatep2
 9900 LDR 2,psp2
 9910 ADD2,2,#1
 9920 :AND 2,2,#3
 9930 LDR 0,timepsp2
 9940 MOVS 0,0
 9950 STREQ 2,psp2
 9960 MOV 0,#25
 9970 STR 0,timepsp2
 9980 B donerotatinp2
 9990 .notrotatep2
10000 MOV 0,#0
10010 STR 0,timepsp2
10020 .donerotatinp2
10030 MOV 0,#129
10040 MOV 2,#255
10050 LDR 1,rightkeyp2
10060 SWI "OS_Byte"
10070 :AND 3,1,2
10080 MOV 2,#255
10090 LDR 1,leftkeyp2
10100 SWI "OS_Byte"
10110 :AND 1,1,2
10120 :AND 1,1,3
10130 CMP 1,#255
10140 BEQ doneleftinp2
10150 LDR 0,timerp2
10160 SUBS 0,0,#1
10170 STR 0,timerp2
10180 MOV 0,#129
10190 MOV 2,#255
10200 LDR 1,rightkeyp2
10210 SWI "OS_Byte"
10220 :AND 1,1,2
10230 CMP 1,#255
10240 BNE notrightp2
10250 LDR 0,psp2
10260 LDR 1,xp2
10270 LDR 2,yp2
10280 MOV 2,2,LSR #4
10290 ADD 1,1,#1
10300 LDR 3,brickp2
10310 ADD 0,0,3,LSL #2
10320 BL checkblock
10330 MOVS 0,0
10340 BNE notrightp2
10350 LDR 2,xp2
10360 ADD 2,2,#1
10370 LDR 0,timerp2
10380 MOVS 0,0
10390 STRLE 2,xp2
10400 MOVMI 0,#delay
10410 MOVEQ 0,#rep
10420 STRLE 0,timerp2
10430 B donerightinp2
10440 .notrightp2
10450 MOV 0,#0
10460 STR 0,timerp2
10470 .donerightinp2
10480 LDR 0,timelp2
10490 SUBS 0,0,#1
10500 STR 0,timelp2
10510 MOV 0,#129
10520 MOV 2,#255
10530 LDR 1,leftkeyp2
10540 SWI "OS_Byte"
10550 :AND 1,1,2
10560 CMP 1,#255
10570 BNE notleftp2
10580 LDR 0,psp2
10590 LDR 1,xp2
10600 LDR 2,yp2
10610 MOV 2,2,LSR #4
10620 SUB 1,1,#1
10630 LDR 3,brickp2
10640 ADD 0,0,3,LSL #2
10650 BL checkblock
10660 MOVS 0,0
10670 BNE notleftp2
10680 LDR 2,xp2
10690 SUB 2,2,#1
10700 LDR 0,timelp2
10710 MOVS 0,0
10720 STRLE 2,xp2
10730 MOVMI 0,#delay
10740 MOVEQ 0,#rep
10750 STRLE 0,timelp2
10760 B doneleftinp2
10770 .notleftp2
10780 MOV 0,#0
10790 STR 0,timelp2
10800 .doneleftinp2
10810 B bakfrommovlrp2
10820 .printstuffp2
10830 FNsetupp2
10840 LDR 10,yp2:MOV 10,10,LSR #4:LDR 11,oyp2:MOV 11,11,LSR #4:SUBS 10,10,11:BEQ nofandowyp2:.gingawoogyp2:STMFD 13!,{10}
10850 LDR 0,psp2
10860 LDR 3,brickp2
10870 ADD 0,0,3,LSL #2
10880 LDR 1,xp2
10890 ADD 1,1,1,LSL #1:MOV 1,1,LSL #2
10900 LDR 2,yp2
10910 MOV 2,2,LSR #4
10920 SUB 2,2,10
10930 BL delblock2
10940 LDMFD 13!,{10}:SUBS 10,10,#1:BNE gingawoogyp2
10950 .nofandowyp2
10960 LDR 0,opp2:LDR 1,oxp2:LDR 2,oyp2:LDR 3,xp2:LDR 4,psp2:LDR 5,brickp2:ADD 0,0,5,LSL #2:ADD 4,4,5,LSL #2:BL del3
10970 LDR 0,psp2
10980 LDR 3,brickp2
10990 ADD 0,0,3,LSL #2
11000 LDR 1,xp2
11010 ADD 1,1,1,LSL #1:MOV 1,1,LSL #2
11020 LDR 2,yp2
11030 MOV 2,2,LSR #4
11040 BL printblock
11050 B bakfromprintp2
11060 .movdownp2
11070 FNsetupp2
11080 LDR 0,xp2
11090 STR 0,oxp2
11100 LDR 0,yp2
11110 STR 0,oyp2
11120 LDR 0,psp2
11130 STR 0,opp2
11140 LDR 0,yp2
11150 ADD 0,0,#8
11160 STR 0,yp2
11170 LDR 0,psp2
11180 LDR 3,brickp2
11190 ADD 0,0,3,LSL #2
11200 LDR 1,xp2
11210 LDR 2,yp2
11220 LDR 3,speedp2
11230 :AND 3,3,#15
11240 ADD 2,2,3
11250 MOV 2,2,LSR #4
11260 BL checkblock
11270 MOVS 0,0
11280 BNE nomorep2
11290 LDR 12,speedp2
11300 LDR 2,yp2
11310 :AND 3,12,#15
11320 ADD 2,2,3
11330 STR 2,yp2
11340 MOVS 12,12,LSR #4
11350 BEQ nomorep2
11360 .loopspeedp2
11370 LDR 0,psp2
11380 LDR 3,brickp2
11390 ADD 0,0,3,LSL #2
11400 LDR 1,xp2
11410 LDR 2,yp2
11420 ADD 2,2,#16
11430 MOV 2,2,LSR #4
11440 BL checkblock
11450 MOVS 0,0
11460 BNE nomorep2
11470 LDR 2,yp2
11480 ADD 2,2,#16
11490 STR 2,yp2
11500 SUBS 12,12,#1
11510 BNE loopspeedp2
11520 .nomorep2
11530 MOV 0,#129
11540 FNldr(1,"dropkeyp2",0)
11550 MOV 2,#255
11560 SWI "OS_Byte"
11570 :AND 1,1,2
11580 CMP 1,#255
11590 BNE notdropp2
11600 LDR 0,scp2
11610 ADD 0,0,#1
11620 STR 0,scp2
11630 MOV 12,#8
11640 .droploopp2
11650 LDR 0,psp2
11660 LDR 3,brickp2
11670 ADD 0,0,3,LSL #2
11680 LDR 1,xp2
11690 LDR 2,yp2
11700 ADD 2,2,#16
11710 MOV 2,2,LSR #4
11720 BL checkblock
11730 MOVS 0,0
11740 BNE notdropp2
11750 LDR 2,yp2
11760 ADD 2,2,#16
11770 STR 2,yp2
11780 SUBS 12,12,#1
11790 BNE droploopp2
11800 .notdropp2
11810 LDR0,lasmp2:SUB0,0,#1:STR0,lasmp2
11820 LDR 0,psp2
11830 LDR 3,brickp2
11840 ADD 0,0,3,LSL #2
11850 LDR 1,xp2
11860 LDR 2,yp2
11870 MOV 2,2,LSR #4
11880 BL checkblock
11890 MOVS 0,0
11900 BEQ bakfrommovdnp2
11910 LDR0,lasmp2:MOVS0,0:MOVMI0,#4:STRMI0,lasmp2:MOVMI0,#0:STRMI0,lassop2
11920 MOV 0,#1:MVN 1,#11:MOV 2,#&4B00:MOV 3,#254:FNldr(4,"soun2ob",0):MOVS 4,4:LDR4,lassop2:MOVEQS4,4:BNE inigleyup2:SWI "Sound_Control":.inigleyup2:MOV0,#1:STR0,lassop2
11930 LDR0,lasminmop2:SUBS0,0,#1:STR0,lasminmop2:LDRPL0,yp2:SUBPL0,0,#16:STRPL0,yp2:BPL bakfrommovdnp2:MOV0,#2:STR0,lasminmop2
11940 MOV0,#0:STR0,lassop2
11950 MOV0,#0:STR0,printp2ques
11960 ADR0,deadlp2:STR0,routlrp2
11970 B bakfrommovdnp2
11980 .deadlp2
11990 FNsetupp2
12000 LDR 0,psp2
12010 LDR 3,brickp2
12020 ADD 0,0,3,LSL #2
12030 LDR 1,xp2
12040 LDR 2,yp2
12050 SUB 2,2,#16
12060 MOV 2,2,LSR #4
12070 RSB 4,2,#300:FNldr(5,"scADR",1):LDR 3,[5]:ADD 3,3,4,LSR #4:ADD3,3,#1:STR3,[5]
12080 BL dead
12090 LDR 0,psp2:LDR 3,brickp2:ADD 0,0,3,LSL #2:LDR 1,xp2:ADD 1,1,1,LSL #1:MOV 1,1,LSL #2:LDR 2,yp2:MOV 2,2,LSR #4:SUB 2,2,#1:BL printblockextra
12100 BL testlines:FNldr(0,"linefinADR",1):LDRB0,[0]:MOVS0,0:BEQ noextralinep2
12110 B movelinp2
12120 .noextralinep2
12130 .returnfrommovelinesp2
12140 FNadr(0,"gameloopp2",1):STR0,routlrp2
12150 B bakfrommovdnp2
12160 .lassop2:DCD0:.lasmp2:DCD4:.lasminmop2:DCD2
12170 .donngonp2:MOV0,#1:STR0,deadp2
12180 B bakfrommovlrp2
12190 .movelinp2
12200 MOV0,#0:STR0,printp2ques
12210 ADR0,dummyp2:STR0,routlrp2
12220 ADR0,dropfanerp2:STR0,routdnp2
12230 B bakfrommovlrp2
12240 .dummyp2
12250 B bakfrommovlrp2
12260 .dropfanerp2
12270 FNadr(0,"movelinesp2",1):STR0,routdnp2
12280 B bakfrommovdnp2
12290 ]=0
12300 DEFFNmovlp2:[OPTpass
12310 .removeline1p2
12320 FNadr(11,"recols",1)
12330 MOV 3,#12
12340 ADD 5,10,#320
12350 .regloop1p2
12360 MOV 6,#120
12370 .regloop2p2
12380 LDRB 0,[5]
12390 LDRB 0,[11,0]
12400 STRB 0,[5],#1
12410 SUBS 6,6,#1
12420 BNE regloop2p2
12430 ADR0,ws2p2:STMIA0,{1-12}
12440 ADR0,bizlwizlp2:FNadr(1,"routdnp2",1):STR0,[1]
12450 B bakfrommovdnp2
12460 .ws2p2:FNsp(12*4)
12470 .bizlwizlp2
12480 FNsetupp2
12490 ADR0,ws2p2:LDMIA0,{1-12}
12500 ADD 5,5,#320-120
12510 SUBS 3,3,#1
12520 BNE regloop1p2
12530 B backinp2
12540 .ws1p2:FNsp(4)
12550 .movelinesp2
12560 FNsetupp2
12570 LDR 0,linefinADR
12580 MOV 8,#356
12590 LDR 8,[8]
12600 ADD 8,8,#196
12610 ADD 8,8,#320*8
12620 .looperp2
12630 LDRB 1,[0],#1
12640 SUBS 7,1,#1
12650 BMI newinp2
12660 ADD 7,7,7,LSL #1:MOV 9,7,LSL #2:ADD 7,7,7,LSL #2
12670 ADD 7,8,7,LSL #8:SUB 10,7,#320
12680 STR0,ws1p2
12690 B removeline1p2
12700 .backinp2
12710 LDR0,ws1p2
12720 B looperp2
12730 .newinp2
12740 FNldr(0,"linefinADR",1)
12750 MOV 8,#356
12760 LDR 8,[8]
12770 ADD 8,8,#196
12780 ADD 8,8,#320*8
12790 .looper2p2
12800 FNadr(9,"speedp1",1):LDR1,[9]:ADD1,1,#1:STR1,[9]
12810 LDRB 1,[0],#1
12820 SUBS 7,1,#1
12830 BMI returnfrommovelinesp2
12840 ADR9,ws4p2:STMIA9,{0-7}
12850 ADD 7,7,7,LSL #1:MOV 9,7,LSL #2:ADD 7,7,7,LSL #2
12860 ADD 7,8,7,LSL #8:SUB 10,7,#320
12870 FNadr(5,"removelinesp2",1)
12880 STMFD 13!,{0-2}
12890 BL random
12900 :AND 7,0,#7:RSB 7,7,#20
12910 LDMFD 13!,{0-2}
12920 LDR 15,[5,7,LSL #2]
12930 MOV 0,0
12940 .ws4p2:FNsp(32)
12950 .backfromremovep2
12960 ADR0,ws3p2:STMIA0,{1-12,14}:ADR0,kilpoiep2:FNadr(1,"routdnp2",1):STR0,[1]:B bakfrommovdnp2:.ws3p2:FNsp(13*4):.kilpoiep2:FNsetupp2:ADR0,ws3p2:LDMIA0,{1-12,14}
12970 ADR0,ws4p2:LDMIA0,{0-7}
12980 ADR2,ws5p2:STMIA2,{0-1,3-12,14}
12990 FNldr(2,"bricksextrayokeADR",1)
13000 FNadr(3,"screencopy",1)
13010 MOV 4,#356:LDR 4,[4]
13020 ADD 3,3,#320*8
13030 ADD 4,4,#320*8
13040 ADD 3,3,#196
13050 ADD 4,4,#196
13060 ADD 2,2,#48*120
13070 MOV 8,#120*12:MLA 7,1,8,2:STR7,ws3p2:MOV 8,#120*12/4/4:MOV 9,#0:MOV 10,#0:MOV 11,#0:MOV 12,#0:.fairdinkump2:STMDB 7!,{9-12}:SUBS 8,8,#1:BNE fairdinkump2
13080 MOV 2,7
13090 ADD 0,1,1,LSL #1:MOVS 0,0,LSL #2:BEQ dundoninp2:ADD 0,0,0,LSL #2:ADD 3,3,0,LSL #6:ADD 4,4,0,LSL #6
13100 SUB 1,1,#1
13110 .gonerp2:STR1,ws1p2
13120 SUB 3,3,#320*24:SUB 4,4,#320*24:MOV 14,#3:MOVS 1,1:ADDEQ 3,3,#12*320*2:ADDEQ 4,4,#12*320*2:BEQ gloobydoobypudp2:.goopp2:SUB 2,2,#120*12:MOV 0,3:MOV 1,4
13130 MOV 5,#120*12/4/6:MOV 12,#0:.gnup2:LDMIA 2!,{6-11}:ORR 12,12,6:ORR 12,12,7:ORR 12,12,8:ORR 12,12,9:ORR 12,12,10:ORR 12,12,11:SUBS 5,5,#1:BNE gnup2:MOVS 12,12:SUBNE 2,2,#12*120
13140 ADDEQ 3,3,#12*320:ADDEQ 4,4,#12*320:BEQ gloobydoobypudp2
13150 MOV 5,#120/4/6:.finglep2:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE finglep2
13160 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#120/4/6:.fingle2p2:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle2p2
13170 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#120/4/6:.fingle3p2:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle3p2
13180 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#120/4/6:.fingle4p2:LDMIA 0!,{6-11}:STMIA 1!,{6-11}:SUBS 5,5,#1:BNE fingle4p2
13190 ADD 0,0,#320-120:ADD 1,1,#320-120:MOV 5,#12:.zooblep2
13200 MOV 6,#120/4/3:.zobbiep2:LDMIA 2!,{7-9}:ORR 10,7,8:ORRS 10,10,9:LDMEQIA 0,{7-9}:ADD 0,0,#12:STMIA 1!,{7-9}:SUBS 6,6,#1:BNE zobbiep2
13210 ADD 0,0,#320-120:ADD 1,1,#320-120:SUBS 5,5,#1:BNE zooblep2
13220 ADR0,ws6p2:STMIA0,{1-12,14}:ADR0,kilpoijoyp2:FNadr(1,"routdnp2",1):STR0,[1]:B bakfrommovdnp2:.ws6p2:FNsp(13*4):.ws5p2:FNsp(14*4):.kilpoijoyp2:FNsetupp2:ADR0,ws6p2:LDMIA0,{1-12,14}
13230 ADD 3,3,#320*4:ADD 4,4,#320*4:SUBS 14,14,#1:BNE goopp2
13240 SUB 2,2,#120*12
13250 STMFD 13!,{0-5}:MOV 0,#1:MVN 1,#11:MOV 2,#&5100:ADD 2,2,#&3F:MOV 3,#254:FNldr(4,"soun2ob",1):MOVS 4,4:SWIEQ "Sound_Control"
13260 FNadr(0,"zamnofs",1):LDR1,[0]:ADD1,1,#amazingeffect<<14:STR1,[0]
13270 LDMFD 13!,{0-5}
13280 .gloobydoobypudp2
13290 LDR1,ws1p2:SUBS 1,1,#1:BGT gonerp2
13300 SUB 3,3,#320*12:SUB 4,4,#320*12:SUB 2,2,#120*12:MOV 0,3:MOV 1,4:MOV 5,#12:.zooble2p2
13310 MOV 6,#120/4/3:.zobbie2p2:LDMIA 2!,{7-9}:ORR 10,7,8:ORRS 10,10,9:LDMEQIA 0,{7-9}:ADD 0,0,#12:STMIA 1!,{7-9}:SUBS 6,6,#1:BNE zobbie2p2
13320 ADD 0,0,#320-120:ADD 1,1,#320-120:SUBS 5,5,#1:BNE zooble2p2
13330 .dundoninp2
13340 LDR9,ws3p2
13350 SUB 9,9,#120*12
13360 ADD 10,9,#120*12
13370 FNldr(11,"bricksextrayokeADR",1)
13380 STMFD 13!,{0-1}
13390 .zobelpp2
13400 LDMDB 9!,{0-7}:STMDB 10!,{0-7}
13410 CMP 10,11
13420 BNE zobelpp2
13430 LDMFD 13!,{0-1}
13440 ADR2,ws5p2:LDMIA2,{0-1,3-12,14}
13450 FNldr(2,"screendataADR",1)
13460 ADD 2,2,#16*3
13470 ADD 2,2,1,LSL #4
13480 ADD 1,1,#2
13490 .flooperp2
13500 LDMDB 2,{3-6}
13510 STMIA 2,{3-6}
13520 SUB 2,2,#16
13530 SUBS 1,1,#1
13540 BPL flooperp2
13550 MOV 3,#133:ADD 3,3,#133<<8:ADD 3,3,#133<<16:MOV 4,#0:MOV 5,#0:MOV 6,3,LSL #8:STMIA 2,{3-6}
13560 B looper2p2
13570 .rem1p2
13580 ADR0,bolixpp2:STMIA0,{1-9}
13590 MOV 0,#28
13600 FNadr(5,"screencopy",1)
13610 MOV 6,#356:LDR 6,[6]
13620 SUB 5,5,6
13630 MOV 7,#15:.finzp2
13640 ADD 1,10,#320
13650 MOV 8,#12:.yingp2
13660 MOVS 2,0
13670 BEQ ongp2
13680 .loop2p2
13690 LDMIB 1,{3,4}
13700 STMIA 1!,{4}
13710 SUBS 2,2,#1
13720 BNE loop2p2
13730 .ongp2
13740 ADD 3,5,1
13750 LDMIA 3!,{4,6}
13760 STMIA 1!,{4,6}
13770 ADD 1,1,#320-120+120
13780 SUB 1,1,7,LSL #3
13790 SUBS 8,8,#1
13800 BNE yingp2
13810 ADR4,ws7p2:STMIA4,{0-3,5-12,14}:ADR0,kilpoiemopp2:FNadr(1,"routdnp2",1):STR0,[1]:B bakfrommovdnp2:.ws7p2:FNsp(14*4):.kilpoiemopp2:FNsetupp2:ADR4,ws7p2:LDMIA4,{0-3,5-12,14}
13820 SUB 0,0,#2
13830 SUBS 7,7,#1
13840 BNE finzp2
13850 ADR0,bolixpp2:LDMIA0,{1-9}
13860 B backfromremovep2
13870 .bolixpp2:FNsp(40)
13880 .removelinesp2
13890 DCD rem1p2
13900 DCD rem1p2
13910 DCD rem1p2
13920 DCD rem1p2
13930 DCD rem1p2
13940 DCD rem1p2
13950 DCD rem1p2
13960 DCD rem1p2
13970 DCD rem1p2
13980 DCD rem1p2
13990 DCD rem1p2
14000 DCD rem1p2
14010 DCD rem1p2
14020 DCD rem1p2
14030 DCD rem1p2
14040 DCD rem1p2
14050 DCD rem1p2
14060 DCD rem1p2
14070 DCD rem1p2
14080 DCD rem1p2
14090 DCD rem1p2
14100 ]=0
14110 DEFFNalsp(A%)
14120 P%=(P%+A%+3)AND-4
14130 =0
14140 DEFFNsp(A%)
14150 P%+=A%
14160 =0
14170 DEFFNadr(long7%,long$,long6%)
14180 LOCALlong0%:long0%=EVALlong$:LOCALA%,B%,C%,D%,E%
14190 E%=15:long0%-=P%+8:IFlong0%<0long0%=-long0%:B%=TRUE:ELSEB%=FALSE
14200 D%=2-2*SGN(long0%AND3):FORC%=D%TOD%+long6%*8STEP8
14210 IFC%>2ANDlong0%=0AND(2ANDpass)PRINT"Redundant offset byte at &";~P%;": FNadr(";long7%;",""";long$;""",";long6%;")."
14220 A%=long0%AND(255<<C%):long0%=long0%EORA%
14230 IFB%[OPTpass:SUB long7%,E%,#A%:]:ELSE[OPTpass:ADD long7%,E%,#A%:]
14240 E%=long7%:NEXT
14250 IFlong0%>0PROClongerror0("adr")
14260 =0
14270 DEFFNbl(long7%,long$,long6%)
14280 LOCALlong0%:long0%=EVALlong$:LOCALA%,B%,C%,D%,E%
14290 E%=15:long0%-=P%+8:IFlong0%<0long0%=-long0%:B%=TRUE:ELSEB%=FALSE
14300 FORC%=2TOlong6%*8+2STEP8
14310 IFC%>2ANDlong0%=0AND(2ANDpass)PRINT"Redundant offset byte at &";~P%;": FNbl(";long7%;",""";long$;""",";long6%;")."
14320 A%=long0%AND(255<<C%):long0%=long0%EORA%
14330 IFC%>long6%*8long7%=15:[OPTpass:MOV R14,PC:]
14340 IFB%[OPTpass:SUB long7%,E%,#A%:]:ELSE[OPTpass:ADD long7%,E%,#A%:]
14350 E%=long7%:NEXT
14360 IFlong0%>0PROClongerror0("bl")
14370 =0
14380 DEFFNb(long7%,long$,long6%)
14390 LOCALlong0%:long0%=EVALlong$:LOCALA%,B%,C%,D%,E%
14400 E%=15:long0%-=P%+8:IFlong0%<0long0%=-long0%:B%=TRUE:ELSEB%=FALSE
14410 FORC%=2TOlong6%*8+2STEP8
14420 IFC%>2ANDlong0%=0AND(2ANDpass)PRINT"Redundant offset byte at &";~P%;": FNb(";long7%;",""";long$;""",";long6%;")."
14430 A%=long0%AND(255<<C%):long0%=long0%EORA%
14440 IFC%>long6%*8long7%=15
14450 IFB%[OPTpass:SUB long7%,E%,#A%:]:ELSE[OPTpass:ADD long7%,E%,#A%:]
14460 E%=long7%:NEXT
14470 IFlong0%>0PROClongerror0("b")
14480 =0
14490 DEFFNfi(F$)
14500 LOCALA%,B%
14510 A%=OPENIN(F$):B%=EXT#A%:CLOSE#A%
14520 IFNOT(2ANDpass)OSCLI("LOAD "+F$+" "+STR$~P%)
14530 =FNsp(B%)
14540 DEFFNalfi(F$)
14550 LOCALA%,B%
14560 A%=OPENIN(F$):B%=EXT#A%:CLOSE#A%
14570 IFNOT(2ANDpass)OSCLI("LOAD "+F$+" "+STR$~P%)
14580 =FNalsp(B%)
14590 DEFFNldr(long7%,long$,long6%)
14600 LOCALlong0%:long0%=EVALlong$:LOCALA%,B%,C%,D%,E%,F%,G%
14610 long0%-=P%+8:A%=long0%AND4095:IFA%=0ANDlong0%<0A%=-4096
14620 long0%-=A%:IFlong0%<0long0%=-long0%:B%=TRUE:ELSEB%=FALSE
14630 C%=long0%AND255<<12:D%=long0%AND255<<20:E%=0:CASElong6%OF
14640 WHEN2:IFB%[OPTpass:SUB long7%,15,#D%:SUB long7%,long7%,#C%:LDR long7%,[long7%,#A%]:]:ELSE[OPTpass:ADD long7%,15,#D%:ADD long7%,long7%,#C%:LDR long7%,[long7%,#A%]:]
14650 IFD%=0ORC%=0 E%=1
14660 WHEN1:IFB%[OPTpass:SUB long7%,15,#C%:LDR long7%,[long7%,#A%]:]:ELSE[OPTpass:ADD long7%,15,#C%:LDR long7%,[long7%,#A%]:]
14670 IFC%=0 E%=1
14680 IFD%<>0 E%=2
14690 WHEN0:[OPTpass:LDR long7%,[15,#A%]:]:IF(D%<>0)OR(C%<>0)E%=2
14700 ENDCASE
14710 IFE%=1AND(2ANDpass)PRINT"Redundant offset byte at &";~P%;": FNb(";long7%;",""";long$;""",";long6%;")."
14720 IFE%=2PROClongerror0("ldr")
14730 =0
14740 DEFPROClongerror0(A$)
14750 IF(2ANDpass)ERROR1,"Error: more instructions needed at &"+STR$~P%+": FN"+A$+"("+STR$long7%+","""+long$+""","+STR$long6%+")"
14760 ENDPROC
