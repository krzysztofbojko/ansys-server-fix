#!/bin/bash

# --- KONFIGURACJA ŚCIEŻEK ---
LOG_FILE="/home/krzychu/log/ansys.log"
ACTION_LOG="/home/krzychu/log/restarty_licencji.txt" # Tutaj zapisujemy historię napraw
LMGRD="/ansys_inc/shared_files/licensing/linx64/lmgrd"
LMUTIL="/ansys_inc/shared_files/licensing/linx64/lmutil"
LIC_FILE="/ansys_inc/shared_files/licensing/license_files/Ansys_license_1132636_566f71140002.lic"

# --- SPRAWDZANIE ---

# Sprawdzamy ostatnie 15 linii loga.
# grep "DENIED" - szuka błędu.
# grep -v "NAPRAWIONO" - ignoruje linie, gdzie my sami wpisaliśmy, że już naprawiliśmy (żeby nie wpaść w pętlę).
if tail -n 15 "$LOG_FILE" | grep "DENIED" | grep -v "NAPRAWIONO" > /dev/null; then

    # Zapisujemy datę awarii do osobnego pliku
    echo "--- $(date): Wykryto zablokowaną licencję (Automat). Rozpoczynam restart... ---" >> "$ACTION_LOG"

    # 1. Zatrzymujemy serwer (tryb cichy -q)
    $LMUTIL lmdown -q -c "$LIC_FILE" >> "$ACTION_LOG" 2>&1
    
    sleep 5

    # 2. Dla pewności zabijamy procesy użytkownika krzychu
    pkill -u krzychu -9 lmgrd
    pkill -u krzychu -9 ansyslmd

    sleep 3

    # 3. Dodajemy "puste linie" i znacznik do głównego loga Ansysa.
    # To kluczowe! Dzięki temu przy następnym sprawdzeniu skrypt nie zobaczy błędu DENIED w ostatnich liniach.
    echo "" >> "$LOG_FILE"
    echo "--- AUTOMATYCZNIE NAPRAWIONO $(date) ---" >> "$LOG_FILE"
    echo "" >> "$LOG_FILE"
    echo "" >> "$LOG_FILE" # Kilka pustych linii, żeby wypchnąć stary błąd wyżej
    echo "" >> "$LOG_FILE"

    # 4. Uruchamiamy serwer ponownie
    $LMGRD -c "$LIC_FILE" -l "$LOG_FILE" >> "$ACTION_LOG" 2>&1

    echo "--- $(date): Zakończono restart automatyczny. ---" >> "$ACTION_LOG"

fi