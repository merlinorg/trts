   10 REM>!RunImage
   20 *Set Tertis$Dir adfs::Bananaland.$.Tetris.
   30 LIBRARY"%.LongUtils"
   40 LIBRARY"scsi::Miskatonic.$.Scorpius.Final.Code.Press.DePressInt"
   50 DIMcode%60000
   60 SYS "OS_File",17,"<Tertis$Dir>Code.TetrisCode"TOtype%,,load%,exec%,length%
   70 FORpass=0TO2STEP2
   80 P%=code%
   90 [OPTpass
  100 .mainprog
  110 ADR0,chkname:FNadr(1,"chkres",1):MOV2,#255:MOV3,#0:MOV4,#0:SWI "OS_ReadVarVal":ADD1,1,2
  120  LDRB0,[1,#-5]:LDRB1,[1,#-4]:ORR0,0,#32:ORR1,1,#32:TEQ0,#ASC"r":TEQEQ1,#ASC"t":BEQ chkok
  130 ADR0,chkerror:SWI "OS_GenerateError":.chkname:="Tertis$Dir":=0:ALIGN
  140 .chkerror:DCD&1234:="\xA0Argh!!! Give me a break!\xA0 This is Tertis, not Tetris or whatever. *Rename this to !Tertis if you want to play.":=0:ALIGN
  150 .chkok:MOV0,#200:MOV1,#1:MOV2,#0:SWI "OS_Byte":STR1,intofx200
  160 MOV0,#2:SWI "XOS_ReadDynamicArea":RSBS1,1,#163840:BLE maintoomuchscrmem
  170  STR1,mainprog:MOV0,#512*1024:MVN1,#0:SWI "XWimp_SlotSize"
  180  LDR1,mainprog:MOV0,#2:SWI "XOS_ChangeDynamicArea"
  190 .maintoomuchscrmem
  200 MOV0,#19:SWI "XOS_Byte":SWI 256+22:SWI 256+13:SWI "XOS_RemoveCursors"
  210 MOV0,#2:SWI "XOS_ReadDynamicArea":RSBS1,1,#160*1024:BEQ mainenuffscrmem
  220  MOV0,#2:SWI "XOS_ChangeDynamicArea"
  230  MOV0,#512*1024:MVN1,#0:SWI "XWimp_SlotSize"
  240 .mainenuffscrmem
  250 MOV0,#356:LDMIA0,{0}:MOV1,#163840/4/8:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:MOV6,2:MOV7,2:MOV8,2:
  260  MOV9,2:.cl:STMIA0!,{2-9}:SUBS1,1,#1:BNE cl
  270 MOV0,#19:SWI "XOS_Byte":MOV0,#37+1<<14:MOV1,#37<<14:SWI "XOS_EnterOS"
  280  MOV2,#&3400000:ADD0,0,#(%10110000)<<24:ADD1,1,#(%10101100)<<24:STMIA2,{0-1}
  290   TEQP15,#0:DCD0:FNadr(0,"scr",1):MOV2,#356:LDMIA2,{2}:ADD2,2,#320
  300    STR0,dectsrc:STR2,dectdst:ADR0,dectsrc:ADR1,dectstk:MVN2,#1<<31:MOV3,2:ADR4,dectdst
  310     BL Decompress:.dectlp:ADR14,dectlp:LDMNEIA1!,{15}
  320 MOV0,#19:SWI "XOS_Byte":FNmov(0,"38+276<<14"):SWI "XOS_EnterOS"
  330  MOV2,#&3400000:ADD0,0,#(%10110000)<<24:STMIA2,{0}:TEQP15,#0
  340 
  350 MOV0,#16:ADR1,loadname:MOV2,#&8000+512*1024-96*1024:MOV3,#0:SWI "OS_File"
  360  MOV0,#&8000+512*1024-96*1024:FNmov(2,"load%")
  380   STR0,dectsrc:STR2,dectdst:ADR0,dectsrc:ADR1,dectstk:MVN2,#1<<31:MOV3,2:ADR4,dectdst
  390    BL Decompress:.dectlp2:ADR14,dectlp2:LDMNEIA1!,{15}
  430   MOV0,#200:LDR1,intofx200:MOV2,#0:SWI "OS_Byte"
  440   FNmov(0,"exec%"):MOV15,0:.intofx200:DCD0
  450 
  460 .loadname:EQUS"<Tertis$Dir>Data.TertisCode":EQUB13:ALIGN
  470 
  471 .dectstr:&0:.dectsrc:&0:.dectdst:&0:FNalmf(256,0):.dectstk
  480 
  481 FNPlainDecompress
  490 
  500 .scr:FNalfi("<Tertis$Dir>Data.StartPic")
  510 
  520 .chkres
  530 ]NEXT
  540 SYS "OS_File",10,"<Tertis$Dir>!Tertis.!RunImage",&FF8,,code%,P%
