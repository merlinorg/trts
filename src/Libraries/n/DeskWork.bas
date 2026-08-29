   10 REM>Deskwork
   20 
   30 DEFFNdeskwork:[OPTpass
   40 
   50 .desktopy
   60 BL tetcodest
   70 BL init
   80 .deskloopy
   90 LDR0,pollmask:ADR1,wimpspace:SWI "Wimp_Poll"
  100 BL reasons
  110 LDR0,fin:MOVS0,0:BEQ deskloopy
  120 SWI "Wimp_CloseDown"
  130 SWI "OS_Exit"
  140  
  150 .wimpspace:FNsp(256)
  160 .fin:DCD0
  170 .pollmask:DCD%10000001100100110010
  180 .taskstr:EQUS "TASK"
  190 .taskname:EQUS "Tertis":DCB13:ALIGN
  200  
  210 .init
  220 STR14,initret
  230 MOV0,#200:LDR1,taskstr:ADR2,taskname:SWI "Wimp_Initialise"
  240 BL windows
  250 BL iconon
  260 LDR15,initret
  270  
  280 .initret:DCD0
  290  
  300 .windows
  310 ADR1,templstr:SWI "Wimp_OpenTemplate"
  320 FNadr(1,"windata",0):ADR2,ispc:ADD3,2,#768:MVN4,#0:FNadr(5,"winname",0):MOV6,#0:SWI "Wimp_LoadTemplate"
  330 FNadr(1,"windata",0):SWI "Wimp_CreateWindow"
  340 FNadr(1,"menu",1):STR0,[1,#32]
  350 SWI "Wimp_CloseTemplate"
  360 MOV15,14
  370  
  380 .templstr:EQUS "<Tertis$Dir>Data.Templates":DCB13:ALIGN
  390 .ispc:FNsp(768)
  400 .winname:EQUS "info":DCB13:ALIGN
  410 .windata:FNsp(1096)
  420 .menu:FNalfi("<Tetris$Dir>Data.Menus")
  430  
  440 .iconon
  450 ADR1,spriteblock:SWI "Wimp_CreateIcon":STR0,baricon
  460 MOV15,14
  470  
  480 .spriteblock:DCD-1:DCD0:DCD0:DCD130:DCD68:DCD2+(3<<12):EQUS"Tertis2":DCB13:ALIGN:DCD0
  490 .baricon:DCD0
  500  
  510 .reasons
  520 .r2:CMP0,#2:BNE r3:SWI "Wimp_OpenWindow":MOV15,14
  530 .r3:CMP0,#3:BNE r6:SWI "Wimp_CloseWindow":MOV15,14
  540 .r6:CMP0,#6:BNE r9:LDR2,[1,#8]:CMP2,#2:BNE nmenr6:LDR2,[1,#12]:CMN2,#2:MOVNE15,14:LDMIA1,{2}
  541  SUB2,2,#64:MOV3,#184+44:ADR1,menu:SWI "Wimp_CreateMenu":MOV15,14
  550 .nmenr6:CMP2,#4:MOVNE15,14:MOV0,#2:SWI "OS_ReadDynamicArea":CMP1,#163840:Bpl enufscrmem
  551  RSB1,1,#163840:MOV0,#2:SWI "XOS_ChangeDynamicArea"
  560 MOV0,#2:SWI "OS_ReadDynamicArea":CMP1,#163840:BMI errorscrmem:.enufscrmem:MOV0,#135
  561  SWI "OS_Byte":STR2,curmode:STR14,reasonsret:BL tetcodein:LDR0,curmode:SWI "Wimp_SetMode"
  562  LDR15,reasonsret
  570 .errorscrmem:ADR0,errorsm:MOV1,#1:FNadr(2,"taskname",1):SWI "Wimp_ReportError":MOV15,14
  580 .r9:CMP0,#9:BNE r1718:LDMIA1,{2}:TEQ2,#1:BNE tryfinish:ADR0,launchelp:SWI "Wimp_StartTask"
  581  B donttryquit:.tryfinish:CMP2,#2:STREQ2,fin:.donttryquit:FNadr(1,"wimpspace",1)
  582  SWI "Wimp_GetPointerInfo":LDR2,[1,#8]:ANDS2,2,#1:ADR1,menu:SWINE "Wimp_CreateMenu":MOV15,14
  610 .r1718:CMP0,#17:CMPNE0,#18:BNE r0:LDR2,[1,#16]:CMP2,#0:MOVEQ2,#1:STREQ2,fin:MOV15,14
  620 .r0:MOV15,14
  630 
  640 .curmode:DCD0:.reasonsret:DCD0
  641 .launchelp:="/<Tertis$Dir>!Help":=0:ALIGN
  660 .errorsm:DCD0:EQUS "Tertis needs 160k screen memory. Try freeing some more memory.":DCB0:ALIGN
  670 ]=0
