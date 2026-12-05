// PETG twin-pole storage clip. All dimensions are millimeters.
// Matches polesawclip.py: 50 mm clear gap between 30.9 mm poles.
// Print with the pole axes vertical (as modeled), no supports.
// Bambu H2D starting settings: PETG, 0.20 mm layers, 5 walls,
// 5 top/bottom layers, 30% gyroid; brim if needed.
// Fit-test first. Bundles poles; does not replace the saw's hanger.
// Set clip_length = 20 for a short fit test; full length is stiffer.
// CLI logging: openscad -o /tmp/polesawclip.stl polesawclip.scad \
//             > polesawclip.scad.log 2>&1

pole_diameter = 30.9;
diametral_clearance = 0.4;  // 0.20 mm per side
pole_surface_gap = 50;
clip_length = 100;
wall = 2.6;
bridge_thickness = 8;
lip_angle = 32;            // Degrees from +X; 244 degree wrap

$fn = 180;
arc_steps = 180;
center_spacing = pole_diameter + pole_surface_gap;
inner_radius = (pole_diameter + diametral_clearance) / 2;
outer_radius = inner_radius + wall;
middle_radius = inner_radius + wall / 2;
arc_start = 180 - lip_angle;
arc_sweep = 180 + 2 * lip_angle;
bridge_end = center_spacing / 2 - middle_radius;
throat = 2 * (middle_radius * cos(lip_angle) - wall / 2);

assert(pole_diameter > 0 && diametral_clearance >= 0);
assert(clip_length > 0 && wall > 0);
assert(lip_angle > 0 && lip_angle < 60);
assert(center_spacing > 2 * outer_radius);
assert(bridge_thickness > 0 && bridge_thickness < inner_radius);
assert(sqrt(pow(middle_radius, 2) + pow(bridge_thickness / 2, 2))
       < outer_radius, "Bridge must overlap both sleeves.");

echo(material = "PETG", length_mm = clip_length,
     pole_diameter_mm = pole_diameter,
     bore_diameter_mm = 2 * inner_radius,
     pole_surface_gap_mm = pole_surface_gap,
     center_spacing_mm = center_spacing,
     snap_throat_mm = throat,
     overall_width_mm = center_spacing + 2 * outer_radius);

function polar(r, a) = [r * cos(a), r * sin(a)];

module rounded_sleeve_section() {
    union() {
        polygon(points = concat(
            [for (i = [0 : arc_steps])
                polar(outer_radius, arc_start + arc_sweep * i / arc_steps)],
            [for (i = [arc_steps : -1 : 0])
                polar(inner_radius, arc_start + arc_sweep * i / arc_steps)]
        ));
        // Circles overlap the annular sector and give tangent semicircular tips.
        for (angle = [lip_angle, 180 - lip_angle])
            translate(polar(middle_radius, angle)) circle(r = wall / 2);
    }
}

module polesawclip() {
    linear_extrude(height = clip_length, convexity = 10)
        union() {
            for (cx = [-center_spacing / 2, center_spacing / 2])
                translate([cx, 0]) rounded_sleeve_section();
            square([2 * bridge_end, bridge_thickness], center = true);
        }
}

color("grey") polesawclip();
