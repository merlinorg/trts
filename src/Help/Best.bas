   10 REM>Best
   20 ONERRORPRINTTAB(0,24);REPORT$;" at line ";ERL:END
   30 *RMEnsure SetDirectory 0.00 RMLoad <Scorp$DriveFS>$.Library.SetDir
   40 *KEY1|UV.22,30,19,1,16,160,112,0|M
   50 LIBRARY"<ScorpLib$Dir>Utils.LongUtils"
   60 LIBRARY"<ScorpLib$Dir>LZCH3/4Lib"
   61 *Set CTest$SrcDir <MakeHelp$Dir>.Orig
   62 *Set CTest$OutDir <MakeHelp$Dir>.Comp
   70 
   80 VDU22,0,19,1,16,160,112,0
   81 *CLOCK 0
   90 PROCcode_compress
  100 OSCLI(". <CTest$SrcDir>")
  110 INPUT"File? "File$
  120 IFFile$=""THEN
  130  DIMName%256
  140  SYS"OS_GBPB",9,"<CTest$SrcDir>",Name%,1,0,256,0TO,,,NumRead%
  150  IFNumRead%=0ERROR1,"No files present"
  160  Ptr%=Name%
  170  WHILE?Ptr%<>0
  180   Ptr%+=1
  190  ENDWHILE
  200  ?Ptr%=13
  210  File$=$Name%
  220 ENDIF
  230 SYS"OS_File",17,"<CTest$SrcDir>."+File$TOObjType%,,,,FileLen%
  240 IFObjType%=0ERROR1,"Not found"
  250 FileSize%=(FileLen%+3)AND-4
  260 LenTabSize%=(1+(1<<8)+3)AND-4
  270 IndBufSize%=4<<16
  280 RefBufSize%=8<<15
  290 MaxSize%=(FileLen%+(FileLen%+7>>3)+1024+3)AND-4
  300 MemSize%=FileSize%+LenTabSize%+IndBufSize%+RefBufSize%+2*MaxSize%
  310 DIMMem%MemSize%
  320 File%=Mem%
  330 LenTab%=File%+FileSize%
  340 IndBuf%=LenTab%+LenTabSize%
  350 RefBuf%=IndBuf%+IndBufSize%
  360 Out0%=RefBuf%+RefBufSize%
  370 Out1%=Out0%+MaxSize%
  380 SYS"OS_File",16,"<CTest$SrcDir>."+File$,File%,0
  390 BestSize%=&7fffffff
  400 BestLen%=0
  410 BestBack%=0
  420 PRINT"Shall I guess?"
  430 WHILEINKEY-69ORINKEY-74ORINKEY-61ORINKEY-86
  440 ENDWHILE
  450 REPEAT
  460  IFINKEY-69ORINKEY-74ORINKEY-61Choice%=-1:ELSEIFINKEY-86Choice%=1:ELSEChoice%=0
  470 UNTILChoice%
  480 IFChoice%=-1THEN
  490  PROCGuess
  500 ELSE
  510  INPUT"BackBits? "TryBack%"LenBits? "TryLen%
  520  PROCTry(TryBack%,TryLen%)
  530 ENDIF
  540 IFBestSize%>FileLen%PRINTTAB(0,31);"Doesn't compress";
  550 PRINTTAB(0,25);"OSize: ";FileLen%;" bytes"
  560 PRINT"CSize: ";BestSize%;" bytes using ";BestBack%;"/";BestLen%
  570 PRINT"%Red : ";(INT(1000*(FileLen%-BestSize%)/FileLen%+0.5))/10;"%"
  580 SYS"OS_File",10,"<CTest$OutDir>."+File$,&ffd,0,Out0%,Out0%+BestSize%
  590 END
  600 
  610 DEFPROCTry(BackBits%,LenBits%)
  620 LOCALCLen%,CTime%,CTime$,CPer$
  630 PROCputlentab(LenTab%,LenBits%)
  640 PRINTTAB(40,26);"Trying ";BackBits%;"/";LenBits%;"  ";
  650 CTime%=-TIME
  660 CLen%=FNPressBlock(File%,FileLen%,Out1%,LenBits%,BackBits%,LenTab%,RefBuf%,IndBuf%)
  670 CTime%+=TIME
  680 PRINTTAB(LenBits%*9+7-LENSTR$CLen%,BackBits%*3-23);CLen%
  690 CPer$=FNDec(1000*CLen%/FileLen%+0.5,10)+"%"
  700 PRINTTAB(LenBits%*9+8-LENCPer$,BackBits%*3-22);CPer$
  710 CTime$=FNDec(CTime%+.5,100)
  720 PRINTTAB(LenBits%*9+7-LENCTime$,BackBits%*3-21);CTime$
  730 Results%(BackBits%-8,LenBits%-1)=CLen%
  740 IFCLen%<BestSize%THEN
  750  SWAPOut0%,Out1%
  760  GCOL3,63TINT192
  770  IFBestBack%>0RECTANGLEFILLBestLen%*144-16,992-(BestBack%-7)*96,143,95
  780  BestBack%=BackBits%
  790  BestLen%=LenBits%
  800  BestSize%=CLen%
  810  RECTANGLEFILLBestLen%*144-16,992-(BestBack%-7)*96,143,95
  820 ENDIF
  830 ENDPROC
  840 
  850 DEFFNDec(Val%,Frac%)=STR$(Val%DIVFrac%)+LEFT$(".00",3-LENSTR$(Val%MODFrac%))+STR$(Val%MODFrac%)
  860 
  870 DEFPROCputlentab(Adr%,Bits%)
  880 LOCALA%
  890 IFBits%=8THEN
  900  FORA%=0TO254
  910   Adr%?A%=A%+2
  920  NEXT
  930 ELSE
  940  FORA%=0TO(1<<Bits%)-1
  950   Adr%?A%=A%+3
  960  NEXT
  970  IFA%*2+5<256Adr%?(A%-1)=A%*2+5:ELSEAdr%?(A%-1)=255
  980  Adr%?A%=0
  990 ENDIF
 1000 ENDPROC
 1010 
 1020 DEFFNPressBlock(A%,B%,C%,D%,E%,F%,G%,H%)=(USRCompress)-C%
 1030 
 1040 DEFPROCcode_compress
 1050 LOCALle%,ad%,L%,pass,P%
 1060 le%=2048
 1070 DIMad%le%
 1080 L%=ad%+le%
 1090 FORpass=8TO10STEP2
 1100  P%=ad%
 1110  [OPTpass
 1120  FNCompress
 1130  ]
 1140 NEXT
 1150 PRINT"Code is ";P%-ad%;" bytes long"
 1160 ENDPROC
 1170 
 1180 DEFPROCGuess
 1190 LOCALTopBackBits%,TryLen%,TryBack%
 1200 CLS
 1210 OFF
 1220 DIMResults%(7,7),Dirs%(3,3)
 1230 Results%()=&7fffffff
 1240 Dirs%()=-1,0,0,-1, 1,0,7,-1, 0,-1,-1,0, 0,1,-1,7
 1250 Dir%=3
 1260 TopBackBits%=8
 1270 WHILE(FileLen%-1>>TopBackBits%)>0ANDTopBackBits%<15
 1280  TopBackBits%+=1
 1290 ENDWHILE
 1300 FORTryBack%=8TOTopBackBits%
 1310  PRINTTAB(6-LENSTR$TryBack%,3*TryBack%-22);TryBack%;"/"
 1320 NEXT
 1330 FORTryLen%=1TO8
 1340  PRINTTAB(TryLen%*9+4,0);"/";TryLen%
 1350 NEXT
 1360 PRINTTAB(40,28);"Hold down shift to quit & save early"
 1370 Unfinished%=TRUE
 1380 FORTryLen%=1TO8
 1390  REMPROCTry(8,TryLen%)
 1400  IFINKEY-1TryLen%=8:Unfinished%=FALSE
 1410 NEXT
 1420 WHILEUnfinished%
 1430  PROCKeepOnTrying
 1440  Unfinished%=Unfinished%ANDNOTINKEY-1
 1450 ENDWHILE
 1460 ENDPROC
 1470 
 1480 DEFPROCKeepOnTrying
 1490 LOCALTryBack%,TryLen%,Nearest%,LookBack%,LookLen%,NewDir%,TestDir%
 1500 TryBack%=0
 1510 TryLen%=0
 1520 Nearest%=&7fffffff
 1530 NewDir%=-1
 1540 FORTestDir%=1TO4
 1550  FORLookBack%=0TOTopBackBits%-8
 1560   FORLookLen%=0TO7
 1570    IFResults%(LookBack%,LookLen%)=&7fffffff THEN
 1580     PROCTest((Dir%+TestDir%)MOD4)
 1590    ENDIF
 1600   NEXT
 1610  NEXT
 1620 NEXT
 1630 IFNewDir%<>-1Dir%=NewDir%
 1640 IFResults%(TryBack%,TryLen%)=&7fffffff PROCTry(TryBack%+8,TryLen%+1):ELSEUnfinished%=FALSE
 1650 ENDPROC
 1660 
 1670 DEFPROCTest(Dn%)
 1680 LOCALTemp%
 1690 IFLookBack%<>Dirs%(Dn%,2)ANDLookLen%<>Dirs%(Dn%,3)THEN
 1700  Temp%=Results%(LookBack%+Dirs%(Dn%,0),LookLen%+Dirs%(Dn%,1))
 1710  IFTemp%<=Nearest%ANDTemp%<&7fffffffTHEN
 1720   Nearest%=Temp%
 1730   TryBack%=LookBack%
 1740   TryLen%=LookLen%
 1750   NewDir%=Dn%
 1760  ENDIF
 1770 ENDIF
 1780 ENDPROC
