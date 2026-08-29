   10 REM>MenuMake
   20 
   30 *OpenWin Tertis Menu
   40 
   41 DATA "Tertis II",9
   42 DATA Info,        &00,  -1, &7000021
   43 DATA Help,        &00,  -1, &7000021
   44 DATA Quit,        &80,  -1, &7000021
   90 
  130 DATA "XXXX",0
  140 DIM menu% 4096
  150 DIM start%(20)
  160 DIM sm%(20,1)
  170 @%=4
  180 this_menu = 0
  190 sms = 0
  200 ptr%=menu%
  210 READ menu_title$,width
  220 PRINT"Menu items start location in data block"
  230 PRINT"use for working out offsets for tick bits, flags etc"
  240 WHILE menu_title$<>"XXXX"
  250   this_menu +=1
  260   start%(this_menu)=ptr%
  270   $ptr%=menu_title$+STRING$(12-LENmenu_title$,CHR$0)
  280   ptr%!12=&70207
  290   ptr%!16=width*16
  300   ptr%!20=44:ptr%!24=0
  310   ptr%+=28
  320   REPEAT
  330     READ item$,menuflag$,sm%,iconflag$
  340     ptr%!0=EVAL(menuflag$)
  350     ptr%!4=sm%
  360     IF (ptr%!4>0)AND(ptr%!4<>123) THEN
  370       sms +=1
  380       sm%(sms,0)=ptr%+4
  390       sm%(sms,1)=ptr%!4
  400     ENDIF
  410     ptr%!8=EVAL(iconflag$)
  420     $(ptr%+12)=LEFT$(item$,12)+STRING$(12-LENLEFT$(item$,12),CHR$0)
  430     PRINT item$TAB(13)ptr%-menu%
  440     ptr%+=24
  450   UNTIL ptr%!-24 AND &80
  460   ptr%+=4
  470   READ menu_title$,width
  480 ENDWHILE
  490 ptr%-=4
  500 IF sms>0 THEN
  510   PRINT'"Sub-menu pointers - set these in main program"
  520   FOR I%=1 TO sms
  530     PRINT"Set menu%!";sm%(I%,0)-menu%;" to menu%+";start%(sm%(I%,1))-menu%
  540   NEXT
  550   PRINT"Don't forget to use relative addressing!"
  560 ENDIF
  570 OSCLI("Save <Tetris$Dir>Data.Menus "+STR$~menu%+" "+STR$~ptr%)
  580 *SETTYPE <Tetris$Dir>Data.Menus FFD
  590 PRINT '"Menu block length = ";ptr%-menu%;" (DIM this space in main prog)"
  600 PRINT'"Strike any key..";
  610 *WaitKey
  620 *CloseWin
  630 END
