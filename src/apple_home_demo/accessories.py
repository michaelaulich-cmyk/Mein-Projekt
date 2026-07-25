"""HomeKit-Zubehör-Definitionen für die Apple-Home-Demo.

Jede Klasse beschreibt ein virtuelles Gerät. Statt echte Hardware anzusteuern,
wird der Zustand im Log ausgegeben bzw. simuliert – so lässt sich die Apple-
Home-Anbindung ohne physische Geräte ausprobieren.
"""

from __future__ import annotations

import logging
import random

from pyhap.accessory import Accessory
from pyhap.const import CATEGORY_LIGHTBULB, CATEGORY_SENSOR

logger = logging.getLogger(__name__)


class DemoLightBulb(Accessory):
    """Eine virtuelle, dimmbare Lampe.

    In der Apple-Home-App erscheint sie als schaltbare und dimmbare Leuchte.
    Ein- und Ausschalten sowie Helligkeitsänderungen werden hier nur geloggt;
    an dieser Stelle würde man in einer echten Integration die Hardware
    ansteuern.
    """

    category = CATEGORY_LIGHTBULB

    def __init__(self, *args, **kwargs) -> None:
        super().__init__(*args, **kwargs)

        serv_light = self.add_preload_service("Lightbulb", chars=["On", "Brightness"])
        self.char_on = serv_light.configure_char("On", setter_callback=self.set_on)
        self.char_brightness = serv_light.configure_char(
            "Brightness", setter_callback=self.set_brightness
        )

    def set_on(self, value: int) -> None:
        """Wird von Apple Home aufgerufen, wenn die Lampe (aus)geschaltet wird."""
        logger.info("Lampe %s", "AN" if value else "AUS")

    def set_brightness(self, value: int) -> None:
        """Wird von Apple Home mit der neuen Helligkeit (0–100 %) aufgerufen."""
        logger.info("Lampen-Helligkeit: %s%%", value)


class DemoTemperatureSensor(Accessory):
    """Ein virtueller Temperatursensor.

    Liefert alle paar Sekunden einen simulierten Messwert. In der Apple-Home-App
    erscheint der aktuelle Wert als Nur-Lese-Sensor.
    """

    category = CATEGORY_SENSOR

    def __init__(self, *args, **kwargs) -> None:
        super().__init__(*args, **kwargs)

        serv_temp = self.add_preload_service("TemperatureSensor")
        self.char_temp = serv_temp.configure_char("CurrentTemperature")

    @Accessory.run_at_interval(3)
    async def run(self) -> None:
        """Aktualisiert den Messwert regelmäßig (hier: Zufallswert 18–26 °C)."""
        temperature = round(random.uniform(18.0, 26.0), 1)
        self.char_temp.set_value(temperature)
        logger.debug("Simulierte Temperatur: %s °C", temperature)
