   10 REM>LZ77Dec11
   20 ONERRORPRINTREPORT$;" at line ";ERL:END
   30 
   40 PROCcode_decompress
   50 OSCLI(". <CTest$OutDir>")
   60 INPUT"File? [Tst] "p$
   70 
   80 IFp$=""p$="Tst"
   90 SYS"OS_File",17,"<CTest$OutDir>."+p$TO,,,,B%
  100 DIMA%B%
  110 SYS"OS_File",16,"<CTest$OutDir>."+p$,A%,0
  120 
  130 L%=!A%AND&7FFFFF
  140 DIMC%L%
  150 CALLdecompress
  160 SYS "OS_File",10,"<CTest$XpndDir>."+p$,&ffd,,C%,C%+L%
  170 
  180 PRINT'"File : ";p$
  190 PRINT"OSize: ";L%;" bytes"
  200 PRINT"CSize: ";B%;" bytes"
  210 PRINT"%Red : ";(INT(1000*(L%-B%)/L%+0.5))/10;"%"
  220 END
  230 
  240 DEFPROCcode_decompress
  250 LOCALle%,ad%,L%,pass,P%
  260 le%=4096
  270 DIMad%le%
  280 L%=ad%+le%
  290 FORpass=8TO10STEP2
  300  P%=ad%
  310  [OPTpass
  320   FNdecompress
  330  ]
  340 NEXT
  350 ENDPROC
  360 
  370 DEFFNdecompress1
  380 [OPTpass
  390  LDRB4,[0],#1:MOVS3,3,RRX:BLCS decompress4:STRB4,[2],#1:CMP2,8:MOVGE15,12
  400 ]=0
  410 
  420 DEFFNdecompress
  430 [OPTpass
  440  .decompress
  450   LDRB1,[0],#1:LDRB3,[0],#1:ADD1,1,3,LSL#8:LDRB3,[0],#1:ADD1,1,3,LSL#16:MOV12,14
  460  .decompress2
  470   BIC1,1,#1<<23:ADD8,2,1:LDRB3,[0],#1:STRB3,[2],#1
  480  .decompress3
  490   LDRB3,[0],#1:FNdecompress1:FNdecompress1:FNdecompress1
  500   FNdecompress1:FNdecompress1:FNdecompress1:FNdecompress1:FNdecompress1:B decompress3
  510  .decompress4
  520   LDRB9,[0],#1:ADD9,4,9,LSL#8:ADR1,decompress5:MOV4,9,LSR#11:BIC9,9,4,LSL#11:SUB9,2,9
  530   SUB9,9,#1:ADD15,1,4,LSL#3
  540  .decompress5
  550   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  560   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  570   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  580   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  590   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  600   LDRB4,[9],#1:STRB4,[2],#1
  610  .decompress6
  620   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  630   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  640   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  650   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  660   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1
  670   LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:STRB4,[2],#1:LDRB4,[9],#1:MOVS15,14
  680 ]=0
  690 
