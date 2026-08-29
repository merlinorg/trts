   10 REM>StaFN
   20 DEFFNstafn
   30 [OPTpass
   40 .starerer
   50 STMFD13!,{0-12,14}
   60 MOV10,#&10C0:LDMIA10,{10}:ADR0,pointssta:ADR1,storessta:MOV2,#15:FNadr(6,"starpsta",1)
   70 .loopsta
   80 LDR3,[1,2,LSL#2]
   90 MOV5,#0
  100 LDMIA3!,{4,11}
  110 CMN11,#1
  120 BEQ endclsta
  130 .lpsta
  140 LDRB12,[11]:AND4,4,#&FF:CMP4,12
  150 STREQB5,[11]
  160 LDMIA3!,{4,11}
  170 CMN11,#1
  180 BNE lpsta
  190 .endclsta
  200 LDR7,[1,2,LSL#2]
  210 LDMIA0,{3-4}
  220 ADDS3,3,#1:BMI endplsta
  230 CMP3,#44:BPL newplsta
  240 STMFD13!,{3}:MOV3,3,ASR#2
  250 LDR12,[6,3,LSL#2]:ADD12,12,6
  260 LDMIA12!,{8}:MOVS8,8:BEQ endlp2sta
  270 ADD4,4,10:.lp2sta
  280  MOV11,4:LDMIA12!,{9}:LDRB3,[4,9,LSR#16]:MOVS3,3:STREQB9,[11,9,LSR#16]!:STMEQIA7!,{9,11}
  290  SUBS8,8,#1:BNE lp2sta:SUB4,4,10
  300 .endlp2sta
  310 LDMFD13!,{3}
  320 .endplsta
  330 .newplbsta
  340 STMIA0!,{3-4}
  350 MVN5,#0:STMIA7!,{3,5}
  360 SUBS2,2,#1:BPL loopsta
  370 LDMFD13!,{0-12,15}^
  380 .newplsta:SUB3,3,#32*4
  390  LDR4,rnstst:EOR4,4,4,LSL#3:EOR4,4,4,ROR#17:AND5,4,#255:CMP5,#242:SUBPL5,5,#121:ADD5,5,5,LSL#2
  400  EOR4,4,4,LSL#3:EOR4,4,4,ROR#17:STR4,rnstst:AND4,4,#127:CMP4,#64:ADDPL4,4,#178:ADD4,4,5,LSL#6
  410  B newplbsta
  420 .stapon:DCD0
  430 .rnstst:DCD RND OR &124356
  440 .pointssta:FNalsp(16*4*2)
  450 .storessta:FNalsp(16*4)
  460 .storespacesta:FNalsp(16*4*30*2)
  470 .starpsta:FNalfi("<Tertis$Dir>Data.Stardat")
  480 ]
  490 FORA%=0TO15:pointssta!(A%*8)=-32+2*A%<<2:X=RND(128)-1:Y=RND(256-14)-1:pointssta!(A%*8+4)=Y*320+X-(320-14-128)*(X>63):storessta!(A%*4)=storespacesta+A%*240:!(storespacesta+A%*240+4)=-1:NEXT
  500 =0
