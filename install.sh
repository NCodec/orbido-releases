#!/bin/sh
# Orbido installieren: lädt die neueste DMG, prüft die Prüfsumme, kopiert nach /Applications.
# Aufruf:  curl -fsSL https://raw.githubusercontent.com/NCodec/orbido-releases/main/install.sh | sh
# Optionen (nach "sh -s --"):  --ersetzen  vorhandene Version ohne Rückfrage ersetzen
# Die App wird NICHT gestartet. macOS prüft sie beim ersten Start wie einen Browser-Download.
set -eu
NAME="Orbido"; BUNDLE_ID="io.github.ncodec.orbido"
BASIS="${ORBIDO_BASIS:-https://github.com/NCodec/orbido-releases/releases/latest/download}"
ZIEL="${ORBIDO_ZIEL:-/Applications}"
ERSETZEN=0; [ "${1:-}" = "--ersetzen" ] && ERSETZEN=1

ab() { echo "Abbruch: $*" >&2; exit 1; }

[ "$(uname -s)" = Darwin ] || ab "Das geht nur auf einem Mac. Cloud- und Linux-Sessions können $NAME nicht installieren."
MAJOR=$(sw_vers -productVersion | cut -d. -f1)
[ "$MAJOR" -ge 13 ] || ab "$NAME braucht macOS 13 oder neuer (hier: $(sw_vers -productVersion))."

T=$(mktemp -d "${TMPDIR:-/tmp}/orbido-install.XXXXXX"); MNT="$T/mnt"; mkdir "$MNT"
aufraeumen() {
  if hdiutil detach -quiet "$MNT" 2>/dev/null || hdiutil detach -quiet -force "$MNT" 2>/dev/null || ! mount | grep -q "$MNT"; then rm -rf "$T"; fi
}
trap aufraeumen EXIT
trap 'exit 130' INT TERM

echo "1/5 Lade $NAME …"
curl -fsSL -o "$T/$NAME.dmg" "$BASIS/$NAME.dmg" || ab "Download fehlgeschlagen ($BASIS/$NAME.dmg). Internet prüfen oder die DMG von der Release-Seite laden."
curl -fsSL -o "$T/SHA256.txt" "$BASIS/SHA256.txt" || ab "Prüfsummen-Datei nicht ladbar."

echo "2/5 Prüfe Prüfsumme …"
SOLL=$(awk -v n="$NAME.dmg" '$2 == n { print $1 }' "$T/SHA256.txt")
[ -n "$SOLL" ] || ab "Keine Prüfsumme für $NAME.dmg im Release."
IST=$(shasum -a 256 "$T/$NAME.dmg" | awk '{ print $1 }')
[ "$SOLL" = "$IST" ] || ab "Prüfsumme stimmt nicht (erwartet $SOLL, erhalten $IST). Nichts installiert."
echo "    SHA-256 ok (schützt vor beschädigtem Download, nicht vor einem manipulierten Release)."

echo "3/5 Öffne DMG (schreibgeschützt) …"
hdiutil attach -nobrowse -readonly -quiet -mountpoint "$MNT" "$T/$NAME.dmg" || ab "DMG lässt sich nicht öffnen."
APP="$MNT/$NAME.app"; [ -d "$APP" ] || ab "$NAME.app fehlt in der DMG."
[ "$(defaults read "$APP/Contents/Info" CFBundleIdentifier)" = "$BUNDLE_ID" ] || ab "Unerwartete Bundle-ID in der DMG."
NEU=$(defaults read "$APP/Contents/Info" CFBundleShortVersionString) || ab "Version in der DMG nicht lesbar."

echo "4/5 Installiere nach $ZIEL …"
if [ -d "$ZIEL/$NAME.app" ]; then
  ALT=$(defaults read "$ZIEL/$NAME.app/Contents/Info" CFBundleShortVersionString 2>/dev/null || echo "?")
  pgrep -qx "$NAME" && ab "$NAME läuft noch. Erst über das Menüleisten-Symbol beenden, dann nochmal starten."
  if [ "$ERSETZEN" -ne 1 ]; then
    if (exec </dev/tty) 2>/dev/null; then
      printf "    Version %s ist schon installiert. Durch %s ersetzen? [j/N] " "$ALT" "$NEU" >/dev/tty
      read -r A </dev/tty; case "$A" in j|J|y|Y) ;; *) ab "Nichts geändert." ;; esac
    else
      ab "Version $ALT ist schon installiert. Zum Ersetzen erneut starten mit: curl -fsSL <URL> | sh -s -- --ersetzen"
    fi
  fi
fi
# Erst daneben kopieren, dann tauschen: scheitert das Kopieren, bleibt die alte App heil.
NEUAPP="$ZIEL/.$NAME.app.neu"; rm -rf "$NEUAPP" 2>/dev/null || true
ditto "$APP" "$NEUAPP" || { rm -rf "$NEUAPP" 2>/dev/null || true; ab "Kopieren nach $ZIEL fehlgeschlagen (Rechte?). Kein sudo verwendet."; }
xattr -w com.apple.quarantine "0081;$(printf '%x' "$(date +%s)");$NAME;" "$NEUAPP" || { rm -rf "$NEUAPP"; ab "Quarantäne-Markierung konnte nicht gesetzt werden."; }
rm -rf "$ZIEL/$NAME.app" || { rm -rf "$NEUAPP"; ab "Alte Version lässt sich nicht entfernen (Rechte?)."; }
mv "$NEUAPP" "$ZIEL/$NAME.app" || ab "Umbenennen fehlgeschlagen."

# (Quarantäne wie bei einem Browser-Download: macOS fragt beim ersten Start nach.)

echo "5/5 Fertig: $NAME $NEU liegt in $ZIEL. Gestartet wurde nichts."
cat <<TXT

Erster Start (macOS blockiert die App, weil sie nicht notarisiert ist):
  ab macOS 15:   Orbido doppelklicken → Warnung mit „Fertig“ schließen →
                 Systemeinstellungen → Datenschutz & Sicherheit → „Dennoch öffnen“ → bestätigen.
  macOS 13/14:   mit gedrückter control-Taste auf Orbido klicken → „Öffnen“ → „Öffnen“.
Danach öffnet control + option + Leertaste Orbido von überall. Updates kommen von allein.
TXT
