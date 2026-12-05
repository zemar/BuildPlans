/*
  Drawer 553 x 526, revision 2 -- all dimensions in millimeters.

  Outside footprints stay fixed to the fitted layout. Bins #3..6 extend to
  the front, and #7 occupies the remaining rear space. Height is
  65 mm outside / 63 mm above the floor. All inside and outside plan-view
  corners have a 3 mm radius. Both top rim edges have a 0.8 mm roundover;
  bottom edges stay flat. Height and dimensions below the rim are unchanged.

  This layout uses
  2 mm walls, 0.2 mm between bins, and 1 mm clearance at each drawer edge.
  The thicker walls grow inward: each internal plan dimension is 2 mm smaller
  than the previous 1 mm-wall version. Bin #7 is L-shaped: its main clear
  rectangle is 214.8 x 147.8 mm, with a shallow forward return.

  Preview labels and the drawer outline are not exported as solids.

  Bins #1..6 are split at their long-axis midpoint for a 325 x 320 mm plate.
  Each has three floor dovetails and a vertical dovetail on each side wall.
  Lower half B vertically onto half A; all joints engage in one direction.
  Side walls are reinforced inward to 8 mm locally at the seam. The original
  outside footprint and clear dimensions away from these pads are unchanged.
  Joints use 0.25 mm clearance per XY mating face, with a 0.2 mm body seam.
  Side sockets have a 1.8 mm roof; the 63 mm male rails stop below the rim.

  part = 0 shows the assembled drawer. Select part 1..7 and section 1 (A)
  or 2 (B) to export a printable half, floor down at the origin. Bin #7 stays
  whole. section = 0 shows the assembled selected bin, NOT one print object.
  There are 13 printable pieces in total. No external libraries are required.

  CLI renders/checks should write their console output to the sidecar
  drawer_553x526_2.log beside this file.
*/

/* [Drawer and bins] */
drawer_width = 553;
drawer_depth = 526;
edge_clearance = 1;
bin_height = 65;
wall = 2;
floor_thickness = 2;
corner_radius = 3;
top_edge_radius = 0.8;
bin_gap = 0.2;

/* [View and export] */
part = 0;                         // [0:7]
section = 1;                      // [0:Assembled preview, 1:Half A or whole bin 7, 2:Half B]
show_labels = true;
show_drawer_outline = true;
// Preview-only vertical separation, useful for seeing the mating features.
assembly_lift = 0;                 // [0:5:90]

/* [Dovetail joints] */
plate_width = 325;
plate_depth = 320;
joint_clearance = 0.25;
seam_gap = 0.2;
joint_projection = 8;
joint_corner_radius = 0.4;
floor_key_neck = 8;
floor_key_head = 12;
side_pad_thickness = 8;
side_pad_length = 32;
side_key_neck = 3;
side_key_head = 5;
side_roof = 2;
vertical_clearance = 0.2;

/* [Hidden] */
$fn = $preview ? 40 : 96;
profile_segments = max(8, ceil($fn/4));
rim_segments = $preview ? 8 : 16;
eps = 0.01;
usable_width = drawer_width - 2 * edge_clearance;
usable_depth = drawer_depth - 2 * edge_clearance;
rear_x = 332.2;
rear_y = 362;
// Outside dimensions are held fixed when changing wall thickness.
bin_1_outer_length = 372;
bin_1_outer_width = 142;
bin_2_outer_length = 332;
bin_2_outer_width = 162;
extended_outer_width = 102;
extended_inner_length = rear_y - bin_gap - 2 * wall;
extended_inner_width = extended_outer_width - 2 * wall;
rear_inner_length = usable_width - rear_x - 2 * wall;
rear_inner_width = usable_depth - rear_y - 2 * wall;
// The notch follows #1's rounded rear-left corner with the same 3 mm radius.
notch_width = 409 - rear_x - bin_gap;
notch_depth = bin_1_outer_length + bin_gap - rear_y;

