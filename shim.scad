// ============================================================
//  Parametric Square Shim
//  Default: 22 mm x 22 mm x 2.0 mm
//  All units are millimetres.
// ============================================================

/* [Size] */
// Length along X (mm)
shim_length    = 22;    // [1:0.5:200]
// Width along Y (mm)
shim_width     = 22;    // [1:0.5:200]
// Thickness along Z (mm)  <-- the main one to change
shim_thickness = 2.0;   // [0.1:0.05:20]

/* [Options] */
// Corner radius (0 = sharp square corners)
corner_radius  = 0;     // [0:0.25:10]
// Diameter of an optional centre hole (0 = no hole)
hole_diameter  = 0;     // [0:0.5:50]
// Centre the shim on the origin (true) or put a corner at 0,0 (false)
center_part    = true;

/* [Hidden] */
$fn = 64;   // smoothness of curves (rounded corners / hole)

// ------------------------------------------------------------
module shim_outline() {
    if (corner_radius > 0) {
        r = min(corner_radius, shim_length/2 - 0.01, shim_width/2 - 0.01);
        offset(r = r)
            square([shim_length - 2*r, shim_width - 2*r], center = true);
    } else {
        square([shim_length, shim_width], center = true);
    }
}

module shim() {
    linear_extrude(height = shim_thickness)
        difference() {
            shim_outline();
            if (hole_diameter > 0) circle(d = hole_diameter);
        }
}

// ------------------------------------------------------------
if (center_part) {
    shim();
} else {
    translate([shim_length/2, shim_width/2, 0]) shim();
}

echo(str("Shim: ", shim_length, " x ", shim_width, " x ", shim_thickness, " mm"));
