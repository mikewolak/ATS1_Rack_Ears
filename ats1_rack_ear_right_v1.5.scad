// Right Rack Ear for Audio Precision ATS-1 (3RU) - Version 1.5
// L-bracket like the letter "L" extruded (mirrored for right side)
// Long part attaches to ATS-1 side, short part bolts to rack rail
// All measurements in inches, converted to mm

// Constants
inch_to_mm = 25.4;
thickness = 5; // 5mm thick throughout

// Long vertical part (attaches to device side with 2 screws)
long_height = 3 * 1.75 * inch_to_mm; // 3RU height (133.35mm)
long_width = 1.75 * inch_to_mm - 2; // How wide this part is (reduced by 2mm)

// Short horizontal part (sticks out to rack rail)
short_depth = 1.5 * inch_to_mm - 2 - 12; // How far it sticks out to the rack (reduced by 2mm + 12mm = 14mm total)
short_height = 3 * 1.75 * inch_to_mm; // Same height as long part (3RU)

// Device mounting screw holes (2 screws on the long vertical part)
device_screw1_from_top = 1.75 * inch_to_mm;
device_screw2_from_top = device_screw1_from_top + 44.00; // 44.00mm spacing (was 43.60mm)
device_screw_inset = 1.125 * inch_to_mm; // 1.125" from front edge
device_screw_dia = 4.5; // M4 clearance hole

// Rack mounting holes (on the short part that sticks out)
rack_screw_dia = 6.5; // M6 clearance hole
rack_hole_spacing = 15.875; // 5/8" standard rack spacing
rack_holes_from_edge = 0.625 * inch_to_mm; // 5/8" from top/bottom edge
bottom_hole_offset = 0.125 * inch_to_mm; // Bottom pair moved 1/8" lower

// Countersink parameters
countersink_dia = 11; // For M6 flat head screws
countersink_depth = 3.5;

module countersink_hole(dia, height, cs_dia, cs_depth) {
    cylinder(h=height, d=dia, $fn=32);
    translate([0, 0, height - cs_depth])
        cylinder(h=cs_depth + 0.1, d1=dia, d2=cs_dia, $fn=32);
}

module oval_slot(diameter, length, height) {
    // Creates an oval slot by combining two cylinders and a box
    hull() {
        cylinder(h=height, d=diameter, center=true, $fn=32);
        translate([0, length, 0])
            cylinder(h=height, d=diameter, center=true, $fn=32);
    }
}

difference() {
    union() {
        // Long vertical part (attaches to device) - positioned on right
        translate([0, 0, 0])
            cube([long_width, thickness, long_height]);
        
        // Short horizontal part (sticks out toward rack) - at 90 degrees on right side
        translate([long_width - thickness, 0, 0])
            cube([thickness, short_depth, short_height]);
    }
    
    // Device mounting screw holes in the long vertical part
    translate([long_width - device_screw_inset, thickness/2, long_height - device_screw1_from_top])
        rotate([90, 0, 0])
        cylinder(h=thickness*2, d=device_screw_dia, center=true, $fn=32);
    
    translate([long_width - device_screw_inset, thickness/2, long_height - device_screw2_from_top])
        rotate([90, 0, 0])
        cylinder(h=thickness*2, d=device_screw_dia, center=true, $fn=32);
    
    // Rack mounting holes - go straight through the short part
    // Positioned at fixed distance from corner (moved 2mm closer)
    hole_from_corner = 1.5 * inch_to_mm - 0.75 * inch_to_mm - 4 - 2; // 13.05mm from corner
    slot_length = 4; // 4mm elongation for adjustment
    
    // Top hole - now a slot
    translate([long_width - thickness/2, hole_from_corner, short_height - rack_holes_from_edge])
        rotate([0, 90, 0])
        oval_slot(rack_screw_dia, slot_length, thickness*2);
    
    // Second from top - now a slot
    translate([long_width - thickness/2, hole_from_corner, short_height - rack_holes_from_edge - rack_hole_spacing])
        rotate([0, 90, 0])
        oval_slot(rack_screw_dia, slot_length, thickness*2);
    
    // Second from bottom (moved 1/8" lower) - now a slot
    translate([long_width - thickness/2, hole_from_corner, rack_holes_from_edge + rack_hole_spacing - bottom_hole_offset])
        rotate([0, 90, 0])
        oval_slot(rack_screw_dia, slot_length, thickness*2);
    
    // Bottom hole (moved 1/8" lower) - now a slot
    translate([long_width - thickness/2, hole_from_corner, rack_holes_from_edge - bottom_hole_offset])
        rotate([0, 90, 0])
        oval_slot(rack_screw_dia, slot_length, thickness*2);
}

// Optional: Add text label on inside face
translate([long_width/2, thickness + 0.5, long_height/2 + 5])
    rotate([90, 0, 180])
    linear_extrude(height=0.8)
    text("R", size=8, halign="center", valign="center", font="Liberation Sans:style=Bold");

translate([long_width/2, thickness + 0.5, long_height/2 - 5])
    rotate([90, 0, 180])
    linear_extrude(height=0.8)
    text("v1.5", size=5, halign="center", valign="center", font="Liberation Sans");