// [Label, internal long side, internal short side]. For #7 these dimensions
// describe its inside bounding box; the front-right notch is excluded.
bins = [
    [str(bin_1_outer_length-2*wall, " x ", bin_1_outer_width-2*wall),
     bin_1_outer_length-2*wall, bin_1_outer_width-2*wall],
    [str(bin_2_outer_length-2*wall, " x ", bin_2_outer_width-2*wall),
     bin_2_outer_length-2*wall, bin_2_outer_width-2*wall],
    [str(extended_inner_length, " x ", extended_inner_width, " #1"),
     extended_inner_length, extended_inner_width],
    [str(extended_inner_length, " x ", extended_inner_width, " #2"),
     extended_inner_length, extended_inner_width],
    [str(extended_inner_length, " x ", extended_inner_width, " #3"),
     extended_inner_length, extended_inner_width],
    [str(extended_inner_length, " x ", extended_inner_width, " #4"),
     extended_inner_length, extended_inner_width],
    [str(rear_inner_length, " x ", rear_inner_width-notch_depth, " + return"),
     rear_inner_length, rear_inner_width]
];

// [X, Y within the inset usable footprint, rotate 90 degrees].
// The front of the drawer is Y = 0. Coordinates are fixed to this design;
// layout assertions below catch changes that would break fit or clearance.
placements = [
    [409,    0,   true],
    [0,    362,   false],
    [0,      0,   true],
    [102.2,  0,   true],
    [204.4,  0,   true],
    [306.6,  0,   true],
    [rear_x,rear_y,false]
];

function outside_length(i) = bins[i][1] + 2 * wall;
function outside_width(i) = bins[i][2] + 2 * wall;
// Rectangular bins use native X for the long axis. The smaller stepped bin
// fits without a cut. Both allowed plate orientations are checked.
function fits_plate(length, width) =
    (length <= plate_width && width <= plate_depth) ||
    (width <= plate_width && length <= plate_depth);
function needs_split(i) = !fits_plate(outside_length(i), outside_width(i));
function split_x(i) = outside_length(i)/2;
function half_length(i, half) = half == 1
    ? split_x(i)+joint_projection : split_x(i)-seam_gap/2;
function floor_key_centers(i) = [for (fraction=[0.25, 0.5, 0.75])
    outside_width(i)*fraction];
function placed_width(i) = placements[i][2] ? outside_width(i) : outside_length(i);
function placed_depth(i) = placements[i][2] ? outside_length(i) : outside_width(i);
function rectangles_separated(i, j) =
    placements[i][0] + placed_width(i) + bin_gap <= placements[j][0] + eps ||
    placements[j][0] + placed_width(j) + bin_gap <= placements[i][0] + eps ||
    placements[i][1] + placed_depth(i) + bin_gap <= placements[j][1] + eps ||
    placements[j][1] + placed_depth(j) + bin_gap <= placements[i][1] + eps;
// #7's bounding box overlaps #1, but its rounded notch contains #1's back
// corner with the same radius and 0.2 mm clearance in both X and Y.
function notch_clears_bin_1() =
    placements[0][0] >= rear_x + notch_width + bin_gap - eps &&
    placements[0][1] + placed_depth(0) + bin_gap <= rear_y + notch_depth + eps;
function separated(i, j) =
    (i == 0 && j == 6) || (i == 6 && j == 0)
    ? notch_clears_bin_1() : rectangles_separated(i, j);

assert(part >= 0 && part <= len(bins) && part == floor(part), "part must be 0..7");
assert(section >= 0 && section <= 2 && section == floor(section),
       "section must be 0 (assembled), 1 (A), or 2 (B)");
assert(wall > 0 && floor_thickness > 0 && floor_thickness < bin_height);
assert(corner_radius > 0 && edge_clearance >= 0 && bin_gap >= 0);
assert(top_edge_radius >= 0 && top_edge_radius < wall/2,
       "Top edge radius must be less than half the wall thickness");
assert(top_edge_radius < corner_radius && top_edge_radius < bin_height-floor_thickness);
assert(len(bins) == len(placements));
assert(notch_width > 2*corner_radius && notch_depth > 2*corner_radius);
assert(rear_inner_width-notch_depth >= 120 && rear_inner_length >= 200);
assert(joint_clearance > 0 && seam_gap > 0 && joint_projection > 0);
assert(side_pad_thickness > side_key_head+2*joint_clearance+2,
       "Dovetail socket needs at least 1 mm retaining cheeks");
