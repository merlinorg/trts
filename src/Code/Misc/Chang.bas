   10 DIM A% 10000
   20 FORQ%=0TO9:READA%!(Q%<<2):NEXT
   30 FORQ%=0TO9:READ A$
   40 A$+=STRING$(13-LENA$," ")+CHR$0+CHR$0+CHR$0
   50 $(A%+40+Q%*16)=A$
   60 NEXT
   70 A%!200=0
   80 Q%=0:W%=0:FORN%=0TO200STEP4:Q%=Q%EORA%!N%:W%+=A%!N%:NEXT
   90 A%!204=Q%:A%!208=W%:A%!212=Q%EORW%:A%!216=Q%+W%
  100 OSCLI("Save <Tertis$Dir>Data.!HiScors "+STR$~A%+"+"+STR$~220)
  110 OSCLI("Settype <Tertis$Dir>Data.!HiScors Data")
  120 END
  130 
  140 DATA423970
  150 DATA368747
  160 DATA319486
  170 DATA263024
  180 DATA217860
  190 DATA162665
  200 DATA120082
  210 DATA101541
  220 DATA86010
  230 DATA60666
  240 
  250 DATA"SICK","- Tracy","- MoooOooo","- Rad"
  260 DATA"Tequila Worm","Divine Death","Moral Crusade","You Suffer","Pseudo Youth","Human Garbage"
