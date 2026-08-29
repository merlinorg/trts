   10 REM>TextCon
   20 X%=OPENIN("<Tertis$Dir>Text.NuTxt"):Y%=OPENOUT("<Tertis$Dir>Text.Text")
   30 REPEATC%=BGET#X%:IFC%<>10BPUT#Y%,(C%-32)EOR174
   40 UNTILEOF#X%
   50 CLOSE#X%:CLOSE#Y%
