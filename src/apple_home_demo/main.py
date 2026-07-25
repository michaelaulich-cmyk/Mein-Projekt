"""Startpunkt für die Apple-Home-Demo.

Startet eine HomeKit-Bridge mit den Demo-Zubehören und wartet auf die Kopplung
über die Apple-Home-App. Beim Start werden Kopplungscode und ein QR-Code im
Terminal angezeigt.

Ausführen:

    python -m apple_home_demo.main

oder über das Konsolenskript (siehe README):

    apple-home-demo
"""

from __future__ import annotations

import logging
import os
import signal

from pyhap.accessory import Bridge
from pyhap.accessory_driver import AccessoryDriver

from apple_home_demo.accessories import DemoLightBulb, DemoTemperatureSensor

# Fester Kopplungscode für die Demo, damit er reproduzierbar ist.
# In einer echten Integration sollte HAP-python einen zufälligen Code erzeugen
# (Parameter einfach weglassen) – ein fest verdrahteter Code ist unsicher.
DEMO_PINCODE = b"123-45-678"

# Standard-Port für das HomeKit Accessory Protocol.
DEFAULT_PORT = 51826

# Datei, in der HAP-python den Kopplungs-Status speichert (siehe .gitignore).
PERSIST_FILE = os.path.join(os.getcwd(), "accessory.state")


def build_bridge(driver: AccessoryDriver) -> Bridge:
    """Erzeugt die Bridge und hängt die Demo-Zubehöre daran."""
    bridge = Bridge(driver, "Demo Bridge")
    bridge.add_accessory(DemoLightBulb(driver, "Demo Lampe"))
    bridge.add_accessory(DemoTemperatureSensor(driver, "Demo Temperatur"))
    return bridge


def main() -> None:
    logging.basicConfig(
        level=logging.INFO,
        format="%(asctime)s [%(levelname)s] %(name)s: %(message)s",
    )

    driver = AccessoryDriver(
        port=DEFAULT_PORT,
        persist_file=PERSIST_FILE,
        pincode=DEMO_PINCODE,
    )
    driver.add_accessory(accessory=build_bridge(driver))

    # Sauberes Herunterfahren bei Ctrl+C / SIGTERM.
    signal.signal(signal.SIGTERM, driver.signal_handler)
    signal.signal(signal.SIGINT, driver.signal_handler)

    logging.getLogger(__name__).info(
        "Starte HomeKit-Bridge. Kopplungscode: %s",
        DEMO_PINCODE.decode(),
    )
    driver.start()


if __name__ == "__main__":
    main()