assert(side_pad_length/2 > joint_projection+joint_clearance+corner_radius);
assert(side_key_head > side_key_neck && floor_key_head > floor_key_neck);
assert(side_roof > vertical_clearance && side_roof < bin_height-floor_thickness);
assert(joint_corner_radius > 0 && joint_corner_radius < side_key_neck/2);
for (i = [0:len(bins)-1]) {
    assert(min(bins[i][1], bins[i][2]) >= 2 * corner_radius,
           str("Corner radius is too large for ", bins[i][0]));
    assert(placements[i][0] >= 0 && placements[i][1] >= 0);
    assert(placements[i][0] + placed_width(i) <= usable_width + eps,
           str("Bin exceeds drawer width: ", bins[i][0]));
    assert(placements[i][1] + placed_depth(i) <= usable_depth + eps,
           str("Bin exceeds drawer depth: ", bins[i][0]));
    if (i < len(bins)-1)
        for (j = [i+1:len(bins)-1])
            assert(separated(i, j), str("Bins collide: ", bins[i][0], " / ", bins[j][0]));
    echo(part=i+1, name=bins[i][0],
         inside=[bins[i][1], bins[i][2], bin_height-floor_thickness],
         outside=[outside_length(i), outside_width(i), bin_height],
         shape=i == 6 ? "stepped" : "rectangular");
    if (i == 6)
        echo(main_clear_rectangle=[rear_inner_length, rear_inner_width-notch_depth],
             return_depth=notch_depth);
    if (needs_split(i)) {
        assert(i != 6, "The stepped bin must fit whole; redesign before splitting it");
        assert(fits_plate(half_length(i,1), outside_width(i)) &&
               fits_plate(half_length(i,2), outside_width(i)),
               str("Split halves still exceed plate: bin ", i+1));
        assert(outside_width(i)/4-floor_key_head/2-joint_clearance >
               side_pad_thickness+wall, "Floor key collides with side housing");
        echo(split_bin=i+1, midpoint=split_x(i),
             half_A=[half_length(i,1), outside_width(i), bin_height],
             half_B=[half_length(i,2), outside_width(i), bin_height],
             floor_dovetails=3, side_dovetails=2);
    }
}
echo(drawer=[drawer_width, drawer_depth], usable=[usable_width, usable_depth],
     wall=wall, floor=floor_thickness, plan_corner_radius=corner_radius,
     top_edge_radius=top_edge_radius);
echo(plate=[plate_width, plate_depth],
     printable_pieces=len(bins)+len([for (i=[0:len(bins)-1]) if (needs_split(i)) i]),
     joint_XY_clearance_per_face=joint_clearance, body_seam=seam_gap,
     local_side_wall_thickness=side_pad_thickness,
     assembly="Lower B vertically onto A; floors aligned on a flat surface");

// Counterclockwise plan boundary, expressed as circular corner arcs. The
// re-entrant corner of #7 runs clockwise; it must stay concave during rounding.
function plan_arcs(i, inside=false) =
    let(length=inside ? bins[i][1] : outside_length(i),
        width=inside ? bins[i][2] : outside_width(i),
        leg=notch_width-(inside ? 2*wall : 0), r=corner_radius)
    i == 6 ? [
        [r, r, 180, 270],
        [leg-r, r, 270, 360],
        [leg+r, notch_depth-r, 180, 90],
        [length-r, notch_depth+r, 270, 360],
        [length-r, width-r, 0, 90],
        [r, width-r, 90, 180]
    ] : [
        [r, r, 180, 270],
        [length-r, r, 270, 360],
        [length-r, width-r, 0, 90],
        [r, width-r, 90, 180]
    ];

// A positive rim offset insets the outside and opens the inside. Corner arc
// centers remain fixed; concave arcs change radius in the opposite direction.
function outline_points(i, inside=false, rim_offset=0) =
    let(origin=inside ? wall : 0, delta=inside ? rim_offset : -rim_offset)
    [for (arc=plan_arcs(i, inside)) for (j=[0:profile_segments])
        let(angle=arc[2]+(arc[3]-arc[2])*j/profile_segments,
            radius=corner_radius+(arc[3] > arc[2] ? delta : -delta))
        [origin+arc[0]+radius*cos(angle), origin+arc[1]+radius*sin(angle)]];

function rim_vertex(layer, inside, vertex, count) =
    layer*2*count+(inside ? count : 0)+(vertex % count);
