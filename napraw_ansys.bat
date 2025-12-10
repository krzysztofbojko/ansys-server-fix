@echo off
title Diagnostyka ANSYS - Krzychu
cls

echo ========================================================
echo  LACZENIE Z SERWEREM LICENCJI (10.60.1.211)...
echo ========================================================
echo.

:: Uruchamiamy SSH.
:: Flaga -t: pozwala odpowiadać "tak/nie" w skrypcie.
:: Po zakonczeniu skryptu 'sprawdz_ansys.sh', SSH rozlaczy sie automatycznie.
ssh -t krzychu@10.60.1.211 "/home/krzychu/sprawdz_ansys.sh"

:: Tutaj skrypt przechodzi dopiero, gdy SSH zerwie polaczenie.
echo.
echo ========================================================
echo  POLACZENIE ZAKONCZONE
echo ========================================================
echo.
echo  Jezeli wyzej widzisz "[SUKCES]", mozesz pracowac.
echo.
pause