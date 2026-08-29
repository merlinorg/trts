   10 REM>3DPicCon
   20 MODE15:OFF
   30 OSCLI"Screenload <Tertis$Dir>Data.3DPic"
   40 DIMA%81920:B%=A%:S%=!356
   50 FORY%=0TO255
   60 FORX%=0TO319STEP4
   70 !B%=S%!(Y%*640+X%):B%+=4
   80 NEXT
   90 NEXT
  100 SYS "OS_File",10,"<Tertis$Dir>Compress.3DPicDat",&FFD,,A%,B%
