"""Apple-Home (HomeKit) Demo-Zubehör auf Basis von HAP-python.

Dieses Paket stellt eine kleine Demo-Bridge bereit, die sich gegenüber der
Apple-Home-App als HomeKit-Zubehör ausgibt – ohne echte Hardware. Es dient als
Machbarkeitsnachweis für die Anbindung an Apple Home.
"""

__all__ = ["DemoLightBulb", "DemoTemperatureSensor"]

from apple_home_demo.accessories import DemoLightBulb, DemoTemperatureSensor
