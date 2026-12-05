/*
  Drawer 245 x 526 x 65 -- millimeters, self-contained OpenSCAD.

  Three columns run front (Y=0) to back across the 243 x 524 usable area:
    Column 1: long narrow bin (>= 400 x 50 clear) + rear filler bin.
    Column 2: large bin (>= 290 x 110 clear) + medium bin behind it, grown
              to fill the column (>= 200 x 100 clear is enforced).
    Column 3: the remaining width, divided into side_bin_count equal bins.
  Every size and position is derived from the parameters below; runtime
  asserts check the minimums, drawer fit, bin clearances and plate fit.

  Bins are 65 mm high outside / 63 mm clear above 2 mm floors, with 2 mm
  walls, R3 plan corners and R0.8 roundovers on both top edges. Bottom edges
  stay flat. Dimensions quoted as "clear" are internal plan dimensions.

  Any bin longer than the print plate is split at its long-axis midpoint
  and joined with dovetails (same joint as drawer_553x526_2 / 165x526):
  floor dovetails plus a vertical dovetail in each side wall. Half A carries
  the male keys; lower half B straight down onto A. Side walls thicken
  inward to side_pad_thickness over side_pad_length at the seam, so clear
  width there is locally reduced; the outside envelope is unchanged.

  part = 0 shows the layout. part = 1..N gives one bin upright at the origin;
  for split bins, section 1 = half A, 2 = half B, 0 = assembled preview
  (not a print object). Labels and the drawer outline are preview-only.
  No external libraries. Run OpenSCAD outside the sandbox; console only.
*/

/* [Drawer] */
drawer_width = 245;
drawer_depth = 526;
drawer_height = 65;
edge_clearance = 1;
bin_gap = 0.2;

/* [Required bins (minimum clear length x width)] */
long_narrow_inner_length = 400;
long_narrow_inner_width = 50;
large_inner_length = 290;
large_inner_width = 110;
medium_min_inner_length = 200;
medium_min_inner_width = 100;
// Filler bins in the right-hand column.
side_bin_count = 2;               // [1:6]

/* [Bin construction] */
bin_height = 65;
wall = 2;
floor_thickness = 2;
corner_radius = 3;
top_edge_radius = 0.8;

/* [View and export] */
part = 0;                         // [0:10]
section = 1;                      // [0:Assembled preview, 1:Half A, 2:Half B]
show_labels = true;
show_drawer_outline = true;
// Preview-only vertical separation of split halves.
assembly_lift = 0;                // [0:5:90]

/* [Dovetail joints] */
plate_width = 325;                // Bambu H2D
plate_depth = 320;
joint_clearance = 0.25;
seam_gap = 0.2;
joint_projection = 8;
joint_corner_radius = 0.4;
floor_key_neck = 8;
floor_key_head = 12;
// Wide bins get three floor keys, narrower ones a single centered key.
three_floor_keys_min_width = 100;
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
usable_width = drawer_width - 2*edge_clearance;
usable_depth = drawer_depth - 2*edge_clearance;

// Column X positions and outside widths.
col1_x = 0;
col1_w = long_narrow_inner_width + 2*wall;
col2_x = col1_x + col1_w + bin_gap;
col2_w = large_inner_width + 2*wall;
col3_x = col2_x + col2_w + bin_gap;
col3_w = usable_width - col3_x;

// Front-to-back outside depths.
long_narrow_outer = long_narrow_inner_length + 2*wall;
narrow_rear_y = long_narrow_outer + bin_gap;
large_outer = large_inner_length + 2*wall;
medium_y = large_outer + bin_gap;
side_outer = (usable_depth - (side_bin_count-1)*bin_gap)/side_bin_count;

// [Label, clear length (front-back), clear width (left-right), X, Y,
//  required bin?]. X/Y are the bin's outside corner within the usable area.
bins = concat([
    ["Long narrow", long_narrow_inner_length, long_narrow_inner_width,
     col1_x, 0, true],
    ["Narrow rear", usable_depth-narrow_rear_y-2*wall, long_narrow_inner_width,
     col1_x, narrow_rear_y, false],
    ["Large", large_inner_length, large_inner_width, col2_x, 0, true],
    ["Medium", usable_depth-medium_y-2*wall, large_inner_width,
     col2_x, medium_y, true]
], [for (k=[0:side_bin_count-1])
    [str("Side ", k+1), side_outer-2*wall, col3_w-2*wall,
     col3_x, k*(side_outer+bin_gap), false]
]);
medium_index = 3;

