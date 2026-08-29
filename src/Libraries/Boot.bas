   10 REM>Boot
   20 
   21 DEFPROCboot
   30 DIM ALLCODE 810000
   40 
   50 LIBRARY"Sick:Library.LongUtils"
   60 LIBRARY"<Tetris$Dir>Libraries.UserLib"
   61 LIBRARY"<Tetris$Dir>Libraries.StaFN"
   70 LIBRARY"<Tetris$Dir>Libraries.InitLib"
   80 LIBRARY"<Tetris$Dir>Libraries.ScoreLib"
   90 LIBRARY"<Tetris$Dir>Libraries.TetrisLib"
  100 LIBRARY"<Tetris$Dir>Libraries.n.InstrctLib"
  110 LIBRARY"<Tetris$Dir>Libraries.n.MusicLib"
  120 LIBRARY"<Tetris$Dir>Libraries.n.ThreeDLib"
  121 LIBRARY"scsi::Miskatonic.$.Scorpius.Final.Code.Press.DePressInt"
  140 LIBRARY"<Tetris$Dir>Libraries.n.DeskWork"
  150 LIBRARY"<Tetris$Dir>Libraries.n.AllTimeLib"
  160 
  170 BASECODE=&8100+124668:ALLCODE=BASECODE
  180 P%=BASECODE+600032
  190 [OPT2:MOV2,#0:MOV3,2:MOV4,2:MOV5,2:.temlp:STMIA0!,{2-5}:SUBS1,1,#16:BGT temlp:MOVS15,14:]
  200 A%=BASECODE:B%=600000:CALLBASECODE+600032
  210 
  220 amazingeffect=0
  230 NOV2=12
  240 delay=8:rep=2
  250 BC=11
  260 textskip=1
  270 sineskip=1
  280 
  290 SYS "OS_File",17,"<Tetris$Dir>Compress.SpriteDatA"TO,,,,LEW%
  300 
  310 memcode=330000
  320 
  330 PROCINIT2
  340 DETAILS=FNdim(32*NOD+128):CODE2=FNdim(1168):code=FNdim(memcode):DATTHING=FNdim(4284):PNTRS=FNdim(8*18):VOLS=FNdim(8*18):CNTRS=FNdim(8*18):RETAD=FNdim(8*18):DIMADR%(255),STTHING(NOV2)
  350 PROCwigguswiggum
  360 PROCxzdkjhds
  361 ENDPROC
