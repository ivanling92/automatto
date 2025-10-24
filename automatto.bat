@echo off
cls
setlocal
goto start

:onBreak
color 07
echo.
cls
echo Bye!
endlocal
exit /b

:start
echo AUTO IL MATTO FIRMWARE FLASHING.
echo MAKE SURE atmega644pa-12mhz_2048.hex IS LOCATED IN SAME FOLDER
color 0b
echo. 
echo. 
echo. 
echo. 
pause
:loop

cls
color 0e
echo ****   FLASHING HIGH FUSE   ****
avrdude -c c232hm -p m644p -U hfuse:w:0x9c:m
color 0d
echo ****   FLASHING LOW FUSE   ****
avrdude -c c232hm -p m644p -U lfuse:w:0xff:m
color 0a
echo ****   FLASHING FIRMWARE   ****
set "outputFile=avrdude_output.txt"
avrdude -c c232hm -p m644p -U flash:w:atmega644pa-12mhz_2048.hex > avrdude_output.txt> "%outputFile%" 2>&1
echo.   

findstr /C:"Fuses OK (E:FF, H:9C, L:FF)" "%outputFile%" >nul
set "FOUND_OK=%ERRORLEVEL%"

if "%FOUND_OK%"=="0" (
    color 2f
    echo  _____   _  __
    echo ^|  _  ^| ^| ^|/ /
    echo ^| ^| ^| ^| ^| ' / 
    echo ^| ^|_^| ^| ^| . \ 
    echo ^|_____^| ^|_^|\_\
    echo.
    echo ALL GOOD! TIME FOR THE NEXT BOARD! 
) else (
    color 4F
    echo ERROR PLEASE CHECK OUTPUT
    echo "^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^"
    echo "^^^^^   CHECK OUTPUT ABOVE  ^^^^^"
    echo "^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^"
    echo. 
    echo IT SHOULD SAY:
    echo avrdude: 65536 bytes of flash verified
    echo avrdude: safemode: Fuses OK (E:FF, H:9C, L:FF)
    echo avrdude done.  Thank you.
)

echo. 
echo. 
echo. 
echo. 
del "%outputFile%"


echo. 
echo. 
echo. 
echo. 
choice /C EQ /N /M "Press E to continue or Q to quit..."

if errorlevel 2 (
    goto onBreak
) else (
    goto loop
)





