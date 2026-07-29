#!/usr/bin/env bash
#
# scan-local-network.sh — Belegte IP-Adressen im lokalen Netz finden.
#
# Führt einen Ping-Sweep über das lokale /24-Subnetz aus und liest anschließend
# die ARP-Tabelle des Systems aus. So werden aktive Geräte (IP + MAC-Adresse)
# sichtbar. Funktioniert unter Linux und macOS ohne Zusatztools (nur ping/arp).
#
# WICHTIG: Nur im eigenen Netz bzw. mit ausdrücklicher Erlaubnis ausführen.
#
# Nutzung:
#   ./scan-local-network.sh              # Subnetz automatisch erkennen
#   ./scan-local-network.sh 192.168.1    # Subnetz-Präfix (erste 3 Oktette) vorgeben
#
set -euo pipefail

# --- Subnetz-Präfix bestimmen (erste drei Oktette, z. B. "192.168.1") ---
detect_prefix() {
  local ip=""
  if command -v ip >/dev/null 2>&1; then
    # Linux: erste nicht-lokale IPv4 der Default-Route
    ip=$(ip -4 route get 1.1.1.1 2>/dev/null | grep -oE 'src [0-9.]+' | awk '{print $2}')
  fi
  if [ -z "$ip" ] && command -v ipconfig >/dev/null 2>&1; then
    # macOS
    ip=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || true)
  fi
  if [ -z "$ip" ]; then
    ip=$(hostname -I 2>/dev/null | awk '{print $1}' || true)
  fi
  [ -z "$ip" ] && return 1
  echo "${ip%.*}"
}

PREFIX="${1:-$(detect_prefix || true)}"
if [ -z "${PREFIX}" ]; then
  echo "Konnte das lokale Subnetz nicht automatisch erkennen." >&2
  echo "Bitte Präfix angeben, z. B.: $0 192.168.1" >&2
  exit 1
fi

echo "Scanne Subnetz ${PREFIX}.0/24 ..."
echo "(Das dauert ein paar Sekunden.)"
echo

# --- Ping-Sweep: fuellt die ARP-Tabelle und findet antwortende Hosts ---
# Betriebssystem-abhaengiges ping-Flag fuer einen einzelnen, schnellen Versuch.
if ping -c1 -W1 127.0.0.1 >/dev/null 2>&1; then
  PING="ping -c1 -W1"     # Linux (Timeout in Sekunden)
else
  PING="ping -c1 -t1"     # macOS/BSD
fi

for host in $(seq 1 254); do
  ( $PING "${PREFIX}.${host}" >/dev/null 2>&1 && echo "  aktiv: ${PREFIX}.${host}" ) &
done
wait

echo
echo "Belegte Adressen laut ARP-Tabelle (IP  ->  MAC):"
echo "------------------------------------------------"
if command -v ip >/dev/null 2>&1; then
  ip neigh show | awk '/'"${PREFIX//./\\.}"'\./ && $NF!="FAILED" {printf "  %-15s  %s\n", $1, $5}'
else
  arp -a 2>/dev/null | grep "${PREFIX}." || echo "  (keine Eintraege gefunden)"
fi
