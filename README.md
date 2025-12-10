# Ansys License Recovery Tools

Zestaw narzędzi do naprawy "wiszącej licencji" ANSYS (błąd `-4,132`, `DENIED`).
Pakiet składa się z 3 plików obsługujących dwa scenariusze: naprawę ręczną (na żądanie) oraz automatyczną (w tle).

## 📂 Spis plików

### 1. Naprawa Ręczna (z Windowsa)
Te dwa pliki współpracują ze sobą, gdy klikniesz ikonę na pulpicie.

* **`napraw_ansys.bat`** (Lokalizacja: Pulpit Windows)
    * Skrypt startowy. Łączy się przez SSH z serwerem i uruchamia diagnostykę.
* **`sprawdz_ansys.sh`** (Lokalizacja: `/home/krzychu/` na Linuxie)
    * Skrypt **interaktywny**.
    * Sprawdza logi i procesy.
    * Jeśli wykryje problem, **pyta użytkownika** o zgodę na restart serwera.

### 2. Naprawa Automatyczna (Watchdog)
Ten plik działa samodzielnie w tle.

* **`napraw_licencje.sh`** (Lokalizacja: `/home/krzychu/` na Linuxie)
    * Skrypt **cichy** (bez pytań).
    * Przeznaczony **tylko do harmonogramu zadań (Crontab)**.
    * Gdy wykryje błąd `DENIED`, natychmiast restartuje usługę, aby przywrócić dostęp.

---

## 🚀 Jak używać?

### Metoda A: Ręcznie (gdy zauważysz problem)
1. Kliknij dwukrotnie plik `napraw_ansys.bat` na Windowsie.
2. W oknie terminala zobaczysz diagnozę.
3. Jeśli skrypt zapyta `Czy chcesz zrestartować licencje? (t/n)`, wpisz `t` i zatwierdź Enterem.

### Metoda B: Automatycznie (bez Twojej ingerencji)
Skonfiguruj Linuxa, aby sam pilnował serwera co minutę używając "trzeciego" skryptu.

1. Zaloguj się na serwerze i wpisz: `crontab -e`
2. Dodaj na końcu linię:
