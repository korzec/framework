// Framework Laptop 12 Expansion Card concept mockups
// All geometry fits within the published 38 x 30 x 7 mm external envelope.
// Coordinate system: USB-C plug at x=0, exposed I/O face at x=38.
//
// The shared plug and side-rail layout are simplified visual references based
// on FrameworkComputer/ExpansionCards, Mechanical/OpenSCAD/ExpansionCard.scad
// (Copyright 2021 Nirav Patel / Framework Computer LLC, CC BY 4.0).
// This file changes and simplifies that design; it is not exact production CAD.
// Export one model at a time with OpenSCAD -D model_id=1..10.

card_x = 38;
card_y = 30;
card_z = 6.8;
plug_end_x = 6;
corner_r = 1.0;
model_id = 1;

module card_body() {
    hull() {
        for (x = [plug_end_x+corner_r, card_x-corner_r])
            for (y = [corner_r, card_y-corner_r])
                translate([x, y, 0]) cylinder(h=card_z, r=corner_r, $fn=32);
    }
}

// Recess into the exposed I/O face at x=38. y is across card width.
module front_recess(y, z, w, h, depth=2.0) {
    translate([card_x-depth-0.02, y-w/2, z-h/2])
        cube([depth+0.04, w, h]);
}

// Rounded slot recess into the top face.
module top_pill(x, y, length, width, depth=1.1) {
    hull() {
        translate([x-length/2+width/2, y, card_z-depth])
            cylinder(h=depth+0.02, r=width/2, $fn=32);
        translate([x+length/2-width/2, y, card_z-depth])
            cylinder(h=depth+0.02, r=width/2, $fn=32);
    }
}

module top_rect(x, y, length, width, depth=1.0) {
    translate([x-length/2, y-width/2, card_z-depth])
        cube([length, width, depth+0.02]);
}

module top_ring(x, y, outer_r, inner_r, depth=0.35) {
    translate([x, y, card_z-depth])
        difference() {
            cylinder(h=depth+0.02, r=outer_r, $fn=64);
            translate([0,0,-0.01]) cylinder(h=depth+0.04, r=inner_r, $fn=64);
        }
}

// Small raised slider inside a recessed track, kept below the 6.8 mm top limit.
module slider_pad(x, y, length, width, height=0.52) {
    hull() {
        translate([x-length/2+width/2, y, card_z-height])
            cylinder(h=height, r=width/2, $fn=32);
        translate([x+length/2-width/2, y, card_z-height])
            cylinder(h=height, r=width/2, $fn=32);
    }
}

// A continuous shallow channel on both long sides makes the insertion rails
// visible in the mockup. The official part uses a more detailed latch profile.
module side_rail_cutouts() {
    rail_start = plug_end_x + 1.4;
    rail_length = card_x - rail_start - 1.4;
    rail_depth = 1.0;
    rail_z = 3.15;
    rail_height = 1.15;
    translate([rail_start, -0.02, rail_z])
        cube([rail_length, rail_depth+0.02, rail_height]);
    translate([rail_start, card_y-rail_depth+0.02, rail_z])
        cube([rail_length, rail_depth+0.02, rail_height]);
}

// Rounded USB-C male plug with an open shell and visible center tongue.
module rounded_x_solid(x0, length, yc, zc, width, height, radius) {
    hull() {
        for (y = [yc-width/2+radius, yc+width/2-radius])
            for (z = [zc-height/2+radius, zc+height/2-radius])
                translate([x0, y, z]) rotate([0,90,0])
                    cylinder(h=length, r=radius, $fn=24);
    }
}

module usb_c_plug() {
    union() {
        difference() {
            rounded_x_solid(0, 6.35, card_y/2, card_z/2, 8.5, 2.4, 0.55);
            rounded_x_solid(-0.02, 5.55, card_y/2, card_z/2, 7.1, 1.35, 0.35);
        }
        translate([0.28, card_y/2-2.75, card_z/2-0.22])
            cube([5.15, 5.5, 0.44]);
    }
}

module model_cutouts(id) {
    if (id == 1) {
        // Stylus tip dock: a small recessed cradle, not a full-length stylus.
        top_pill(22, 15, 12, 4.4, 1.25);
        top_pill(22, 15, 5.2, 2.3, 1.55);
    } else if (id == 2) {
        // Enclosed nano-receiver bay with a shallow flush hatch outline.
        top_rect(22, 15, 15.0, 11.0, 0.75);
        top_rect(22, 15, 12.2, 4.4, 1.65);
        top_rect(22, 20.6, 8.2, 0.45, 0.95);
    } else if (id == 3) {
        // Two USB-A receptacles on the short exposed end face.
        front_recess(8.0, 3.4, 11.2, 4.25, 2.6);
        front_recess(22.0, 3.4, 11.2, 4.25, 2.6);
    } else if (id == 4) {
        // Serial debug: USB-C receptacle plus three top-side terminal wells.
        front_recess(15.0, 3.4, 8.0, 3.3, 2.4);
        for (y = [5.0, 15.0, 25.0]) top_rect(24.0, y, 2.8, 1.8, 1.2);
        top_rect(30.0, 15.0, 10.0, 0.55, 0.25);
    } else if (id == 5) {
        // Six GPIO contacts on the exposed end face.
        for (y = [3.7, 8.2, 12.7, 17.2, 21.7, 26.2])
            front_recess(y, 3.4, 2.15, 2.0, 1.3);
    } else if (id == 6) {
        // Flush NFC coil marking represented as shallow annular grooves.
        top_ring(22, 15, 8.6, 7.9, 0.32);
        top_ring(22, 15, 6.3, 5.8, 0.32);
        top_ring(22, 15, 4.4, 4.0, 0.32);
    } else if (id == 7) {
        // USB-C power meter: two exposed ports and an inset top display.
        front_recess(7.5, 3.4, 7.7, 3.2, 2.5);
        front_recess(22.5, 3.4, 7.7, 3.2, 2.5);
        top_rect(22.0, 15.0, 12.2, 4.0, 0.75);
    } else if (id == 8) {
        // USB data switch with an exposed port and visible sliding control.
        front_recess(15.0, 3.4, 11.2, 4.25, 2.6);
        top_rect(22.0, 15.0, 13.0, 5.8, 0.7);
        top_pill(22.0, 15.0, 10.5, 1.3, 1.0);
    } else if (id == 9) {
        // Status display inset into the exposed end face.
        front_recess(15.0, 3.4, 20.0, 4.5, 0.7);
        front_recess(15.0, 3.4, 16.6, 2.6, 0.9);
    } else if (id == 10) {
        // USB-C port guard with a top-side shutter track and slider.
        front_recess(15.0, 3.4, 8.2, 3.4, 2.3);
        top_rect(22.0, 15.0, 13.0, 5.8, 0.7);
        top_pill(22.0, 15.0, 10.5, 1.3, 1.0);
    }
}

module model_additions(id) {
    if (id == 8 || id == 10)
        slider_pad(18.4, 15.0, 4.4, 3.6, 0.68);
}

module expansion_mockup(id) {
    union() {
        difference() {
            card_body();
            side_rail_cutouts();
            model_cutouts(id);
        }
        usb_c_plug();
        model_additions(id);
    }
}

expansion_mockup(model_id);
