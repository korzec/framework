// Framework Laptop 12 Expansion Card concept mockups
// Each selected model fits within a 38 x 30 x 7 mm bounding box.
// Rough visual/fit envelope only: not a functional electrical design and not
// a replacement for Framework's latch, connector, PCB, or slot-interface CAD.
// Export one model at a time with OpenSCAD -D model_id=1..10.

card_x = 38;
card_y = 30;
card_z = 7;
corner_r = 1.2;
model_id = 1;

module card_body() {
    hull() {
        for (x = [corner_r, card_x-corner_r])
            for (y = [corner_r, card_y-corner_r])
                translate([x, y, 0]) cylinder(h=card_z, r=corner_r, $fn=32);
    }
}

// Rectangular recess into the front-facing y=0 face.
module front_recess(x, z, w, h, depth=2.0) {
    translate([x-w/2, -0.02, z-h/2]) cube([w, depth+0.02, h]);
}

// Rounded slot recess into the top z=7 face.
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

module model_cutouts(id) {
    if (id == 1) {
        // Stylus tip dock: a small recessed cradle, not a full-length stylus.
        top_pill(19, 15, 11, 4.4, 1.25);
        top_pill(19, 15, 5.2, 2.3, 1.55);
    } else if (id == 2) {
        // Enclosed nano-receiver bay with a shallow flush hatch outline.
        top_rect(19, 15, 15.0, 11.0, 0.75);
        top_rect(19, 15, 12.2, 4.4, 1.65);
        top_rect(19, 20.6, 8.2, 0.45, 0.95);
    } else if (id == 3) {
        // Two flush USB-A receptacle openings on the user-facing edge.
        front_recess(10.5, 3.5, 11.2, 4.25, 2.6);
        front_recess(27.5, 3.5, 11.2, 4.25, 2.6);
    } else if (id == 4) {
        // Serial debug: recessed USB-C-like opening plus three terminal wells.
        front_recess(12.5, 3.5, 8.0, 3.3, 2.4);
        for (x = [22.0, 27.0, 32.0]) front_recess(x, 3.5, 2.6, 1.8, 1.7);
        top_rect(27.0, 15.0, 13.0, 0.55, 0.25);
    } else if (id == 5) {
        // GPIO maker: six recessed contact wells and one recessed connector bay.
        for (x = [7.0, 10.7, 14.4, 18.1, 21.8, 25.5])
            front_recess(x, 3.5, 2.25, 2.0, 1.3);
        front_recess(32.0, 3.5, 5.0, 3.1, 1.5);
    } else if (id == 6) {
        // Flush NFC coil marking represented as a shallow annular groove.
        top_ring(19, 15, 8.6, 7.9, 0.32);
        top_ring(19, 15, 6.3, 5.8, 0.32);
        top_ring(19, 15, 4.4, 4.0, 0.32);
    } else if (id == 7) {
        // USB-C power meter: two recessed ports and an inset display window.
        front_recess(6.6, 3.5, 7.7, 3.2, 2.5);
        front_recess(31.4, 3.5, 7.7, 3.2, 2.5);
        front_recess(19.0, 3.5, 12.2, 4.0, 0.65);
    } else if (id == 8) {
        // USB data switch: recessed port and a flush, recessed slider track.
        front_recess(10.0, 3.5, 11.2, 4.25, 2.6);
        top_rect(27.0, 15.0, 10.0, 4.0, 0.75);
        top_rect(27.0, 15.0, 4.0, 1.8, 1.15);
    } else if (id == 9) {
        // Status display window, inset into the front face.
        front_recess(19.0, 3.5, 20.0, 4.5, 0.7);
        front_recess(19.0, 3.5, 16.6, 2.6, 0.9);
    } else if (id == 10) {
        // USB-C port guard with a recessed flush shutter/slider track.
        front_recess(10.0, 3.5, 8.2, 3.4, 2.3);
        top_rect(25.8, 15.0, 12.0, 5.0, 0.7);
        top_rect(25.8, 15.0, 6.0, 2.8, 1.05);
    }
}

module expansion_mockup(id) {
    difference() {
        card_body();
        model_cutouts(id);
    }
}

expansion_mockup(model_id);
