# Orbido

Kleines To-do-Fenster für den Mac. Läuft ab **macOS 13.0** auf Apple Silicon und Intel.

**[Orbido.dmg herunterladen](https://github.com/NCodec/orbido-releases/releases/latest/download/Orbido.dmg)** (immer die neueste Version)

## Schnellste Installation: ein Befehl

Im Terminal (Programme → Dienstprogramme → Terminal) einfügen:

```
curl -fsSL https://raw.githubusercontent.com/NCodec/orbido-releases/main/install.sh | sh
```

Das lädt die neueste Version, prüft die Prüfsumme und kopiert Orbido nach „Programme“. Gestartet wird nichts; der erste Start geht wie unten beschrieben. Eine vorhandene Version wird nur nach Rückfrage ersetzt (`sh -s -- --ersetzen` überspringt die Frage).

## Mit Claude Code installieren lassen

Das geht nur mit einer Claude-Code-Session, die **direkt auf deinem Mac** läuft (Claude-Desktop-App oder Terminal). Cloud-Sessions können Orbido nicht installieren, weil sie keinen Zugriff auf deinen Mac haben. Gib der Session diesen Auftrag:

```
Installiere die Mac-App Orbido. Lies zuerst https://raw.githubusercontent.com/NCodec/orbido-releases/main/install.sh und fasse in zwei Sätzen zusammen, was das Skript tut. Führe es nach meinem OK aus (curl -fsSL <URL> | sh -s -- --ersetzen, falls schon eine Version installiert ist und ich dem Ersetzen zugestimmt habe). Starte Orbido nicht und entferne keine Quarantäne. Erkläre mir danach den ersten Start (Dennoch öffnen) laut README.
```


## Manuell installieren

1. Die DMG-Datei doppelklicken.
2. „Orbido“ in den Ordner „Programme“ ziehen.
3. Das Orbido-Laufwerk auswerfen.
4. Im Ordner „Programme“ „Orbido“ doppelklicken.

## Beim ersten Start: „Dennoch öffnen“

macOS blockiert Orbido beim ersten Start, weil die App nicht bei Apple registriert (nicht „notarisiert“) ist. Fahre nur fort, wenn du die Datei von dieser Seite geladen oder direkt von einer Person bekommen hast, der du vertraust.

**Ab macOS 15**

1. Orbido einmal doppelklicken. Es erscheint eine Warnung.
2. Die Warnung mit „Fertig“ schließen (**nicht** „In den Papierkorb legen“).
3. Apple-Menü → Systemeinstellungen → Datenschutz & Sicherheit.
4. Nach unten scrollen bis zum Abschnitt „Sicherheit“.
5. Neben dem Hinweis zu „Orbido“ auf „Dennoch öffnen“ klicken.
6. Im nächsten Fenster noch einmal „Dennoch öffnen“ wählen.
7. Mit Touch ID oder deinem Mac-Passwort bestätigen.

Fehlt der Knopf: Orbido noch einmal doppelklicken und direkt danach wieder in die Systemeinstellungen schauen.

**macOS 13 und 14:** Mit gedrückter control-Taste auf Orbido klicken → „Öffnen“ → noch einmal „Öffnen“.

Das ist nur beim ersten Start nötig. Auf verwalteten Firmen-Macs kann es gesperrt sein.

## Loslegen

Mit **control + option + Leertaste** öffnest du Orbido von überall. Das Symbol in der Menüleiste enthält alle Einstellungen.

## Updates und Datenschutz

- Orbido sucht automatisch nach Updates. Abschalten: Menüleisten-Symbol → „Automatisch nach Updates suchen“. Sofort prüfen: „Nach Updates suchen…“.
- Deine Aufgaben bleiben auf deinem Mac. Kein Konto, keine Telemetrie. Beim Update-Abruf sieht GitHub deine IP-Adresse, sonst verlässt nichts den Mac.

## Probleme

Menüleisten-Symbol → „Fehlerbericht vorbereiten“. Der Bericht enthält keine Aufgabentexte. Du liest ihn und schickst ihn selbst an die Person, von der du Orbido hast.