function outside_length(i) = bins[i][1] + 2*wall;
function outside_width(i) = bins[i][2] + 2*wall;
function r1(v) = round(v*10)/10;
function fits_plate(length, width) =
    (length <= plate_width && width <= plate_depth) ||
    (width <= plate_width && length <= plate_depth);
function needs_split(i) = !fits_plate(outside_length(i), outside_width(i));
function split_x(i) = outside_length(i)/2;
function half_length(i, half) = half == 1
    ? split_x(i)+joint_projection : split_x(i)-seam_gap/2;
function floor_key_centers(i) =
    outside_width(i) >= three_floor_keys_min_width
        ? [for (f=[0.25, 0.5, 0.75]) outside_width(i)*f]
        : [outside_width(i)/2];
// All bins are placed with their long (length) axis running front to back.
function separated(i,j) =
    bins[i][3]+outside_width(i)+bin_gap <= bins[j][3]+eps ||
    bins[j][3]+outside_width(j)+bin_gap <= bins[i][3]+eps ||
    bins[i][4]+outside_length(i)+bin_gap <= bins[j][4]+eps ||
    bins[j][4]+outside_length(j)+bin_gap <= bins[i][4]+eps;

assert(part >= 0 && part <= len(bins) && part == floor(part),
       str("part must be 0..", len(bins)));
assert(section >= 0 && section <= 2 && section == floor(section),
       "section must be 0 (assembled), 1 (A), or 2 (B)");
assert(side_bin_count >= 1 && side_bin_count == floor(side_bin_count));
assert(bin_height <= drawer_height, "Bins taller than the drawer");
assert(wall > 0 && floor_thickness > 0 && floor_thickness < bin_height);
assert(corner_radius > 0 && edge_clearance >= 0 && bin_gap >= 0);
assert(top_edge_radius >= 0 && top_edge_radius < wall/2);
assert(top_edge_radius < corner_radius && top_edge_radius < bin_height-floor_thickness);
assert(bins[medium_index][1] >= medium_min_inner_length &&
       bins[medium_index][2] >= medium_min_inner_width,
       str("Medium bin below minimum: ", bins[medium_index][1], " x ",
           bins[medium_index][2]));
assert(joint_clearance > 0 && seam_gap > 0 && joint_projection > 0);
assert(side_pad_thickness > side_key_head+2*joint_clearance+2,
       "Dovetail socket needs at least 1 mm retaining cheeks");
assert(side_pad_length/2 > joint_projection+joint_clearance+corner_radius);
assert(side_key_head > side_key_neck && floor_key_head > floor_key_neck);
assert(side_roof > vertical_clearance && side_roof < bin_height-floor_thickness);
assert(joint_corner_radius > 0 && joint_corner_radius < side_key_neck/2);
for (i=[0:len(bins)-1]) {
    assert(min(bins[i][1], bins[i][2]) >= 2*corner_radius,
           str("Insufficient space for ", bins[i][0]));
    assert(bins[i][3] >= -eps && bins[i][4] >= -eps);
    assert(bins[i][3]+outside_width(i) <= usable_width+eps,
           str("Exceeds drawer width: ", bins[i][0]));
    assert(bins[i][4]+outside_length(i) <= usable_depth+eps,
           str("Exceeds drawer depth: ", bins[i][0]));
    if (i < len(bins)-1)
        for (j=[i+1:len(bins)-1])
            assert(separated(i,j), str("Bins collide: ", i+1, " / ", j+1));
    echo(part=i+1, name=bins[i][0], required=bins[i][5],
         inside=[r1(bins[i][1]), r1(bins[i][2]), bin_height-floor_thickness],
         outside=[r1(outside_length(i)), r1(outside_width(i)), bin_height],
         split=needs_split(i));
    if (needs_split(i)) {
        assert(fits_plate(half_length(i,1), outside_width(i)) &&
               fits_plate(half_length(i,2), outside_width(i)),
               str("Split halves exceed plate: bin ", i+1));
        assert(floor_key_centers(i)[0]-floor_key_head/2-joint_clearance >
               side_pad_thickness+wall, "Floor key collides with side pad");
        assert(bins[i][2]-2*(side_pad_thickness-wall) > 2*corner_radius,
               "Side pads close off the seam");
        echo(split_bin=i+1, midpoint=r1(split_x(i)),
             half_A=[r1(half_length(i,1)), outside_width(i), bin_height],
             half_B=[r1(half_length(i,2)), outside_width(i), bin_height],
             floor_dovetails=len(floor_key_centers(i)), side_dovetails=2,
             seam_clear_width=bins[i][2]-2*(side_pad_thickness-wall));
    }
}
echo(drawer=[drawer_width, drawer_depth, drawer_height],
     usable=[usable_width, usable_depth], columns=[col1_w, col2_w, r1(col3_w)],
     printable_pieces=len(bins)+len([for (i=[0:len(bins)-1]) if (needs_split(i)) i]));

