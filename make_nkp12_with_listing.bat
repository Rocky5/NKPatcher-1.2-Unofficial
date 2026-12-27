nasm -o evoxdash.xbe xboxapp.asm -l list_nkp12.txt
xbedump evoxdash.xbe -habibi
del evoxdash.xbe
rename out.xbe evoxdash.xbe
pause
