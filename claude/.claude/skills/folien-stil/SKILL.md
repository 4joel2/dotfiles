---
name: folien-stil
description: Regelwerk und PowerPoint-Vorlage für Folien im Stil einer Top-Strategieberatung (schwarz/grau, Arial, Aussage-Titel, festes Raster). Immer verwenden, wenn Folien, ein Deck, eine Präsentation, PPT/PPTX oder einzelne Slides erstellt, überarbeitet oder gestaltet werden sollen – auch wenn der Stil nicht ausdrücklich genannt wird, z. B. „mach mir ein paar Folien zu X“, „bau daraus eine Präsentation“, „überarbeite diese Slide“. Zusammen mit dem pptx-Skill nutzen; dieser Skill liefert Stil und Vorlage, der pptx-Skill die Dateimechanik.
---

# Folien-Stil (Strategieberatung)

Folien klar, reduziert, faktenbasiert. Jede Folie hat **genau eine Kernaussage**: Sie steht als vollständiger Satz im Titel, der Inhalt darunter belegt sie. Wer nur die Titel liest, soll die Story des Decks verstehen.

## Vorlage

`assets/vorlage.pptx` (16:9, 9144000 × 5143500 EMU) ist Startpunkt für jedes neue Deck:

- Master mit zwei Layouts: `AW_Nur Titel` und `Nur Titel`. Content-Folien auf **`Nur Titel`** (so nutzen es alle Beispielfolien).
- Die 9 enthaltenen Folien sind **Beispiele** für gute Umsetzung. Vor dem Bauen ansehen (Text extrahieren oder rendern), passendes Muster wählen, danach Beispielfolien aus dem fertigen Deck entfernen.
  1. Kachel-Raster: 6 Trends mit Kurzbeschreibung
  2. Zwei-Spalten-Gegenüberstellung (exogen/endogen) mit Begriff + Erläuterung
  3. KPI-Kacheln: große Zahl + Label + Detail
  4. Prozess/Phasen mit Unterpunkten je Phase
  5. Tabelle mit Logo-/Namensspalte + Beschreibung
  6. Nummerierte Schritte (1–6) mit Titel + Erläuterung
  7. Zeitplan-Tabelle (Uhrzeit | Aufgaben)
  8. Long-List-Tabelle mit Kennzahlen (Unternehmen, Land, Beschreibung, Rationale, EBITDA, MA)
  9. Short-List-Tabelle mit Strategic Fit

### Raster aus dem Master (EMU; 1 cm = 360000)

| Element | Wert |
|---|---|
| Linker Rand (Titel, Inhalt, Quellen) | x = 208799 |
| Rechter Rand | x ≈ 8938000 (Titelbreite 8725651) |
| Titel-Platzhalter | y = 342900, Höhe 571500, 20 pt fett, Arial |
| Oberkante Inhalt (Hilfslinie) | y ≈ 1347800 |
| Unterkante Inhalt (Hilfslinie) | y ≈ 4732300 |
| Fußzeile (Seitenzahl / Quellen) | y = 4860000 – aus dem Master, nicht neu bauen |

Werte bei Bedarf aus `ppt/slideMasters/slideMaster1.xml` (Guides: pos × 1587,5 = EMU) nachprüfen.

## Master und Layout
- Immer Folienmaster und Layouts der Vorlage verwenden; Content-Folien auf einem Layout mit nur einem Titel.
- Formatierungen (Titelfarbe, Schriften) kommen aus dem Master und werden nicht einzeln überschrieben – sonst driften Folien bei späteren Master-Änderungen auseinander.
- Schrift ausschließlich **Arial**.
- Inhalte an festem Raster und Hilfslinien ausrichten; einheitliche Ränder auf allen Folien.
- Inhalte beginnen oben immer an derselben Hilfslinie direkt unter der Titellinie (gleiche Oberkante auf allen Folien); Tabellen, Grafiken und Textblöcke dort bündig ansetzen.
- Text an den Außenkanten mit 0,0 Abstand zur Hilfslinie: Textfelder sowie erste/letzte Tabellenspalte ohne Innenabstand links/rechts (`lIns="0"`/`rIns="0"` bzw. `marL="0"`/`marR="0"`), sodass Titel, Inhalte und Quellenzeile auf exakt einer vertikalen Linie beginnen.
- Titel, Quellenzeile und Seitenzahl stehen auf jeder Folie an derselben Position.

## Farben
- **Schwarz** ist Primärfarbe: Titel, Text, Akzente, Linien, Icons, Hervorhebungen.
- Abstufungen und Sekundärelemente in **Grautönen**.
- Keine weiteren Akzentfarben; Farbe nur sparsam, wenn sie Bedeutung trägt (z. B. Ampel-Status).
- Eher mit Linien als mit gefüllten Flächen strukturieren: schwarz für Hauptlinien, grau gestrichelt für Trennlinien.

## Typografie und Text
- Klare Hierarchie: Titel fett und am größten, Zwischenüberschriften fett, Fließtext regulär.
- Schlüsselbegriffe **fett** hervorheben.
- Stichpunkte statt Fließtext, parallel formuliert, kurz (max. zwei Zeilen).
- **Einheitliche Zeilenzahl:** Gleichrangige Elemente haben gleich viele Zeilen – Bullets einer Liste, Zellen einer Tabellenspalte, Texte nebeneinanderliegender Spalten/Kacheln, Überschriften. Entweder alle einzeilig oder alle zweizeilig; Texte kürzen oder ergänzen. Ungleiche Zeilenzahlen sind das auffälligste Zeichen unsauberer Folien.
- Quellen und Fußnoten klein am unteren Folienrand.

## Titel
- Story-Titel als **Aussage-Satz**, möglichst mit konkreter Zahl, Zeitpunkt oder Name („Das Unternehmen XY erzielte einen Umsatz von 54 Mio. € …“ statt „Umsatzübersicht“).
- Maximal zwei Zeilen; innerhalb eines Decks möglichst einheitliche Titellänge.

## Vor der Abgabe prüfen
Deck rendern (z. B. `soffice --headless --convert-to pdf`, dann Seiten als Bild ansehen) und je Folie kontrollieren:
- Titel = ein Aussage-Satz, ≤ 2 Zeilen
- Inhalt startet an der Inhalts-Oberkante, linke Kante bündig mit Titel
- Gleichrangige Texte gleiche Zeilenzahl, kein Text läuft über
- Nur Schwarz/Grau, nur Arial
- Quelle gesetzt, wo Zahlen stehen
