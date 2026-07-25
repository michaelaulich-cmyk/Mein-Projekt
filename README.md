# Apple Home – Demo-Zubehör (HomeKit)

Ein kleiner Machbarkeitsnachweis, wie man ein Gerät mit **Apple Home**
(HomeKit) verbindet – komplett in Python und **ohne echte Hardware**.

Das Programm startet eine virtuelle HomeKit-**Bridge** mit zwei Demo-Geräten:

- 💡 **Demo Lampe** – eine schaltbare und dimmbare Leuchte
- 🌡️ **Demo Temperatur** – ein Temperatursensor mit simulierten Messwerten

Sobald es läuft, kannst du es in der Apple-Home-App per Kopplungscode oder
QR-Code hinzufügen und die virtuellen Geräte steuern.

Umgesetzt mit [HAP-python](https://github.com/ikalchev/HAP-python), einer
Implementierung des HomeKit Accessory Protocol (HAP).

## Voraussetzungen

- Python 3.9 oder neuer
- Ein Apple-Gerät (iPhone/iPad) mit der **Home**-App im **selben lokalen
  Netzwerk** wie der Rechner, auf dem die Demo läuft
- Für die Erkennung im Netzwerk (Bonjour/mDNS): unter Linux sollte
  `avahi-daemon` laufen; macOS bringt das bereits mit

## Installation

```bash
# Virtuelle Umgebung anlegen (empfohlen)
python3 -m venv .venv
source .venv/bin/activate

# Abhängigkeiten installieren
pip install -r requirements.txt
```

## Starten

```bash
# Variante A: als Modul
PYTHONPATH=src python -m apple_home_demo.main

# Variante B: als installiertes Paket (Konsolenskript)
pip install -e .
apple-home-demo
```

Beim Start erscheinen im Terminal ein **Kopplungscode** und ein **QR-Code**.
Der Code der Demo ist fest auf `123-45-678` gesetzt.

> ⚠️ Der fest verdrahtete Code ist nur für die Demo gedacht. Für den echten
> Einsatz sollte HAP-python einen zufälligen Code erzeugen (`pincode`-Parameter
> in `main.py` weglassen).

## In Apple Home hinzufügen

1. Öffne auf dem iPhone/iPad die **Home**-App.
2. Tippe auf **+** → **Gerät hinzufügen**.
3. Scanne den im Terminal angezeigten **QR-Code** – oder wähle
   **„Ich habe keinen Code / kann nicht scannen"** und gib den Code
   `123-45-678` manuell ein.
4. Da es sich um ein selbstgebautes Zubehör handelt, meldet Apple Home, dass
   das Gerät **nicht zertifiziert** ist. Für die Demo mit **Trotzdem
   hinzufügen** bestätigen.
5. Die Geräte **Demo Lampe** und **Demo Temperatur** erscheinen anschließend
   und lassen sich steuern.

## Erneut koppeln / zurücksetzen

Den Kopplungs-Status entfernst du, indem du das zuvor hinzugefügte Zubehör in
der Home-App löschst und die lokale Statusdatei entfernst:

```bash
rm -f accessory.state
```

Danach kann die Demo neu gekoppelt werden.

## Projektstruktur

```
.
├── src/
│   └── apple_home_demo/
│       ├── __init__.py
│       ├── accessories.py   # Definitionen der virtuellen Geräte
│       └── main.py          # Start der Bridge + Kopplung
├── pyproject.toml
├── requirements.txt
└── README.md
```

## Nächste Schritte

- Echte Hardware anbinden: in `accessories.py` die `set_*`-Callbacks bzw. den
  Sensor-Wert mit tatsächlichen Geräten verdrahten.
- Weitere Zubehörtypen ergänzen (Schalter, Bewegungsmelder, Thermostat …).
- Für den Produktiveinsatz einen zufälligen Kopplungscode verwenden.
```
