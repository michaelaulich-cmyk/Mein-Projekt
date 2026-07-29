# Scripts

## `scan-local-network.sh` — Belegte IP-Adressen im lokalen Netz finden

Führt einen Ping-Sweep über dein lokales `/24`-Subnetz aus und liest die
ARP-Tabelle aus, um aktive Geräte (IP-Adresse + MAC-Adresse) zu ermitteln.

> **Nur im eigenen Netz bzw. mit ausdrücklicher Erlaubnis ausführen.**

### Linux / macOS

```bash
./scripts/scan-local-network.sh              # Subnetz automatisch erkennen
./scripts/scan-local-network.sh 192.168.1    # Präfix (erste 3 Oktette) vorgeben
```

Benötigt nur `ping` und `arp`/`ip` — keine Zusatzsoftware.

### Windows (PowerShell)

Ohne Zusatztools, direkt in einer PowerShell:

```powershell
$prefix = "192.168.1"                        # ggf. anpassen
1..254 | ForEach-Object {
  Test-Connection -Count 1 -Quiet "$prefix.$_" | Out-Null
}
arp -a | Select-String $prefix
```

### Gründlicher / schneller: nmap

Wenn du `nmap` installiert hast, ist ein Host-Discovery-Scan komfortabler:

```bash
nmap -sn 192.168.1.0/24
```
