Framework Laptop 12 Expansion Card mockup models

Files in the bundle
- Ten STL mockups, one per concept.
- framework12_expansion_mockups.scad, the editable OpenSCAD source.

Envelope and shared interface
Every STL is within 38 x 30 x 6.8 mm (the published 38 x 7 x 30 mm envelope),
including the visible USB-C male plug. The outer shell is 32 x 30 x 6.8 mm;
the plug uses the remaining 6 mm of overall length. Both long sides include
visible sliding-rail channels. The plug and rails are simplified visual
references, not production-fit geometry. Latch details, PCB, electronics, and
model-specific electrical requirements are not represented.

The shared interface is informed by FrameworkComputer/ExpansionCards,
Mechanical/OpenSCAD/ExpansionCard.scad (Copyright 2021 Nirav Patel / Framework
Computer LLC, CC BY 4.0). This source is modified and simplified here.
https://github.com/FrameworkComputer/ExpansionCards/blob/main/Mechanical/OpenSCAD/ExpansionCard.scad

Concepts
01 stylus_tip_dock.stl — tip cradle; not a full-length stylus holder
02 usb_receiver_dock.stl — recessed nano-receiver bay
03 dual_usb_a_hub.stl — two USB-A receptacles on the exposed end
04 serial_debug.stl — USB-C receptacle and terminal wells
05 gpio_maker.stl — six GPIO contacts on the exposed end
06 nfc_reader.stl — shallow NFC coil pattern
07 usb_c_power_meter.stl — two USB-C receptacles and inset display
08 usb_data_switch.stl — USB-A receptacle and sliding control
09 status_display.stl — display window on the exposed end
10 usb_c_port_guard.stl — USB-C receptacle with sliding guard

OpenSCAD export example
openscad -o 01_stylus_tip_dock.stl -D model_id=1 framework12_expansion_mockups.scad

Set model_id to 1 through 10 for the other models. The supplied STL files were
generated from this source. The HTML preview fetches the selected binary STL
from the models/stl/ directory in the repository.
