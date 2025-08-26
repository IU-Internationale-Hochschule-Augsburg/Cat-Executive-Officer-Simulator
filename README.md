# CEO Simulator

Ein 2D-CEO-Managementspiel, inspiriert von *Yes, My King*. Der Spieler übernimmt die Rolle eines CEO und trifft täglich Entscheidungen, die den Firmenwert, die Kundenzahl und die Anzahl der Angestellten beeinflussen. Ziel ist es, so viele Tage wie möglich zu überstehen und Meilensteine zu erreichen.

## Beteiligte

UI:
Gameplay Loop:
Stories: 

## Inhaltsverzeichnis

- [Einführung](#einf%C3%BChrung)
- [Spielablauf](#spielablauf)
- [Ressourcen](#ressourcen)
- [Events](#events)
- [UI-Elemente](#ui-elemente)
- [Mathematische Formeln](#mathematische-formeln)
- [Meilensteine](#meilensteine)
- [Event-Kategorien](#event-kategorien)
- [Next Steps](#next-steps)

## Einführung

CEO Simulator ist ein rundenbasiertes 2D-Spiel, in dem du als CEO eines aufstrebenden Unternehmens tägliche Entscheidungen treffen musst. Jeder Tag besteht aus mehreren zufällig generierten Events, die du akzeptieren oder ablehnen kannst. Deine Entscheidungen beeinflussen:

- Den Firmenwert (primäre Währung)
- Den Gewinnzuwachs (verborgener Wert)
- Die Anzahl der Kunden (sekundäre Währung)
- Die Anzahl der Angestellten (sekundäre Währung)

Das Spiel endet, sobald der Firmenwert auf 0 \$ sinkt.

## Spielablauf

1. **Titelbildschirm**
   - Anzeige des Spieltitels **CEO Simulator**
   - Button **Spiel Start**
2. **Tagesstart**
   - Button **Tag starten** erscheint unten in der Mitte
   - Pop-up: Zusammenfassung des vorherigen Tages (Gewinnzuwachs, Kunden, Angestellte, Firmenwert)
3. **Tages-Events**
   - Logarithmisch wachsende Anzahl an Events pro Tag
   - Pro Event zwei Optionen: **Akzeptieren** oder **Ablehnen**
4. **Tagesende**
   - Button **Tag beenden** unten im Bildschirm
   - Berechnung des neuen Gewinnzuwachses:
     ```
     Gewinnzuwachs_neu = Gewinnzuwachs_alt
       + Summe(Gute Effekte)
       - Summe(Schlechte Effekte)
       - Automatischer Verlust
     ```
   - Aktualisierung des Firmenwerts:
     ```
     Firmenwert_neu = max(0, Firmenwert_alt + Gewinnzuwachs_neu)
     ```
5. **Game Over** bei Firmenwert = 0

## Ressourcen

| Ressource         | Startwert | Beschreibung                                                                                    |
| ----------------- | --------- | ----------------------------------------------------------------------------------------------- |
| **Firmenwert**    | 1.000 \$  | Primäre Währung, Spiel endet bei 0 \$                                                           |
| **Gewinnzuwachs** | 0 \$      | Verborgene Währung, wird täglich neu berechnet                                                  |
| **Kunden**        | 0         | Sekundäre Währung, erhöhen mit 10 % Kaufwahrscheinlichkeit den Gewinnzuwachs                    |
| **Angestellte**   | 0         | Sekundäre Währung, verursachen statische Kosten und verstärken positive Effekte um 1 % pro Kopf |

## Events

- **Anzahl pro Tag**: \(\text{Events}(Tag) = \lfloor \log_2(Tag) \rfloor + E_0\)

  > *E₀*: Start-Anzahl, z. B. 1 Event am Tag 1

- **Effekt-Größen**: Jeder Effekt verändert den Firmenwert um **5 % bis 10 %** des aktuellen Firmenwerts.

- **Automatischer Verlust** (ab Tag 10): Zufälliger Wert, der mit steigender Tag-Anzahl proportional zunimmt.

### Kunden-Mechanik

- Pro Tag hat jeder Kunde **10 % Wahrscheinlichkeit**, ein Produkt zu kaufen.
- Jeder Kauf erhöht den Gewinnzuwachs um **10 % der Kundenanzahl**.
- Neukundengewinn reduziert den Firmenwert um einen festen Betrag pro Kunde.

### Angestellten-Mechanik

- Jeder Angestellte kostet einen fixen Betrag pro Tag.
- Erhöht alle positiven Effekte um **+1 % pro Angestelltem**.
- Hohe Mitarbeiterzahlen ohne entsprechende Erträge führen zu spürbaren Verlusten.

## UI-Elemente

- **Oberer linker Bildschirmbereich**:
  - Anzeige des aktuellen Firmenwerts
  - Direkt darunter:
    - Gewinnzuwachs (versteckter Wert)
    - Anzahl der Kunden
    - Anzahl der Angestellten
- **Unterer Bereich**:
  - **Tag starten** (am Tagesbeginn)
  - **Formel-Pop-up**: Zusammenfassung des Vortags
  - **Tag beenden** (nach Abschluss aller Events)
- **Titelbildschirm**:
  - Spieltitel
  - Button **Spiel Start**

## Mathematische Formeln

1. **Event-Anzahl**
   ```math
   Events(Tag) = \left\lfloor\log_2(Tag)\right\rfloor + E_0
   ```
2. **Gewinnzuwachs**
   ```math
   GZ_{neu} = GZ_{alt} + \sum E_{gut} - \sum E_{schlecht} - L_{auto}
   ```
3. **Firmenwert**
   ```math
   FW_{neu} = \max(0, FW_{alt} + GZ_{neu})
   ```
4. **Kunden-Kaufsbonus**
   ```math
   \Delta GZ_{kunden} = 0{,}1 \times \text{Kundenanzahl}
   ```
5. **Angestellten-Bonus**
   ```math
   E_{gut,effektiv} = E_{gut} \times (1 + 0{,}01 \times \text{Angestellte})
   ```

## Meilensteine

Beim Erreichen bestimmter Firmenwerte ändert sich der Hintergrund:

| Meilenstein | Firmenwert       | Hintergrund-Farbe/Asset     |
| ----------- | ---------------- | --------------------------- |
| Bronze      | 10.000 \$        | z. B. einfache Büro-Kulisse |
| Silber      | 100.000 \$       | modernes Office             |
| Gold        | 1.000.000 \$     | gläserner Wolkenkratzer     |
| Platin      | 1.000.000.000 \$ | futuristisches High-Tech HQ |

## Event-Kategorien

- **Realistisch**: Alltägliche CEO-Entscheidungen
- **Komisch**: Absurde, ironische Szenarien
- **Verrückt**: Extrem risikoreiche und bizarre Ereignisse
- **Meme-würdig**: Kurze, prägnante Texte mit hohem Teilbarkeitsfaktor
- **Kriminell**: Kurze, prägnante Texte mit hohem Teilbarkeitsfaktor

## Next Steps

1. Finalisierung der Parameter (E₀, Mitarbeiterkosten, Verlustlinearisierung)
2. Erstellung von UI-Mockups (Godot Scenes)
3. Aufbau eines Prototyps in Godot mit Dummy-Assets
4. Erstes Balancing und Playtesting

---

*CEO Simulator – Sei der CEO, der du immer sein wolltest!*