function reverse_face(face) = [for (i=[len(face)-1:-1:0]) face[i]];

module bin(i) {
    r = top_edge_radius;
    count = len(outline_points(i));
    segments = r > 0 ? rim_segments : 0;
    layers = segments+2;
    // One continuous solid describes the floor, straight walls, and rim.
    // This avoids slivers where an extruded polygon's rounded coordinates
    // would otherwise meet the analytic rim at STL's float precision.
    points = [for (layer=[0:layers-1])
        let(angle=layer == 0 || segments == 0 ? 0 : 90*(layer-1)/segments,
            inset=layer == 0 ? 0 : r*(1-cos(angle)))
        for (inside=[false, true])
            let(z=layer == 0 ? (inside ? floor_thickness : 0)
                             : bin_height-r+r*sin(angle))
            for (p=outline_points(i, inside, inset)) [p[0], p[1], z]];
    right_hand_faces = concat(
        [for (k=[0:layers-2]) for (j=[0:count-1])
            [rim_vertex(k,false,j,count), rim_vertex(k,false,j+1,count),
             rim_vertex(k+1,false,j+1,count), rim_vertex(k+1,false,j,count)]],
        [for (k=[0:layers-2]) for (j=[0:count-1])
            [rim_vertex(k,true,j+1,count), rim_vertex(k,true,j,count),
             rim_vertex(k+1,true,j,count), rim_vertex(k+1,true,j+1,count)]],
        [[for (j=[count-1:-1:0]) rim_vertex(0,false,j,count)]],
        [[for (j=[0:count-1]) rim_vertex(0,true,j,count)]],
        [for (j=[0:count-1])
            [rim_vertex(layers-1,false,j,count), rim_vertex(layers-1,false,j+1,count),
             rim_vertex(layers-1,true,j+1,count), rim_vertex(layers-1,true,j,count)]]
    );
    // OpenSCAD polyhedron faces use clockwise order viewed from outside.
    polyhedron(points=points, faces=[for (face=right_hand_faces) reverse_face(face)],
               convexity=10);
}

// Solid local wall pads, with the same rounded plan corners and top edges
// as the bin. They grow into the cavity, never outside the fitted footprint.
function pad_points(inset=0) =
    [for (arc=[
        [corner_radius, corner_radius, 180, 270],
        [side_pad_length-corner_radius, corner_radius, 270, 360],
        [side_pad_length-corner_radius, side_pad_thickness-corner_radius, 0, 90],
        [corner_radius, side_pad_thickness-corner_radius, 90, 180]
    ]) for (j=[0:profile_segments])
        let(angle=arc[2]+(arc[3]-arc[2])*j/profile_segments,
            radius=corner_radius-inset)
            [arc[0]+radius*cos(angle), arc[1]+radius*sin(angle)]];

module side_pad() {
    count = len(pad_points());
    layers = rim_segments+2;
    r = top_edge_radius;
    points = [for (layer=[0:layers-1])
        let(angle=layer == 0 ? 0 : 90*(layer-1)/rim_segments,
            inset=r*(1-cos(angle)),
            z=layer == 0 ? 0 : bin_height-r+r*sin(angle))
            for (p=pad_points(inset)) [p[0], p[1], z]];
    // Bottom is counterclockwise viewed from above (outward is down).
    // Upper faces use the opposite winding to point up.
    faces = concat(
        [[for (j=[0:count-1]) j]],
        [for (k=[0:layers-2]) for (j=[0:count-1])
            [k*count+j, (k+1)*count+j,
             (k+1)*count+(j+1)%count, k*count+(j+1)%count]],
        [[for (j=[count-1:-1:0]) (layers-1)*count+j]]
    );
    if (r > 0)
        polyhedron(points=points, faces=faces, convexity=10);
    else
        linear_extrude(height=bin_height) polygon(points=pad_points());
}

module reinforced_bin(i) {
    union() {
        bin(i);
        for (y=[0, outside_width(i)-side_pad_thickness])
            translate([split_x(i)-side_pad_length/2, y, 0]) side_pad();
    }
}

