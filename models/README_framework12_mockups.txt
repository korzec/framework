Framework Laptop 12 Expansion Card mockup models

Files in the bundle
- Ten STL mockups, one per concept.
- framework12_expansion_mockups.scad, the editable OpenSCAD source.

Envelope
Each STL is designed within a 38 x 30 x 7 mm bounding box. This follows the
published outer dimensions of a Framework USB-A Expansion Card (38 x 7 x 30 mm).
The rough mockups omit the exact USB-C connector geometry, card latch details,
PCB, internal components, and model-specific electrical requirements. They are
concept geometry, not installable or functional expansion cards.

The stylus concept is a small tip dock; a full Framework Stylus is too long to
fit within the card envelope. The USB receiver concept is shown as a recessed
storage bay. Port openings and display/switch features are recessed or flush.

Concepts
01 stylus_tip_dock.stl
02 usb_receiver_dock.stl
03 dual_usb_a_hub.stl
04 serial_debug.stl
05 gpio_maker.stl
06 nfc_reader.stl
07 usb_c_power_meter.stl
08 usb_data_switch.stl
09 status_display.stl
10 usb_c_port_guard.stl

OpenSCAD export example
openscad -o 01_stylus_tip_dock.stl -D model_id=1 framework12_expansion_mockups.scad

Set model_id to 1 through 10 for the other models. The supplied STL files have
already been generated from the source.
