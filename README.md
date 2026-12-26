# SPS-Programmierung mit Kontaktplan – Begleit-Repository

Projekte, Tests und Werkzeuge zum Buch **„SPS-Programmierung mit Kontaktplan – Praxisbuch mit OpenPLC“** von Haithem Jebali.

Alle Projekte wurden mit dem OpenPLC Editor 4.4.1 erzeugt, mit STruC++ 1.0.0 übersetzt und Zyklus für Zyklus getestet.

## Inhalt

| Ordner | Inhalt |
| --- | --- |
| `projekte/` | Ein Ordner je Projekt, direkt im OpenPLC Editor v4 zu öffnen (**File > Open Project**). `kNN_…` sind die Projekte aus Kapitel NN, `aNN_…` die Lösungen der Übungen aus Anhang A. |
| `tests/` | Zu jedem Projekt der vom Editor erzeugte Strukturierte Text (`program.st`) und die Testfälle (`tests.st`), dazu `run_tests.py`. |
| `modbus/` | Das Python-Skript aus Kapitel 15, das die Runtime über Modbus TCP steuert. |
| `labor/` | Die Werkzeuge, mit denen die Projekte und Abbildungen des Buchs entstanden sind (siehe unten). |

## Projekte öffnen

1. OpenPLC Editor v4 installieren (Kapitel 2).
2. Dieses Repository klonen oder als ZIP herunterladen.
3. Im Editor **File > Open Project** wählen und einen Ordner unter `projekte/` öffnen.

Die Projekte sind für den Simulator eingerichtet. Ausnahme ist `k15_modbus`: Es ist für die OpenPLC Runtime v4 auf `127.0.0.1` mit eingeschaltetem Modbus-Server eingerichtet (Kapitel 15).

Bauen Sie die Netzwerke beim ersten Durcharbeiten selbst nach. Die fertigen Projekte helfen, wenn Ihres sich anders verhält als erwartet.

## Tests ausführen

Die Tests laufen mit dem Testwerkzeug von STruC++. Dafür brauchen Sie Node.js 18 oder neuer, Python 3 und einen C++-Compiler (g++).

STruC++ aus dem Quellcode bauen:

```bash
git clone https://github.com/Autonomy-Logic/STruCpp.git
cd STruCpp
npm ci
npm run build
```

Dann im Begleit-Repository:

```bash
python3 tests/run_tests.py /pfad/zu/STruCpp/dist/node/cli.js
```

Einzelne Projekte prüfen Sie, indem Sie ihre Namen anhängen:

```bash
python3 tests/run_tests.py /pfad/zu/STruCpp/dist/node/cli.js k13_abfuellstation a13_nachdosieren
```

Die Ausgabe nennt für jedes Projekt die Zahl der bestandenen Tests. Beim Erstellen dieses Repositorys bestanden alle 82 Projekte ihre Tests mit STruC++ 1.0.0.

## Das Modbus-Skript

`modbus/k15_modbus_test.py` braucht `pymodbus` (im Buch Version 3.17) und eine Runtime, auf der `k15_modbus` läuft:

```bash
pip install pymodbus
python3 modbus/k15_modbus_test.py
```

## Das Labor

`labor/` enthält die Werkzeuge, mit denen die Projekte entstanden sind:

- `kop.py` – eine kleine Beschreibungssprache für Netzwerke,
- `chapters/` – die Projekte und Tests jedes Kapitels in dieser Sprache, `ka.py` und `kb.py` für Anhang A,
- `editor-werkzeug/build-book-projects.test.ts` – baut aus den Beschreibungen über den Programmcode des OpenPLC Editors echte Projekte,
- `run.py` – führt alles zusammen: Projekte bauen, übersetzen, testen, Abbildungen erzeugen.

Diese Werkzeuge setzen einen Quellcode-Checkout des OpenPLC Editors voraus; `run.py` findet ihn über die Umgebungsvariable `OPENPLC_EDITOR`, und `build-book-projects.test.ts` muss dort unter `src/__book__/` liegen. Die Skripte für die Bildschirmfotos gehören nicht dazu; setzen Sie deshalb `NOSHOTS=1`. Die Werkzeuge sind auf die Arbeitsumgebung des Buchs zugeschnitten und liegen hier zur Nachvollziehbarkeit bei. Zum Arbeiten mit dem Buch brauchen Sie sie nicht.

## Lizenz

MIT, siehe `LICENSE`. OpenPLC und STruC++ stehen unter eigenen Lizenzen und sind nicht Teil dieses Repositorys.