// Rounded XY dovetail: its head widens away from the seam. The root overlaps
// A by 3 mm. The identical outline, offset for fit, cuts the socket in B.
// Extruding all keys in Z gives every joint the same insertion direction.
module dovetail_outline(neck, head) {
    offset(r=joint_corner_radius)
        offset(delta=-joint_corner_radius)
            polygon(points=[[-3,-neck/2], [0,-neck/2],
                            [joint_projection,-head/2],
                            [joint_projection,head/2],
                            [0,neck/2], [-3,neck/2]]);
}

module joint_keys(i, socket=false) {
    for (y=floor_key_centers(i))
        translate([split_x(i), y, socket ? -eps : 0])
            linear_extrude(height=floor_thickness+(socket ? 2*eps : 0))
                offset(delta=socket ? joint_clearance : 0)
                    dovetail_outline(floor_key_neck, floor_key_head);
    for (y=[side_pad_thickness/2, outside_width(i)-side_pad_thickness/2])
        translate([split_x(i), y, socket ? -eps : 0])
            linear_extrude(height=bin_height-side_roof+
                (socket ? vertical_clearance+eps : 0))
                offset(delta=socket ? joint_clearance : 0)
                    dovetail_outline(side_key_neck, side_key_head);
}

// A owns all male keys. B has open-bottom vertical sockets with a short roof
// below the rounded rim. Its roof bridges approximately 5.5 mm. Both halves
// print upright, and the floor tabs are fully supported by the build plate.
module bin_half(i, half) {
    if (half == 1) {
        union() {
            intersection() {
                reinforced_bin(i);
                translate([-eps,-eps,-eps])
                    cube([split_x(i)-seam_gap/2+eps,
                          outside_width(i)+2*eps, bin_height+2*eps]);
            }
            joint_keys(i);
        }
    } else {
        difference() {
            intersection() {
                reinforced_bin(i);
                translate([split_x(i)+seam_gap/2,-eps,-eps])
                    cube([outside_length(i), outside_width(i)+2*eps,
                          bin_height+2*eps]);
            }
            joint_keys(i, socket=true);
        }
    }
}

module assembled_bin(i) {
    if (needs_split(i)) {
        color([0.40, 0.25, 0.14]) bin_half(i,1);
        color([0.52, 0.34, 0.20])
            translate([0,0,$preview ? assembly_lift : 0]) bin_half(i,2);
    } else {
        color([0.40, 0.25, 0.14]) bin(i);
    }
}

module oriented_bin(i) {
    if (placements[i][2])
        translate([outside_width(i), 0, 0]) rotate([0, 0, 90]) assembled_bin(i);
    else
        assembled_bin(i);
}

module preview_label(i) {
    translate([edge_clearance+placements[i][0]+placed_width(i)/2,
               edge_clearance+placements[i][1]+placed_depth(i)/2,
               bin_height+0.15])
        rotate([0, 0, placements[i][2] ? 90 : 0])
            color([0.97, 0.96, 0.91])
                linear_extrude(height=0.1)
                    text(str(i+1, ": ", bins[i][0]), size=6.5,
                         font="Arial:style=Bold", halign="center", valign="center");
}

module drawer_outline() {
    color([0.45, 0.45, 0.45, 0.8])
        translate([-0.5, -0.5, -0.5])
            linear_extrude(height=0.2)
                difference() {
                    square([drawer_width+1, drawer_depth+1]);
                    translate([0.5, 0.5]) square([drawer_width, drawer_depth]);
                }
    color([0.15, 0.15, 0.15])
        translate([drawer_width/2, -12, 0])
            linear_extrude(height=0.1)
                text("FRONT -- drawer 553 x 526 mm", size=7,
                     font="Arial", halign="center", valign="center");
}

if (part == 0) {
    for (i = [0:len(bins)-1]) {
        translate([edge_clearance+placements[i][0],
                   edge_clearance+placements[i][1], 0]) oriented_bin(i);
        if ($preview && show_labels) preview_label(i);
    }
    if ($preview && show_drawer_outline) drawer_outline();
} else {
    // Printable sections are upright at (0,0,0), independent of drawer position.
    i = part-1;
    if (!needs_split(i)) {
        color([0.40, 0.25, 0.14]) bin(i);
    } else if (section == 0) {
        assembled_bin(i);
    } else {
        color([0.40, 0.25, 0.14])
            translate([section == 2 ? -split_x(i)-seam_gap/2 : 0, 0, 0])
                bin_half(i,section);
    }
}