// Circular plan corners; centers stay fixed while the rim profile shrinks
// the outside radius and enlarges the inside radius toward the top.
function plan_arcs(i, inside=false) =
    let(length=inside ? bins[i][1] : outside_length(i),
        width=inside ? bins[i][2] : outside_width(i), r=corner_radius)
    [
        [r, r, 180, 270],
        [length-r, r, 270, 360],
        [length-r, width-r, 0, 90],
        [r, width-r, 90, 180]
    ];

function outline_points(i, inside=false, rim_offset=0) =
    let(origin=inside ? wall : 0, delta=inside ? rim_offset : -rim_offset)
    [for (arc=plan_arcs(i, inside)) for (j=[0:profile_segments])
        let(angle=arc[2]+(arc[3]-arc[2])*j/profile_segments,
            radius=corner_radius+(arc[3] > arc[2] ? delta : -delta))
        [origin+arc[0]+radius*cos(angle), origin+arc[1]+radius*sin(angle)]];

function rim_vertex(layer, inside, vertex, count) =
    layer*2*count+(inside ? count : 0)+(vertex % count);
function reverse_face(face) = [for (i=[len(face)-1:-1:0]) face[i]];

// One continuous solid for floor, straight walls and rounded rim. Length
// runs along X, width along Y, floor at Z=0.
module bin(i) {
    r = top_edge_radius;
    count = len(outline_points(i));
    segments = r > 0 ? rim_segments : 0;
    layers = segments+2;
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

// Local inward wall pads at the seam, with matching R3 corners and top rim.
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

// Rounded dovetail whose head widens away from the seam; root overlaps A by
// 3 mm. The same outline, offset by the clearance, cuts B's sockets.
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

// A owns all male keys; B has open-bottom sockets with a short roof below
// the rim. Both halves print upright; floor tabs sit on the build plate.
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

function bin_color(i) = bins[i][5] ? [0.40,0.25,0.14] : [0.12,0.42,0.43];

module assembled_bin(i) {
    if (needs_split(i)) {
        color(bin_color(i)) bin_half(i,1);
        color(bin_color(i)*1.3)
            translate([0,0,$preview ? assembly_lift : 0]) bin_half(i,2);
    } else {
        color(bin_color(i)) bin(i);
    }
}

// Rotate so the length axis runs front to back (drawer Y).
module placed_bin(i) {
    translate([edge_clearance+bins[i][3]+outside_width(i),
               edge_clearance+bins[i][4], 0])
        rotate([0,0,90]) assembled_bin(i);
}

// Preview label sized to fit: ~0.72 x size per bold Arial character.
module preview_label(i) {
    label = str(i+1, ": ", bins[i][0], "  ", r1(bins[i][1]), " x ", r1(bins[i][2]));
    translate([edge_clearance+bins[i][3]+outside_width(i)/2,
               edge_clearance+bins[i][4]+outside_length(i)/2,
               bin_height+0.15])
        rotate([0,0,90])
            color([0.97,0.96,0.91])
                linear_extrude(height=0.1)
                    text(label,
                         size=min(6.5, outside_width(i)/5,
                                  0.85*outside_length(i)/(0.72*len(label))),
                         font="Arial:style=Bold",
                         halign="center", valign="center");
}

module drawer_outline() {
    color([0.45,0.45,0.45,0.8])
        translate([-0.5,-0.5,-0.5])
            linear_extrude(height=0.2)
                difference() {
                    square([drawer_width+1, drawer_depth+1]);
                    translate([0.5,0.5]) square([drawer_width, drawer_depth]);
                }
    color([0.15,0.15,0.15])
        translate([drawer_width/2,-11,0])
            linear_extrude(height=0.1)
                text(str("FRONT -- ", drawer_width, " x ", drawer_depth, " mm"),
                     size=6, font="Arial", halign="center", valign="center");
}

if (part == 0) {
    for (i=[0:len(bins)-1]) {
        placed_bin(i);
        if ($preview && show_labels) preview_label(i);
    }
    if ($preview && show_drawer_outline) drawer_outline();
} else {
    // Printable pieces are upright at (0,0,0), independent of drawer position.
    i = part-1;
    if (!needs_split(i)) {
        color(bin_color(i)) bin(i);
    } else if (section == 0) {
        assembled_bin(i);
    } else {
        color(bin_color(i))
            translate([section == 2 ? -split_x(i)-seam_gap/2 : 0, 0, 0])
                bin_half(i, section);
    }
}
