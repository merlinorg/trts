   10 REM>MemSize
   20 DIM code 16384
   30 FOR pass=0TO2STEP2
   40 P%=code
   50 [OPTpass
   60 STMFD13!,{14}
   70 SWI "XOS_ReadMemMapInfo":BVS er:MUL 0,1,0:TEQ0,#512*1024:BEQ erhalfmeg
   80  MOV0,#2:SWI "XOS_ReadDynamicArea":BVS er
   90  RSB0,1,#512*1024+160*1024:MOV3,0:MVN1,#0:SWI "XWimp_SlotSize":BVS er
  100  CMP0,3:BMI erappmem
  110 .nr:LDMFD13!,{14}:BICS15,14,#1<<28
  120 .er:LDMFD13!,{14}:ORRS15,14,#1<<28
  130 .erhalfmeg:ADR0,errhalfmeg:B er
  140  .errhalfmeg:DCD0:EQUS"Tertis cannot run on a 512k Archimedes.":=0:ALIGN
  150 .erappmem:ADR0,errappmem:B er
  160  .errappmem:DCD0:EQUS"To run, Tertis needs at least 512k application memory and 160k screen memory.":=0:ALIGN
  170 ]NEXT
  180 OSCLI("Save adfs::Bananaland.$.Tetris.!Tertis.Utils.Memory "+STR$~code+" "+STR$~P%)
  190 *SETTYPE adfs::Bananaland.$.Tetris.!Tertis.Utils.Memory UTILITY
