   10 REM>Code
   20 
   30 ONERRORONERROROFF:ERRORERR,REPORT$+" at line "+STR$ERL+" in Code."
   40 decspd%=65536
   50 SYS"OS_File",17,"<MakeHelp$Dir>.Orig.!Help"TO,,,,le%
   60 
   70 LIBRARY"adfs::Bananaland.$.Library.LongUtils"
   80 LIBRARY"scsi::Miskatonic.$.Scorpius.Final.Code.Press.DePressInt"
   90 
  100 DIMcode%465536:FORpass=0TO2STEP2:P%=code%:[OPTpass
  110 
  120 .code
  130  MOV0,#32768*3:MVN1,#0:SWI "Wimp_SlotSize":SWI "OS_GetEnv":MOV13,1
  140  FNadr(5,"dest",1):STR5,pt:FNadr(1,"source",1):LDMIA1,{0}:MOV0,0,LSL#16:MOV0,0,LSR#16
  150   STR0,le:FNadr(0,"decsrcptr",1):STMIA0,{1}
  160   ADD1,0,#decstak-decsrcptr:MOV2,#decspd%:MOV3,2:ADD4,0,#decdstptr-decsrcptr:STMIA4,{5}
  170   BL Decompress:.decolp:ADRNE14,decolp:LDMNEIA1!,{15}
  180  MOV0,#200:FNmov(1,"&4B534154"):FNadr(2,"taskname",1):SWI "Wimp_Initialise":STR1,handle
  190  MOV0,#17:FNadr(1,"msg2",1):MOV2,#0:SWI "Wimp_SendMessage"
  200  .main
  210   FNmov(0,"%00000001100101110010"):FNadr(1,"wblock",1):SWI "Wimp_Poll"
  220   TEQ0,#17:TEQNE0,#18:BEQ message
  230   TEQ0,#0:BEQ plaindo
  240   .mainin:LDR0,finished:MOVS0,0:BEQ main
  250  MOV0,#0:MOV1,#0:SWI "Wimp_CloseDown":SWI "OS_Exit"
  260 .message
  270  LDR0,[1,#16]:TEQ0,#0:BEQ message_quit:TEQ0,#4:BEQ nextmsg:TEQ0,#6:BNE mainin
  280 .ram_fetch
  290  STMFD13!,{1}:LDR4,[1,#24]:LDR2,le:CMP4,2:MOVGT4,2:MOVGT0,#1:STRGT0,finished
  300  SUB2,2,4:STR2,le:STR4,[1,#24]:LDR0,handle:LDR2,[1,#4]:LDR3,[1,#20]:LDR1,pt:ADD5,1,4:STR5,pt
  310  SWI "Wimp_TransferBlock":LDMFD13!,{1}:LDR0,[1,#8]:STR0,[1,#12]:MOV0,#7:STR0,[1,#16]
  320  MOV0,#17:LDR2,[1,#4]:SWI "Wimp_SendMessage":B mainin
  330 .nextmsg:LDMIB1,{2}:TEQ2,#0:BEQ mainin:MOV0,#17:FNadr(1,"msg",1):SWI "Wimp_SendMessage":B mainin
  340 .message_quit
  350  MOV0,#1:STR0,finished:B mainin
  360 .plaindo
  370  MOV0,#32:STRB0,null:ORR0,0,0,LSL#8:ORR0,0,0,LSL#16:STR0,txt-4:STR0,txt-8
  380  FNadr(0,"txt-7",1):SWI "Wimp_CommandWindow":SWI 256+14
  390  FNadr(11,"dest",1):FNldr(12,"source",0):MOV12,12,LSL#16:MOV12,12,LSR#16
  400  .plaindolp:LDRB0,[11],#1:SWI "OS_WriteC":TEQ0,#10:SWIEQ 256+13
  410   SWI "OS_ReadEscapeState":BCS plaindoend:SUBS12,12,#1:BNE plaindolp:.plaindoend
  420   MOV0,#0:SWI "Wimp_CommandWindow"
  430   MOV0,#1:STR0,finished:B mainin
  440  FNPlainDecompress
  450 .taskname:="Help Transient":=0:ALIGN
  460 .finished:DCD0:.handle:DCD0:.le:DCD0:.pt:DCD0
  470 .msg:DCD76:DCD0:DCD0:DCD0:DCD1:DCD-2:DCD-1:DCD0:DCD0:DCDle%:DCD&FFF
  480  .txt:="Tertis !Help file ":=169:=" 1993 SICK":.null:=0
  490  ="       (press Shift to scroll) "+CHR$0:ALIGN
  500 .msg2:DCD64:DCD0:DCD0:DCD0:DCD5:DCD-2:DCD-1:DCD0:DCD0:DCD0:DCD&FFF
  510  ="<Tertis$Dir>!Banner":=0:ALIGN
  520 .source:FNalfi("<MakeHelp$Dir>.Comp.!Help")
  530 .ecode
  540 .decsrcptr:DCD0:.decdstptr:DCD0:FNalsp(276):.decstak
  550 .wblock:FNalsp(256):.dest
  560 ]NEXT
  570 
  580 SYS "OS_File",10,"<Tetris$Dir>!Tertis.!Help",&FF8,,code,ecode
