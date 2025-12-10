#!/bin/bash

# --- KONFIGURACJA ---
LOG_FILE="/home/krzychu/log/ansys.log"
LMGRD="/ansys_inc/shared_files/licensing/linx64/lmgrd"
LMUTIL="/ansys_inc/shared_files/licensing/linx64/lmutil"
LIC_FILE="/ansys_inc/shared_files/licensing/license_files/Ansys_license_1132636_566f71140002.lic"

# Zmienna flagi bledu
PROBLEM_WYKRYTY=0

echo "--- DIAGNOSTYKA SERWERA ANSYS (Linux) ---"

# 1. Analiza logu
if tail -n 20 "$LOG_FILE" | grep -q "DENIED"; then
    echo "[!] WYKRYTO PROBLEM: Logi wskazują na wiszącą sesję (DENIED)."
    PROBLEM_WYKRYTY=1
else
    echo "[OK] Brak błędów 'DENIED' w ostatnich logach."
fi

# 2. Analiza procesu
if ! pgrep -u krzychu "lmgrd" > /dev/null; then
    echo "[!] WYKRYTO PROBLEM: Proces serwera nie działa."
    PROBLEM_WYKRYTY=1
else
    echo "[OK] Proces serwera dziala."
fi

# --- INTERAKCJA ---
if [ $PROBLEM_WYKRYTY -eq 1 ]; then
    echo ""
    # Pytanie uzytkownika (widoczne w Windowsie dzieki fladze -t)
    read -p "Czy chcesz zrestartowac licencje? (t/n): " DECYZJA
    
    if [[ "$DECYZJA" == "t" || "$DECYZJA" == "T" ]]; then
        echo "Restartowanie... (Prosze czekac)"
        
        # Stop i czyszczenie
        $LMUTIL lmdown -q -c "$LIC_FILE" 2>/dev/null
        sleep 5
        pkill -u krzychu -9 lmgrd
        pkill -u krzychu -9 ansyslmd
        
        # Znacznik w logu
        echo "" >> "$LOG_FILE"
        echo "--- NAPRAWA SKRYPTEM $(date) ---" >> "$LOG_FILE"
        echo "" >> "$LOG_FILE"
        
        # Start
        $LMGRD -c "$LIC_FILE" -l "$LOG_FILE"
        echo "[SUKCES] Serwer zrestartowany."
    else
        echo "Anulowano. Bez zmian."
    fi
else
    echo ""
    echo "Wszystko wyglada OK. Brak akcji do wykonania."
fi

# Koniec skryptu = automatyczne rozlaczenie SSH
exit 0